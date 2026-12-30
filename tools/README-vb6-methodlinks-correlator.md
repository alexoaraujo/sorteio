# VB6 MethodLinks correlator

Read-only companion to `vb6_listing_parser.py`. It compares addresses in the parser's
`listing.json` with `target_va` entries of kind `native_jmp` in
`FORM_METHODLINKS_V4.csv`.

```sh
python tools/vb6_methodlinks_correlator.py listing.json FORM_METHODLINKS_V4.csv --out methodlinks-correlation
python -m unittest tools.tests.test_vb6_methodlinks_correlator -v
```

Only normalized exact-address equality is considered a match. Name, form, or slot
similarity is never promoted to a match. Results preserve the listing address source
(`signature_comment` versus heuristic `procedure_name`). A match involving a
heuristic label must be independently verified against PE/disassembly evidence.
