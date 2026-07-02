# AGENT.md — morse-cli build/test/run

## What this is

Single-file Python 3 stdlib CLI: International Morse encode/decode. Stateless, no file I/O.
Two files only at repo root: `morse.py` (implementation) + `test_morse.py` (pytest suite).

## Build

No build step. Pure Python 3 (>=3.12), standard library only.

## Test (done-gate)

```
python3 -m pytest test_morse.py -q
```

Green = done. The suite shells out to `morse.py` via subprocess and asserts exact
stdout / stderr / exit codes for all 8 edge cases (see `.ralph/specs/01-01-PLAN.md`).

## Run

```
python3 morse.py encode "SOS"          # -> ... --- ...
python3 morse.py decode "... --- ..."  # -> SOS
python3 morse.py encode "SOS SOS"      # -> ... --- ... / ... --- ...
python3 morse.py encode ""             # -> (blank line), exit 0
python3 morse.py encode "hi!"          # -> 繁中錯誤到 stderr, exit 1
```

## Constraints recap

- morse.py imports ONLY argparse + sys. No third-party, no file I/O.
- Alphabet: A-Z and 0-9 only. Errors in Traditional Chinese to stderr, exit 1.
- Target env: Linux / Python 3.12 / UTF-8. No Windows/cp950 handling.
