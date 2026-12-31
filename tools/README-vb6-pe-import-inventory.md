# VB6 PE import inventory

Static parser for the PE Import Directory and Import Address Table (IAT) in VB6-era executables.

## Usage

```bash
python tools/vb6_pe_import_inventory.py Sorteio/Sorteio.exe \
  --out pe-import-inventory/imports.json \
  --lookup 0x4010FC --lookup 0x4011D4 --lookup 0x40126C
```

The tool reads the file as bytes only. It does not load, execute, map, or resolve the PE image. It reports PE32/PE32+ headers, sections, import descriptors, DLL names, imported names/ordinals, IAT RVA/VA, and SHA-256 of the input file.

## Safety and limitations

- Static byte parsing only; no DLL loading or API invocation.
- IAT VAs are computed from the PE preferred image base and FirstThunk RVA.
- Bound imports, delay-load imports, forwarded exports, and runtime relocation are not resolved.
- Malformed or unsupported layouts raise `PEFormatError`; this is an inventory aid, not a complete PE validator.
- For a VB6 executable, corroborate reported slots against disassembly and the exact binary hash before assigning semantics to callsites.
