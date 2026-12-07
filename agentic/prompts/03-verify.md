# Prompt 3: verify

Verification is a script, not an opinion. This prompt tells the agent to run
the script and report what it printed. Run it in the worktree that holds the
change, with no other verification running, because two runs can clash on
the default port 8080 and on the screen.

## Prompt

```text
Verify the change in `languages/<language>/<category>/`.

Run `scripts/verify-all.sh <language>/<category>` and show me the complete
output. If it fails:

1. Quote the failing step and the last lines of its log from `.verify/`.
2. Say what you think the cause is, and which file you would change.
3. Do not change anything until I answer.

Also run `git ls-files -z '*.sh' | xargs -0 shellcheck -S warning` and
`scripts/check-language.sh <language>`, and show their output.

Do not summarise a result you did not see. If a command did not run, say so
and say why.
```

## What to check at the gate

- The script ran in this session and exited with status 0.
- The output contains `Hello, World!`.
- A failure was reported with its log, not explained away.
