# morse-cli

## What This Is

A single-file, stateless command-line tool that converts text to and from
International Morse code. It exposes two subcommands — `encode` and `decode` —
and exists primarily to exercise the "GSD planning → Ralph autonomous execution"
pipeline. The app is deliberately trivial: no file I/O, no persistence, no
network. The value is in the workflow, not the application complexity.

## Core Value

`decode(encode(x))` round-trips any uppercase A–Z / 0–9 / single-space input
losslessly, and both subcommands fail loudly (stderr + exit 1) on invalid input.
If everything else fails, correct encode/decode with correct error handling must work.

## Requirements

### Validated

<!-- Shipped and confirmed valuable. -->

(None yet — ship to validate)

### Active

<!-- Current scope. Building toward these. -->

- [ ] `encode "<text>"` converts A–Z/0–9/space text to Morse (letters joined by single space, words by ` / `)
- [ ] `decode "<morse>"` converts Morse back to UPPERCASE text (words joined by single space)
- [ ] `encode` is case-insensitive (treats input as uppercase)
- [ ] `encode` rejects unencodable characters → Traditional-Chinese error to stderr + exit 1
- [ ] `decode` rejects invalid Morse tokens → Traditional-Chinese error to stderr + exit 1
- [ ] Empty-string input to either subcommand → prints a blank line + exit 0
- [ ] `pytest test_morse.py -q` passes, covering all 8 edge cases in REQUIREMENTS.md

### Out of Scope

<!-- Explicit boundaries. Includes reasoning to prevent re-adding. -->

- File read/write / persistence — spec is explicitly stateless; keep it minimal
- Punctuation and non-ASCII letters — International table is scoped to A–Z + 0–9 only
- Prosigns, timing/audio output, streaming input — out of the deliberately-tiny scope
- Windows / cp950 compatibility — done-gate environment is Linux/Python 3.12/UTF-8 only (a prior expense-cli project hit cross-platform encoding pain; target platform is fixed here)
- External dependencies / frameworks / AI-LLM integration — stdlib only (`argparse` + `sys`)

## Context

- Target/done-gate runtime: Linux VPS, Python 3.12, UTF-8 locale.
- Full authoritative spec lives in the repo-root `REQUIREMENTS.md` (Traditional Chinese).
- Format rules: same letter's dots/dashes are contiguous; letters separated by a single
  space; words (original spaces) separated by ` / ` (space-slash-space). Decode output is
  uppercase with words joined by a single space.
- Two subcommands via `argparse` subparsers; each takes one positional argument.

## Constraints

- **Tech stack**: Single file `morse.py`, Python 3 stdlib only (`argparse`, `sys`) — spec-locked minimalism.
- **Testing**: `test_morse.py` with `pytest` — the Definition of Done is a green pytest run.
- **Compatibility**: Linux / Python 3.12 / UTF-8 only — no cross-platform requirement.
- **Error messages**: Traditional Chinese, printed to stderr — per spec.

## Key Decisions

<!-- Decisions that constrain future work. Add throughout project lifecycle. -->

| Decision | Rationale | Outcome |
|----------|-----------|---------|
| Single milestone, single phase | Scope is tiny and fully specified; more structure would be overhead | — Pending |
| Skip domain research | Fixed stdlib stack + well-known Morse table; research adds no value | — Pending |
| Skip AI-integration phase | Spec forbids AI/LLM and external frameworks | — Pending |
| Test-driven, all 8 edge cases mapped to tests | REQUIREMENTS.md Done-gate requires each edge case covered | — Pending |

## Evolution

This document evolves at phase transitions and milestone boundaries.

**After each phase transition** (via `/gsd-transition`):
1. Requirements invalidated? → Move to Out of Scope with reason
2. Requirements validated? → Move to Validated with phase reference
3. New requirements emerged? → Add to Active
4. Decisions to log? → Add to Key Decisions
5. "What This Is" still accurate? → Update if drifted

**After each milestone** (via `/gsd:complete-milestone`):
1. Full review of all sections
2. Core Value check — still the right priority?
3. Audit Out of Scope — reasons still valid?
4. Update Context with current state

---
*Last updated: 2026-07-02 after initialization*
