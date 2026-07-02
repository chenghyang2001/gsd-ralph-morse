"""morse-cli — encode/decode International Morse code.

Single-file, stdlib-only CLI with two subcommands: `encode` and `decode`.
Alphabet: A-Z and 0-9. Words separated by ` / `, letters by a single space.
"""
import argparse
import sys

MORSE = {
    "A": ".-", "B": "-...", "C": "-.-.", "D": "-..", "E": ".", "F": "..-.",
    "G": "--.", "H": "....", "I": "..", "J": ".---", "K": "-.-", "L": ".-..",
    "M": "--", "N": "-.", "O": "---", "P": ".--.", "Q": "--.-", "R": ".-.",
    "S": "...", "T": "-", "U": "..-", "V": "...-", "W": ".--", "X": "-..-",
    "Y": "-.--", "Z": "--..",
    "0": "-----", "1": ".----", "2": "..---", "3": "...--", "4": "....-",
    "5": ".....", "6": "-....", "7": "--...", "8": "---..", "9": "----.",
}
REVERSE = {code: char for char, code in MORSE.items()}


def encode(text):
    """Encode text to Morse. Words -> ` / `, letters -> single space."""
    words = text.upper().split(" ")
    encoded_words = []
    for word in words:
        letters = []
        for char in word:
            if char not in MORSE:
                sys.stderr.write("錯誤：無法編碼的字元「%s」（僅支援 A-Z、0-9 與空白）\n" % char)
                sys.exit(1)
            letters.append(MORSE[char])
        encoded_words.append(" ".join(letters))
    return " / ".join(encoded_words)


def decode(morse):
    """Decode Morse to UPPERCASE text. ` / ` -> word space, letters joined."""
    words = morse.split(" / ")
    decoded_words = []
    for word in words:
        chars = []
        for token in word.split(" "):
            if token not in REVERSE:
                sys.stderr.write("錯誤：無法解碼的 Morse token「%s」\n" % token)
                sys.exit(1)
            chars.append(REVERSE[token])
        decoded_words.append("".join(chars))
    return " ".join(decoded_words)


def main():
    parser = argparse.ArgumentParser(description="International Morse code encoder/decoder")
    subparsers = parser.add_subparsers(dest="cmd", required=True)

    p_encode = subparsers.add_parser("encode", help="Encode text to Morse code")
    p_encode.add_argument("text", help="Text to encode (A-Z, 0-9, spaces)")

    p_decode = subparsers.add_parser("decode", help="Decode Morse code to text")
    p_decode.add_argument("morse", help="Morse code to decode")

    args = parser.parse_args()

    if args.cmd == "encode":
        if args.text == "":
            print()
            sys.exit(0)
        print(encode(args.text))
    else:
        if args.morse == "":
            print()
            sys.exit(0)
        print(decode(args.morse))


if __name__ == "__main__":
    main()
