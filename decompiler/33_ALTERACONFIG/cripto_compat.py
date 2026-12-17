#!/usr/bin/env python3
"""Compatibility implementation of the recovered VB6 CRIPTO routines.

The recovered routines share a repeating-key XOR core. This module models the
VB6 ANSI Asc/Chr path for single-byte code pages. It does NOT claim certified
MSVBVM60 equivalence for DBCS or non-representable Unicode; validate those
cases against the original runtime before production.
"""
from __future__ import annotations

import argparse
import codecs
import re
import sys

DEFAULT_KEY = "CCLSW"

# Windows-1252's five undefined slots are treated as their C1 control codes.
# This preserves all 256 byte values and makes the byte-oriented XOR reversible.
_CP1252_SPECIAL = {
    0x80: "\u20ac", 0x81: "\u0081", 0x82: "\u201a", 0x83: "\u0192",
    0x84: "\u201e", 0x85: "\u2026", 0x86: "\u2020", 0x87: "\u2021",
    0x88: "\u02c6", 0x89: "\u2030", 0x8A: "\u0160", 0x8B: "\u2039",
    0x8C: "\u0152", 0x8D: "\u008d", 0x8E: "\u017d", 0x8F: "\u008f",
    0x90: "\u0090", 0x91: "\u2018", 0x92: "\u2019", 0x93: "\u201c",
    0x94: "\u201d", 0x95: "\u2022", 0x96: "\u2013", 0x97: "\u2014",
    0x98: "\u02dc", 0x99: "\u2122", 0x9A: "\u0161", 0x9B: "\u203a",
    0x9C: "\u0153", 0x9D: "\u009d", 0x9E: "\u017e", 0x9F: "\u0178",
}
_CP1252_REVERSE = {value: key for key, value in _CP1252_SPECIAL.items()}


def _codec_name(encoding: str) -> str:
    try:
        return codecs.lookup(encoding).name
    except LookupError as exc:
        raise ValueError(f"unknown code page: {encoding}") from exc


def _encode_ansi_char(char: str, encoding: str) -> int:
    if len(char) != 1:
        raise ValueError("expected one Unicode character")
    if _codec_name(encoding) == "cp1252":
        if char in _CP1252_REVERSE:
            return _CP1252_REVERSE[char]
        encoded = char.encode("cp1252", errors="replace")
    else:
        encoded = char.encode(encoding, errors="replace")
    if len(encoded) != 1:
        raise ValueError(
            f"{encoding} is not single-byte for {char!r}; "
            "DBCS/multibyte behavior requires validation in MSVBVM60"
        )
    return encoded[0]


def _decode_ansi_byte(value: int, encoding: str) -> str:
    if _codec_name(encoding) == "cp1252":
        return _CP1252_SPECIAL.get(value, chr(value))
    return bytes((value,)).decode(encoding, errors="replace")


def ansi_encode(text: str, encoding: str = "cp1252") -> bytes:
    """Encode one VB6 ANSI character per byte, rejecting multibyte mappings."""
    return bytes(_encode_ansi_char(ch, encoding) for ch in text)


def ansi_decode(data: bytes, encoding: str = "cp1252") -> str:
    """Decode byte-by-byte, matching the one-byte Chr-style path."""
    return "".join(_decode_ansi_byte(value, encoding) for value in data)


def xor_ansi(data: bytes, key: str = DEFAULT_KEY, encoding: str = "cp1252") -> bytes:
    """Apply repeating-key XOR to ANSI bytes."""
    if not key:
        raise ValueError("the VB6 XOR key cannot be empty")
    key_bytes = ansi_encode(key, encoding)
    if not key_bytes:
        raise ValueError("the VB6 XOR key cannot be empty")
    return bytes(value ^ key_bytes[i % len(key_bytes)] for i, value in enumerate(data))


def cripto_alteraconfig(text: str, key: str = DEFAULT_KEY,
                        encoding: str = "cp1252") -> str:
    """Model frmConfigura.CRIPTO (no hexadecimal stages)."""
    return ansi_decode(xor_ansi(ansi_encode(text, encoding), key, encoding), encoding)


def cripto_bassenhames(text: str, key: str = DEFAULT_KEY,
                       encoding: str = "cp1252") -> str:
    """Model basSenhaMes.Proc_8_1_48D1E0 (Asc/Chr XOR)."""
    return cripto_alteraconfig(text, key, encoding)


def cripto_rotinas(text: str, key: str = DEFAULT_KEY, *,
                   hex_input: bool = False, hex_output: bool = False,
                   encoding: str = "cp1252") -> str:
    """Model Rotinas.Proc_14_15_4AE070 including optional hex conversion."""
    if hex_input:
        if len(text) % 2 or not re.fullmatch(r"[0-9a-fA-F]*", text):
            raise ValueError("hex input must contain an even number of hex digits")
        data = bytes.fromhex(text)
    else:
        data = ansi_encode(text, encoding)
    transformed = xor_ansi(data, key, encoding)
    if hex_output:
        return transformed.hex().upper()
    return ansi_decode(transformed, encoding)


def transform(value: str, key: str = DEFAULT_KEY, *,
              input_format: str = "text", output_format: str = "text",
              encoding: str = "cp1252") -> str:
    """CLI-facing transform; text and hex input/output are both supported."""
    if input_format not in {"text", "hex"}:
        raise ValueError("input_format must be 'text' or 'hex'")
    if output_format not in {"text", "hex"}:
        raise ValueError("output_format must be 'text' or 'hex'")
    return cripto_rotinas(
        value, key,
        hex_input=input_format == "hex",
        hex_output=output_format == "hex",
        encoding=encoding,
    )


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("value", help="input text or hexadecimal string")
    parser.add_argument("--key", default=DEFAULT_KEY, help="XOR key (default: CCLSW)")
    parser.add_argument("--input-format", choices=("text", "hex"), default="text")
    parser.add_argument("--output-format", choices=("text", "hex"), default="text")
    parser.add_argument("--codepage", default="cp1252",
                        help="single-byte Python codec (default: cp1252)")
    args = parser.parse_args(argv)
    try:
        result = transform(
            args.value, args.key,
            input_format=args.input_format,
            output_format=args.output_format,
            encoding=args.codepage,
        )
    except (ValueError, UnicodeError) as exc:
        print(f"cripto: {exc}", file=sys.stderr)
        return 2
    print(result)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
