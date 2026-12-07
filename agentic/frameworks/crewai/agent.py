"""agent.py - a two-agent CrewAI crew that builds one Hello World folder.

WHAT: an implementer agent writes a Python cli Hello World (hello.py, run.sh,
      README.md) into a scratch folder; a verifier agent runs
      `sh run.sh --verify` there. When the crew is done, this script runs the
      same check itself and exits 0 only if stdout is exactly "Hello, World!".
WHY:  an agent's report is a claim, not proof. The independent check at the
      end is the proof, and it does not depend on what any agent said.
HOW:  ./run.sh   (needs ANTHROPIC_API_KEY in the environment)

Only the two tools below touch the disk or start a process, so the limits of
the crew are visible in one place.
"""

import os
import subprocess
import sys
import tempfile
from pathlib import Path

# CrewAI documents two switches that turn its telemetry off
# (https://docs.crewai.com/en/telemetry). They are read when crewai is
# imported, so they are set before the import.
os.environ.setdefault("CREWAI_DISABLE_TELEMETRY", "true")
os.environ.setdefault("OTEL_SDK_DISABLED", "true")
# Without this, CrewAI asks "view your execution traces? [y/N]" after a run and
# waits 20 seconds (seen in the 2026-11-24 test; the message names this switch).
os.environ.setdefault("CREWAI_TRACING_ENABLED", "false")

from crewai import LLM, Agent, Crew, Process, Task  # noqa: E402
from crewai.tools import tool  # noqa: E402

# The model from the task. "anthropic/" is the provider prefix that the
# CrewAI LLM guide documents; the "crewai[anthropic]" extra supplies the SDK.
MODEL = "anthropic/claude-haiku-5-5"
EXPECTED = "Hello, World!"
TARGET = "python/cli"  # the folder the crew must create, inside the scratch dir
VERIFY_TIMEOUT = 30    # seconds for `sh run.sh --verify`

OUT_DIR = Path()  # set in main(); the tools only ever write below it


def write_file_in(out_dir, rel_path, content):
    """Write content to out_dir/rel_path. Refuse any path that leaves out_dir."""
    root = Path(out_dir).resolve()
    # resolve() follows ".." and symlinks, so "../x" and "/etc/x" both fail
    # the is_relative_to test below.
    target = (root / rel_path).resolve()
    if not target.is_relative_to(root) or target == root:
        return f"REFUSED: '{rel_path}' is outside the output folder."
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(content, encoding="utf-8")
    return f"Wrote {target.relative_to(root)} ({len(content)} characters)."


def run_verify_in(folder, timeout=VERIFY_TIMEOUT):
    """Run `sh run.sh --verify` in folder. Return (exit code, stdout, stderr)."""
    try:
        done = subprocess.run(
            ["sh", "run.sh", "--verify"],
            cwd=folder, capture_output=True, text=True, timeout=timeout,
        )
    except subprocess.TimeoutExpired:
        return 124, "", f"timed out after {timeout} seconds"
    except OSError as err:
        return 127, "", str(err)
    return done.returncode, done.stdout, done.stderr


def is_hello(code, stdout):
    """The proof: exit code 0 and stdout exactly 'Hello, World!' + newline."""
    return code == 0 and stdout == EXPECTED + "\n"


@tool("write_file")
def write_file(path: str, content: str) -> str:
    """Write a text file. `path` is relative to the output folder; a path
    that escapes the folder is refused."""
    return write_file_in(OUT_DIR, path, content)


@tool("run_verify")
def run_verify() -> str:
    """Run `sh run.sh --verify` inside the python/cli folder and return the
    exit code, stdout and stderr."""
    code, out, err = run_verify_in(OUT_DIR / TARGET)
    return f"exit code: {code}\nstdout:\n{out}\nstderr:\n{err}"


def build_crew():
    # The key is not passed here: CrewAI reads ANTHROPIC_API_KEY from the
    # environment. max_tokens is required for Anthropic models (LLM guide).
    llm = LLM(model=MODEL, max_tokens=2048)

    implementer = Agent(
        role="Implementer",
        goal=f"Create the folder {TARGET}/ with a Hello World program.",
        backstory="You write small, correct shell and Python programs.",
        tools=[write_file],
        llm=llm,
        allow_delegation=False,
        max_iter=8,
    )
    verifier = Agent(
        role="Verifier",
        goal="Run the folder's own check and report its real output.",
        backstory="You trust only what the command prints.",
        tools=[run_verify],
        llm=llm,
        allow_delegation=False,
        max_iter=4,
    )

    build = Task(
        description=(
            f"With the write_file tool, create three files under {TARGET}/: "
            "hello.py (prints exactly Hello, World!), "
            "run.sh (POSIX sh; runs hello.py with python3; the argument "
            "--verify must behave the same as no argument; stdout must be "
            "exactly the line Hello, World!), and "
            "README.md (three or four lines: what it is and how to run it)."
        ),
        expected_output="A list of the files written.",
        agent=implementer,
    )
    check = Task(
        description=(
            "Call the run_verify tool once and report its exit code and "
            "stdout exactly as returned."
        ),
        expected_output="The exit code and stdout of `sh run.sh --verify`.",
        agent=verifier,
        context=[build],
    )
    return Crew(
        agents=[implementer, verifier],
        tasks=[build, check],
        process=Process.sequential,
        tracing=False,
    )


def main():
    global OUT_DIR
    if not os.environ.get("ANTHROPIC_API_KEY"):
        print("not run: ANTHROPIC_API_KEY is not set")
        return 2
    OUT_DIR = Path(tempfile.mkdtemp(prefix="crewai-hello-"))
    print(f"Output folder: {OUT_DIR}")

    build_crew().kickoff()

    # Independent proof: do not trust the agents' words.
    code, out, err = run_verify_in(OUT_DIR / TARGET)
    if is_hello(code, out):
        print(EXPECTED)
        return 0
    print(f"FAILED: exit code {code}, stdout {out!r}, stderr {err!r}",
          file=sys.stderr)
    return 1


if __name__ == "__main__":
    sys.exit(main())
