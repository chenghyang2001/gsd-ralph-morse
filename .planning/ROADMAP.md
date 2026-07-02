# Roadmap: morse-cli

## Overview

morse-cli is a deliberately tiny, single-file, stateless CLI that converts text
to and from International Morse code. The entire v1 scope — encode, decode, error
handling, and the pytest suite — is small enough and tightly enough coupled to
ship as ONE phase. There is no infrastructure, persistence, UI, or auth to layer.
The journey is: build `morse.py` (encode + decode + Traditional-Chinese error
paths) alongside `test_morse.py` covering all 8 edge cases, then confirm a green
`pytest` run. When Phase 1 is done, the tool round-trips losslessly and fails
loudly on bad input.

## Phases

**Phase Numbering:**
- Integer phases (1, 2, 3): Planned milestone work
- Decimal phases (2.1, 2.2): Urgent insertions (marked with INSERTED)

Decimal phases appear between their surrounding integers in numeric order.

- [ ] **Phase 1: Morse Encode/Decode CLI** - Single-file `morse.py` with encode + decode subcommands, Traditional-Chinese error handling, and a green pytest suite covering all 8 edge cases

## Phase Details

### Phase 1: Morse Encode/Decode CLI
**Goal**: Ship a single-file `morse.py` that encodes and decodes International Morse code, round-trips losslessly, and fails loudly on invalid input — verified by a green `test_morse.py` pytest run
**Mode:** mvp
**Depends on**: Nothing (first phase)
**Requirements**: ENC-01, ENC-02, ENC-03, ENC-04, ENC-05, ENC-06, DEC-01, DEC-02, DEC-03, CORE-01, CORE-02, TEST-01, TEST-02
**Success Criteria** (what must be TRUE):
  1. `encode "<text>"` returns Morse for any A–Z / 0–9 / space input — letters joined by a single space, words by ` / ` — and is case-insensitive (e.g. `encode "sos sos"` → `... --- ... / ... --- ...`)
  2. `decode "<morse>"` returns the original UPPERCASE text with words joined by a single space (e.g. `decode "... --- ..."` → `SOS`), and `decode(encode(x))` round-trips losslessly for any valid input (e.g. `"HELLO WORLD"`)
  3. Invalid input fails loudly: an unencodable character in `encode` or an invalid Morse token in `decode` prints a Traditional-Chinese error to stderr and exits 1
  4. Empty-string input to either subcommand prints a blank line and exits 0 (not treated as an error)
  5. `python3 -m pytest test_morse.py -q` passes fully, with a test for each of the 8 edge cases in the root REQUIREMENTS.md
**Plans**: 1 plan
**UI hint**: no

Plans:
- [ ] 01-01-PLAN.md — Test-driven single-file morse.py (encode/decode/error paths) proven by test_morse.py covering all 8 edge cases

## Progress

**Execution Order:**
Phases execute in numeric order: 1

| Phase | Plans Complete | Status | Completed |
|-------|----------------|--------|-----------|
| 1. Morse Encode/Decode CLI | 0/1 | Not started | - |
