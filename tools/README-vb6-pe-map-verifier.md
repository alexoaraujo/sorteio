# PE map verifier for DE_CALL_GRAPH

Checks each graph callsite against the referenced static PE map text:
- exact instruction bytes at `call_va`;
- for `rel32`, recomputes the E8/E9 signed displacement target;
- for `me_slot`, checks FF /2 (indirect CALL) and the encoded slot displacement.

```sh
python tools/vb6_pe_map_verifier.py DE_CALL_GRAPH.csv path/to/01_DESMONTAGEM --out pe-map-verification
python -m unittest tools.tests.test_vb6_pe_map_verifier -v
```

A pass validates static map consistency only; it does not execute the program or prove
receiver identity, runtime dispatch, or semantic equivalence.
