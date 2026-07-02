<!-- GSD:project-start source:PROJECT.md -->
## Project

**morse-cli**

A single-file, stateless command-line tool that converts text to and from
International Morse code. It exposes two subcommands — `encode` and `decode` —
and exists primarily to exercise the "GSD planning → Ralph autonomous execution"
pipeline. The app is deliberately trivial: no file I/O, no persistence, no
network. The value is in the workflow, not the application complexity.

**Core Value:** `decode(encode(x))` round-trips any uppercase A–Z / 0–9 / single-space input
losslessly, and both subcommands fail loudly (stderr + exit 1) on invalid input.
If everything else fails, correct encode/decode with correct error handling must work.

### Constraints

- **Tech stack**: Single file `morse.py`, Python 3 stdlib only (`argparse`, `sys`) — spec-locked minimalism.
- **Testing**: `test_morse.py` with `pytest` — the Definition of Done is a green pytest run.
- **Compatibility**: Linux / Python 3.12 / UTF-8 only — no cross-platform requirement.
- **Error messages**: Traditional Chinese, printed to stderr — per spec.
<!-- GSD:project-end -->

<!-- GSD:stack-start source:STACK.md -->
## Technology Stack

Technology stack not yet documented. Will populate after codebase mapping or first phase.
<!-- GSD:stack-end -->

<!-- GSD:conventions-start source:CONVENTIONS.md -->
## Conventions

Conventions not yet established. Will populate as patterns emerge during development.
<!-- GSD:conventions-end -->

<!-- GSD:architecture-start source:ARCHITECTURE.md -->
## Architecture

Architecture not yet mapped. Follow existing patterns found in the codebase.
<!-- GSD:architecture-end -->

<!-- GSD:skills-start source:skills/ -->
## Project Skills

No project skills found. Add skills to any of: `.claude/skills/`, `.agents/skills/`, `.cursor/skills/`, `.github/skills/`, or `.codex/skills/` with a `SKILL.md` index file.
<!-- GSD:skills-end -->

<!-- GSD:workflow-start source:GSD defaults -->
## GSD Workflow Enforcement

Before using Edit, Write, or other file-changing tools, start work through a GSD command so planning artifacts and execution context stay in sync.

Use these entry points:
- `/gsd-quick` for small fixes, doc updates, and ad-hoc tasks
- `/gsd-debug` for investigation and bug fixing
- `/gsd-execute-phase` for planned phase work

Do not make direct repo edits outside a GSD workflow unless the user explicitly asks to bypass it.
<!-- GSD:workflow-end -->



<!-- GSD:profile-start -->
## Developer Profile

> Profile not yet configured. Run `/gsd-profile-user` to generate your developer profile.
> This section is managed by `generate-claude-profile` -- do not edit manually.
<!-- GSD:profile-end -->
