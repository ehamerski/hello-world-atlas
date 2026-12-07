"""agent.py - a LangGraph agent that creates one Hello World folder.

WHAT: a small graph with four steps:

    START -> generate -> write -> verify -> (passed? END : retry generate)

  generate  asks the model for the files of a Python cli Hello World
            (a run.sh and a README.md) and expects JSON back.
  write     writes those files into a scratch folder. A path that leaves
            that folder is rejected.
  verify    runs `sh run.sh --verify` in the folder and checks that the
            output is exactly "Hello, World!".
  retry     if verify failed, generate runs again with the failure text.
            After 2 retries the graph stops and reports failure.

WHY:  the model only proposes text. Your code decides what is written and
      what counts as success. That split (model proposes, a script checks)
      is the core of an agent loop.

HOW:  ANTHROPIC_API_KEY=... ./run.sh   (see README.md)
      The key is read from the environment by langchain-anthropic. This
      file never prints, logs or writes it, and it removes it from the
      environment of the program the model wrote.

API references (read 2026-11-24):
  https://docs.langchain.com/oss/python/langgraph/graph-api
  https://docs.langchain.com/oss/python/integrations/chat/anthropic
"""

import json
import os
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

from langchain_core.messages import HumanMessage, SystemMessage
from langgraph.graph import END, START, StateGraph
from typing_extensions import TypedDict

# Model id from the Anthropic models overview (read 2026-11-24).
MODEL = "claude-haiku-5-5"
# One first try plus at most two retries.
MAX_RETRIES = 2
# Seconds that `sh run.sh --verify` may run before it counts as a failure.
VERIFY_TIMEOUT = 30
EXPECTED = "Hello, World!"

SYSTEM_PROMPT = f"""You create one Hello World folder for a Python command-line program.
Reply with JSON only, no Markdown fences, in this shape:
{{"files": {{"run.sh": "<file text>", "README.md": "<file text>"}}}}
Rules:
- run.sh is POSIX sh, starts with `set -eu` and runs Python 3 (for example
  `python3 -c 'print("Hello, World!")'`). It accepts a --verify argument and
  does the same thing with or without it.
- Running `sh run.sh --verify` must print exactly: {EXPECTED}
  and nothing else on stdout.
- README.md has a title, one sentence about the program, and how to run it.
- Use only these two file names."""


# 1. State: a TypedDict shared by all nodes. A node returns only the keys it
#    changes; LangGraph's default is to overwrite each key.
class State(TypedDict):
    out_dir: str  # scratch folder that receives the files
    attempt: int  # how many times generate has run
    files: dict  # relative path -> file text, as the model returned it
    error: str  # failure text of the current attempt ("" when none)
    passed: bool  # True when verify saw exactly "Hello, World!"


def make_nodes(model):
    """Build the node functions around any LangChain chat model."""

    # 2. Nodes: plain functions that read the state and return updates.
    def generate(state: State):
        prompt = "Create the Hello World folder."
        if state["error"]:
            prompt += f"\nYour previous attempt failed:\n{state['error']}\nFix it."
        reply = model.invoke(
            [SystemMessage(content=SYSTEM_PROMPT), HumanMessage(content=prompt)]
        )
        update = {"attempt": state["attempt"] + 1, "error": "", "passed": False}
        try:
            files = json.loads(reply.text)["files"]
            if not isinstance(files, dict) or not all(
                isinstance(k, str) and isinstance(v, str) for k, v in files.items()
            ):
                raise ValueError("'files' must map file names to text")
        except (ValueError, KeyError, TypeError) as exc:
            return {**update, "files": {}, "error": f"Reply is not valid JSON: {exc}"}
        return {**update, "files": files}

    def write(state: State):
        if state["error"]:
            return {}
        out = Path(state["out_dir"]).resolve()
        # Start from an empty folder so files of an earlier attempt do not
        # hide a mistake in this one.
        shutil.rmtree(out, ignore_errors=True)
        out.mkdir(parents=True)
        # Check every path first so a bad reply writes nothing at all.
        targets = {}
        for name, text in state["files"].items():
            target = (out / name).resolve()
            if Path(name).is_absolute() or not target.is_relative_to(out):
                return {"error": f"Path {name!r} is outside the output folder."}
            targets[target] = text
        for target, text in targets.items():
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_text(text, encoding="utf-8")
        return {}

    def verify(state: State):
        if state["error"]:
            return {}
        # The program was written by the model: it must not see the API key.
        env = {k: v for k, v in os.environ.items() if k != "ANTHROPIC_API_KEY"}
        try:
            run = subprocess.run(
                ["sh", "run.sh", "--verify"],
                cwd=state["out_dir"],
                env=env,
                capture_output=True,
                text=True,
                timeout=VERIFY_TIMEOUT,
            )
        except subprocess.TimeoutExpired:
            return {"error": f"`sh run.sh --verify` took longer than {VERIFY_TIMEOUT} s."}
        if run.returncode == 0 and run.stdout.strip() == EXPECTED:
            return {"passed": True}
        return {
            "error": (
                f"`sh run.sh --verify` exited with {run.returncode} and printed "
                f"{run.stdout!r} on stdout (expected exactly {EXPECTED!r}). "
                f"stderr: {run.stderr[:500]!r}"
            )
        }

    return generate, write, verify


# 3. Routing function: reads the state and returns the name of the next node.
def after_verify(state: State) -> str:
    if state["passed"]:
        return "done"
    if state["attempt"] <= MAX_RETRIES:  # attempt 1 and 2 may still retry
        return "retry"
    return "done"


def build_graph(model):
    generate, write, verify = make_nodes(model)
    builder = StateGraph(State)
    builder.add_node("generate", generate)
    builder.add_node("write", write)
    builder.add_node("verify", verify)
    builder.add_edge(START, "generate")
    builder.add_edge("generate", "write")
    builder.add_edge("write", "verify")
    builder.add_conditional_edges(
        "verify", after_verify, {"retry": "generate", "done": END}
    )
    # 4. Compile before invoking.
    return builder.compile()


def run(model, out_dir):
    graph = build_graph(model)
    return graph.invoke(
        {"out_dir": out_dir, "attempt": 0, "files": {}, "error": "", "passed": False}
    )


def main():
    # Only the presence of the key is checked here; its value is never used
    # in this file. ChatAnthropic reads ANTHROPIC_API_KEY itself.
    if not os.environ.get("ANTHROPIC_API_KEY"):
        print("not run: ANTHROPIC_API_KEY is not set", file=sys.stderr)
        return 2
    from langchain_anthropic import ChatAnthropic

    # max_tokens is required by the Anthropic API; 2000 is plenty for two
    # short files.
    model = ChatAnthropic(model=MODEL, max_tokens=2000)
    out_dir = tempfile.mkdtemp(prefix="langgraph-hello-")
    final = run(model, out_dir)
    print(f"Output folder: {out_dir}")
    print(f"Attempts: {final['attempt']}")
    if final["passed"]:
        print(f"Verified: `sh run.sh --verify` printed exactly {EXPECTED!r}")
        return 0
    print(f"Failed: {final['error']}", file=sys.stderr)
    return 1


if __name__ == "__main__":
    sys.exit(main())
