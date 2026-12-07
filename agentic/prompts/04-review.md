# Prompt 4: review

Run this prompt in a fresh session, so that the reviewer shares none of the
assumptions of the author. It can be a second agent or a person using the
same list.

## Prompt

```text
Review the diff of the branch `<branch>` against the spec file
`<path to your spec>`. You did not write this code.

1. Go through the spec line by line. For each line, say "met" or "gap" and
   point to the file that shows it.
2. Check the "Done when" section: run
   `scripts/verify-all.sh <language>/<category>` yourself and show the output.
3. Check every fact in the README (year, designer, command). For each one,
   name the source it cites and say whether the source supports the fact.
   Report a fact without a source as a gap.
4. Check that no placeholder is left and that no file outside the task
   changed.

Report only gaps that affect correctness or the spec. Do not change any
file. End with "approve" or "do not approve", and the list of gaps.
```

## What to check at the gate

- Every spec line has a "met" or "gap" answer.
- The reviewer ran the verification script itself.
- Each gap is fixed in a new run of the implement prompt, then verified and
  reviewed again.
