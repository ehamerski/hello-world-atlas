# Prompt 1: plan

Use this prompt in a fresh session. It asks for a plan only: the agent must
not create or change any file. A person reads the plan before step 2 starts.

## Prompt

```text
Read the spec file `<path to your spec>`, the "Script contract" section of
`CONTRIBUTING.md`, and the folder `docs/templates/impl/`.

Do not create or change any file. Write a plan with these parts:

1. The files you will create, with one line on what each is for.
2. The toolchain: the compiler or interpreter, the framework if any, and the
   command that checks it is installed. If the spec leaves the choice to you,
   name the choice and the official documentation that supports it.
3. The order of work, as small tasks. Give each task its own acceptance
   condition, taken from the "Done when" section of the spec.
4. The risks: anything that may not run on the operating system in the spec,
   and any fact you would have to look up.
5. The questions you cannot answer from the spec.

Every item in the spec must appear in the plan, and nothing else may.
If the spec is unclear, ask first; do not guess.
```

## What to check at the gate

- Each line of the spec appears in the plan, and the plan adds nothing else.
- Each task can be finished and checked alone.
- The toolchain choice names a source, not only a preference.
