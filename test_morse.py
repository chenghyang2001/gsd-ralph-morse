"""Subprocess-based pytest suite for morse-cli (8 edge cases).

Invokes the CLI as a real process so stdout, stderr, and exit codes are all
asserted for real. Imports only the standard library.
"""
import subprocess
import sys
from pathlib import Path

MORSE_PY = Path(__file__).resolve().parent / "morse.py"


def run_cli(subcommand, arg):
    """Run `python3 morse.py <subcommand> <arg>` and return the CompletedProcess."""
    return subprocess.run(
        [sys.executable, str(MORSE_PY), subcommand, arg],
        capture_output=True,
        text=True,
    )


def test_normal_encode_decode_sos():
    # Edge case 1: basic encode and decode round-trip on SOS.
    enc = run_cli("encode", "SOS")
    assert enc.returncode == 0
    assert enc.stdout == "... --- ...\n"

    dec = run_cli("decode", "... --- ...")
    assert dec.returncode == 0
    assert dec.stdout == "SOS\n"


def test_word_separation():
    # Edge case 2: words separated by ` / `.
    enc = run_cli("encode", "SOS SOS")
    assert enc.returncode == 0
    assert enc.stdout == "... --- ... / ... --- ...\n"

    dec = run_cli("decode", "... --- ... / ... --- ...")
    assert dec.returncode == 0
    assert dec.stdout == "SOS SOS\n"


def test_digits():
    # Edge case 3: digits 0-9 encode correctly.
    enc = run_cli("encode", "SOS 123")
    assert enc.returncode == 0
    assert enc.stdout == "... --- ... / .---- ..--- ...--\n"


def test_case_insensitive():
    # Edge case 4: encode is case-insensitive.
    lower = run_cli("encode", "sos")
    upper = run_cli("encode", "SOS")
    assert lower.returncode == 0
    assert upper.returncode == 0
    assert lower.stdout == upper.stdout == "... --- ...\n"


def test_round_trip_hello_world():
    # Edge case 5: decode(encode("HELLO WORLD")) == "HELLO WORLD".
    enc = run_cli("encode", "HELLO WORLD")
    assert enc.returncode == 0
    encoded = enc.stdout.rstrip("\n")

    dec = run_cli("decode", encoded)
    assert dec.returncode == 0
    assert dec.stdout == "HELLO WORLD\n"


def test_empty_input():
    # Edge case 6: empty input prints a blank line and exits 0 (not an error).
    enc = run_cli("encode", "")
    assert enc.returncode == 0
    assert enc.stdout == "\n"
    assert enc.stderr == ""

    dec = run_cli("decode", "")
    assert dec.returncode == 0
    assert dec.stdout == "\n"
    assert dec.stderr == ""


def test_encode_error_unencodable():
    # Edge case 7: unencodable char -> stderr non-empty, exit 1.
    enc = run_cli("encode", "hi!")
    assert enc.returncode == 1
    assert enc.stderr.strip() != ""


def test_decode_error_invalid_token():
    # Edge case 8: invalid Morse token -> stderr non-empty, exit 1.
    dec = run_cli("decode", "...---... ..--..--")
    assert dec.returncode == 1
    assert dec.stderr.strip() != ""
