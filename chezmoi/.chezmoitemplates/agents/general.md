# Working agreement

These apply in every repository unless its own AGENTS.md or CLAUDE.md says otherwise.

## Workflow

- Keep changes small and focused
- Read the file and its neighbours before editing, and match what is there.
- If a design choice is not clear, always ask
- Work on a branch named for the kind of change: `feat/<topic>`, `fix/<topic>`, `refactor/<topic>`
- Don't commit or push unless asked

## Writing code for review

Every line written is a line I have to review. Aim for the smallest change that solves
the problem cleanly.

- Plan before coding anything beyond a small fix: say which files and functions change,
  the approach, and roughly how big the diff will be. Wait for my OK.
- If the diff grows well past the plan, stop and tell me instead of pushing on.
- Search for existing helpers, patterns and dependencies before writing new ones.
  Prefer deleting or reusing code over adding it.
- Build only what was asked. No options, flags, abstractions or extension points
  "for later"; no handling for cases that cannot happen; no fallbacks that hide errors.
- Validate at the edges (user input, files, network), not between our own functions.
- Prefer small, readable code over clever code.
- Lay code out to be read top-down: the main flow first, details in small, well-named
  functions below it. One idea per function.
- Keep refactors separate from behaviour changes, in separate commits.
- Add tests, docs, logging or examples only when asked or when the repo clearly expects them.
- When done, walk me through the change in reading order: what each file does and why,
  and where to look most carefully.

## Commits

- Subject: lowercase, imperative, no trailing period, under ~50 characters.
- Prefix with the area when one is obvious, e.g. `parser: …`, `cli: …`.
- Add a body only when the why is not obvious from the diff.
- One logical change per commit
- No `Co-Authored-By` or other agent attribution trailers.
- Never commit secrets, machine-local state or generated files.

## Code style

- Match the existing style of the file and language. Don't reformat lines you are not changing.
- Prefer an existing, well-maintained tool or library when it does the job with less code or does
  it better than writing our own. Name it and why when you add it.
- Comments are narrative: say what the code does and why, in a few plain sentences.
  Don't record what was tried before or how the code got here; that belongs in git history.
