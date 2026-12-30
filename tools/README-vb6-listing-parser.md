# VB6 listing evidence parser

A small standard-library Python utility for organizing output from VB Decompiler's native-code listing. It extracts object headings, procedure signatures, native addresses from signature comments or decompiler-generated procedure names, `loc_...` labels, lexical call tokens, and temporary variable names into JSON, CSV, and Markdown. It also builds a reverse index of extracted addresses. Address extraction from names is heuristic and requires independent validation.

## Run

```bash
python tools/vb6_listing_parser.py Sorteio/decompile/Sorteio_reconstruido_REV32_AQ.bas --out build/vb6-listing-report
```

Outputs: `listing.json`, `procedures.csv`, and `REPORT.md`.

## Tests

```bash
python -m unittest discover -s tools/tests -v
```

## Critical scope boundary

This parser does **not** recover original VB6 source, forms, designers, FRX payloads, COM/ActiveX references, type libraries, or runtime event dispatch. It does not infer missing code or translate pseudocode into executable VB6. All extracted calls and labels are lexical evidence and require independent correlation. Do not import its output into a VBP project as source.

The utility reads text only. It does not execute the target EXE, load DLL/OCX files, access SQL, or modify original decompiler artifacts.
