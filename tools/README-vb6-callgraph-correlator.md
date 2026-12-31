# VB6 call-graph correlator

Correlates exact normalized `procedure_va` and `target_va` fields from
`DE_CALL_GRAPH.csv` with procedure addresses emitted by `vb6_listing_parser.py`.

```sh
python tools/vb6_callgraph_correlator.py listing.json DE_CALL_GRAPH.csv --out callgraph-correlation
python -m unittest tools.tests.test_vb6_callgraph_correlator -v
```

It preserves edge kind (`rel32` versus `me_slot`), slot, instruction bytes,
basis and receiver bytes. It does not infer runtime dispatch or procedure semantics.
