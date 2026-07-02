# Requirements: morse-cli

**Defined:** 2026-07-02
**Core Value:** `decode(encode(x))` round-trips any uppercase A–Z / 0–9 / single-space input losslessly, and both subcommands fail loudly (stderr + exit 1) on invalid input.

> Authoritative source: repo-root `REQUIREMENTS.md` (Traditional Chinese). This file
> restates that spec as checkable REQ-IDs for GSD traceability. On any conflict, the
> root `REQUIREMENTS.md` wins.

## v1 Requirements

Requirements for initial release. Each maps to roadmap phases.

### Encode

- [ ] **ENC-01**: User can run `encode "<text>"` (single positional arg) and get the corresponding Morse string
- [ ] **ENC-02**: Within a letter, dot/dash symbols are contiguous; letters are separated by a single space ` `
- [ ] **ENC-03**: Words (original spaces in input) are separated by ` / ` (space-slash-space) — e.g. `encode "SOS SOS"` → `... --- ... / ... --- ...`
- [ ] **ENC-04**: Encoding is case-insensitive — `encode "sos"` == `encode "SOS"`
- [ ] **ENC-05**: Digits 0–9 are supported — e.g. `encode "SOS 123"` covers 0–9
- [ ] **ENC-06**: An unencodable character (not A–Z, 0–9, or space) prints a Traditional-Chinese error to stderr and exits 1

### Decode

- [ ] **DEC-01**: User can run `decode "<morse>"` (single positional arg) and get the corresponding text
- [ ] **DEC-02**: Decode accepts the encode format (single space between letters, ` / ` between words) and outputs UPPERCASE text with words joined by a single space — e.g. `decode "... --- ..."` → `SOS`
- [ ] **DEC-03**: An invalid Morse token (not in the table) prints a Traditional-Chinese error to stderr and exits 1

### Core Behavior

- [ ] **CORE-01**: `decode(encode(x))` round-trips for any input of A–Z, 0–9, and single spaces (uppercased) — e.g. `decode(encode("HELLO WORLD"))` == `"HELLO WORLD"`
- [ ] **CORE-02**: Empty-string input to `encode ""` or `decode ""` prints a blank line and exits 0 (not an error)

### Quality Gate

- [ ] **TEST-01**: `python3 -m pytest test_morse.py -q` passes fully
- [ ] **TEST-02**: All 8 edge cases from the root REQUIREMENTS.md have corresponding tests

## v2 Requirements

(None — project is a deliberately-scoped single-milestone exercise.)

## Out of Scope

Explicitly excluded. Documented to prevent scope creep.

| Feature | Reason |
|---------|--------|
| File read/write / persistence | Spec is explicitly stateless; keep minimal |
| Punctuation / non-ASCII letters | International table scoped to A–Z + 0–9 only |
| Prosigns, audio/timing output, streaming stdin | Outside the deliberately-tiny scope |
| Windows / cp950 compatibility | Done-gate is Linux/Python 3.12/UTF-8 only |
| External dependencies / frameworks / AI-LLM | stdlib only (`argparse` + `sys`) |

## Traceability

Which phases cover which requirements. Updated during roadmap creation.

| Requirement | Phase | Status |
|-------------|-------|--------|
| ENC-01 | Phase 1 | Pending |
| ENC-02 | Phase 1 | Pending |
| ENC-03 | Phase 1 | Pending |
| ENC-04 | Phase 1 | Pending |
| ENC-05 | Phase 1 | Pending |
| ENC-06 | Phase 1 | Pending |
| DEC-01 | Phase 1 | Pending |
| DEC-02 | Phase 1 | Pending |
| DEC-03 | Phase 1 | Pending |
| CORE-01 | Phase 1 | Pending |
| CORE-02 | Phase 1 | Pending |
| TEST-01 | Phase 1 | Pending |
| TEST-02 | Phase 1 | Pending |

**Coverage:**
- v1 requirements: 13 total
- Mapped to phases: 13
- Unmapped: 0 ✓

---
*Requirements defined: 2026-07-02*
*Last updated: 2026-07-02 after initial definition*
