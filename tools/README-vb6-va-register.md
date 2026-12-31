# VB6 VA provenance register

Builds a unified address-level register from `listing.json`, `DE_CALL_GRAPH.csv`
and `FORM_METHODLINKS_V4.csv`. It preserves source-address provenance and counts
static callgraph and MethodLinks references without making semantic inferences.

```sh
python tools/vb6_va_register.py listing.json DE_CALL_GRAPH.csv FORM_METHODLINKS_V4.csv --out va-register
python -m unittest tools.tests.test_vb6_va_register -v
```
