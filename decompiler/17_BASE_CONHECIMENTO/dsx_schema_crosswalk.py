#!/usr/bin/env python3
"""Cross-check pending DSX SQL contracts against the schema-only dbBingo MDF catalog."""
import argparse, csv, json, pathlib, re

SQL_KEYWORDS = {
    "select","top","from","where","and","or","not","null","is","as","distinct",
    "count","min","max","sum","avg","order","by","group","having","left","right",
    "inner","outer","join","on","update","set","insert","into","values","delete",
    "like","in","between","case","when","then","else","end","asc","desc","with",
    "return","call","dbo","true","false","getdate"
}
IDENT = re.compile(r"\b[A-Za-z_][A-Za-z0-9_$#]*\b")
TABLE_REF = re.compile(r"\b(?:FROM|JOIN|UPDATE|INTO)\s+(?:(?:\[?dbo\]?)\s*\.\s*)?\[?([A-Za-z_][A-Za-z0-9_$#]*)\]?", re.I)
QUALIFIED = re.compile(r"\b([A-Za-z_][A-Za-z0-9_$#]*)\.([A-Za-z_][A-Za-z0-9_$#]*)\b")
SET_CLAUSE = re.compile(r"\bSET\b(.*?)(?:\bWHERE\b|$)", re.I|re.S)
INSERT_COLS = re.compile(r"\bINTO\s+(?:\[?dbo\]?\s*\.\s*)?\[?([A-Za-z_][A-Za-z0-9_$#]*)\]?\s*\(([^)]*)\)", re.I|re.S)
AS_ALIAS = re.compile(r"\bAS\s+([A-Za-z_][A-Za-z0-9_$#]*)", re.I)

def need(ok, message):
    if not ok:
        raise ValueError(message)

def read_csv(path):
    with path.open("r",encoding="utf-8-sig",newline="") as f:
        return list(csv.DictReader(f))

def norm_dispid(value):
    value=(value or "").strip().upper()
    if value.startswith("0X"): value=value[2:]
    return value.zfill(8)

def clean_sql(sql):
    # Remove literals and comments before token-level schema inspection.
    sql=re.sub(r"'(?:''|[^'])*'"," ",sql)
    sql=re.sub(r"--[^\r\n]*"," ",sql)
    sql=re.sub(r"/\*.*?\*/"," ",sql,flags=re.S)
    return sql

def command_contract(row, schema):
    dispid=row["command_dispid"].upper()
    kind=row["kind"].upper()
    sql=row.get("sql_text","") or ""
    placeholder_count=int(row.get("placeholder_count") or 0)
    actual_placeholders=(row.get("sql_text","") or "").count("?")
    result={
        "command_dispid":dispid,
        "command":row["command"],
        "kind":kind,
        "recordset_dispid":row["recordset_dispid"].upper(),
        "placeholder_count_declared":placeholder_count,
        "placeholder_count_in_serialized_text":actual_placeholders,
        "placeholder_count_matches":placeholder_count==actual_placeholders,
        "tables":[],
        "qualified_columns":[],
        "recognized_columns":[],
        "unclassified_identifiers":[],
        "missing_tables":[],
        "missing_qualified_columns":[],
        "missing_dml_columns":[],
        "status":None
    }
    if kind=="SP":
        target=(row.get("stored_procedure","") or "").split(".")[-1]
        result.update({
            "procedure_target":target,
            "procedure_body_in_mdf":False,
            "status":"PROCEDURE_SIGNATURE_ONLY_BODY_ABSENT_FROM_MDF"
        })
        return result

    cleaned=clean_sql(sql)
    refs=[]
    aliases={}
    for m in TABLE_REF.finditer(cleaned):
        name=m.group(1)
        key=name.casefold()
        refs.append(name)
        aliases[key]=key
        # SQL statements in this DSX use no explicit table aliases; if one is
        # present, accept it only when the next token is not a SQL keyword.
        tail=cleaned[m.end():]
        am=re.match(r"\s+(?:AS\s+)?([A-Za-z_][A-Za-z0-9_$#]*)",tail,re.I)
        if am and am.group(1).casefold() not in SQL_KEYWORDS:
            aliases[am.group(1).casefold()]=key
    unique_refs=list(dict.fromkeys(refs))
    result["tables"]=unique_refs
    missing=[name for name in unique_refs if name.casefold() not in schema]
    result["missing_tables"]=missing
    referenced=[schema[name.casefold()] for name in unique_refs if name.casefold() in schema]
    union=set().union(*(set(t["columns"]) for t in referenced)) if referenced else set()

    # Qualified table.column references are checked against the resolved table/alias.
    for m in QUALIFIED.finditer(cleaned):
        qualifier,column=m.group(1),m.group(2)
        q=qualifier.casefold()
        if q in schema and q not in aliases:
            table_key=q
        else:
            table_key=aliases.get(q)
        # "dbo.Table" is a schema/table qualifier, not a column reference.
        if qualifier.casefold()=="dbo" and column.casefold() in schema:
            continue
        item={"qualifier":qualifier,"column":column}
        if table_key is None:
            item["valid"]=False
            item["reason"]="unresolved_table_qualifier"
            result["missing_qualified_columns"].append(item)
        else:
            item["table"]=schema[table_key]["name"]
            item["valid"]=column.casefold() in schema[table_key]["columns"]
            if not item["valid"]:
                item["reason"]="column_not_in_table"
                result["missing_qualified_columns"].append(item)
            result["qualified_columns"].append(item)

    # Detect schema-known column identifiers anywhere in the SQL text.
    known=set()
    for token in IDENT.findall(cleaned):
        key=token.casefold()
        if key in union:
            known.add(key)
    result["recognized_columns"]=sorted(known)

    # Check UPDATE Assignments and INSERT target column lists explicitly.
    for m in SET_CLAUSE.finditer(cleaned):
        # SET clauses in this DSX are comma-separated simple column = value pairs.
        for sm in re.finditer(r"(?:^|,)\s*\[?([A-Za-z_][A-Za-z0-9_$#]*)\]?\s*=",m.group(1)):
            col=sm.group(1)
            targets=[schema[n.casefold()] for n in unique_refs if n.casefold() in schema]
            if not any(col.casefold() in t["columns"] for t in targets):
                result["missing_dml_columns"].append({"column":col,"context":"UPDATE SET"})
    for m in INSERT_COLS.finditer(cleaned):
        table=m.group(1)
        cols=[x.strip().strip("[]") for x in m.group(2).split(",") if x.strip()]
        t=schema.get(table.casefold())
        for col in cols:
            if not t or col.casefold() not in t["columns"]:
                result["missing_dml_columns"].append({"table":table,"column":col,"context":"INSERT"})
    # Tokens not classified as SQL keywords, table names, aliases, or schema
    # columns are retained as review hints, never silently promoted to columns.
    aliases_declared={m.group(1).casefold() for m in AS_ALIAS.finditer(cleaned)}
    table_keys={n.casefold() for n in unique_refs}
    unclassified=[]
    for token in IDENT.findall(cleaned):
        k=token.casefold()
        if k in SQL_KEYWORDS or k in table_keys or k in aliases_declared or k in aliases or k in union:
            continue
        if k not in unclassified:
            unclassified.append(k)
    result["unclassified_identifiers"]=unclassified
    result["status"]="SQL_SCHEMA_MATCHED" if not (missing or result["missing_qualified_columns"] or result["missing_dml_columns"]) else "SQL_SCHEMA_MISMATCH"
    return result

def main():
    ap=argparse.ArgumentParser()
    ap.add_argument("--contracts",type=pathlib.Path,required=True)
    ap.add_argument("--schema",type=pathlib.Path,required=True)
    ap.add_argument("--out",type=pathlib.Path,required=True)
    args=ap.parse_args()
    manifest=json.loads(args.schema.read_text(encoding="utf-8"))
    source_sha=manifest.get("source_sha256") or manifest.get("summary",{}).get("source_sha256")
    schema_md5=manifest.get("schema_md5") or manifest.get("summary",{}).get("schema_full_normalized_md5")
    need(source_sha=="4a2c637219ac72d9d4e33d1a75d4602d83c129cdc56bf0642203f7117217a0af","MDF source identity")
    need(schema_md5=="0fbb925807214ee58777e5afb6c0614a","MDF schema fingerprint")
    schema={}
    for table,cols in manifest["tables"].items():
        names={((c["name"] if isinstance(c,dict) else c).casefold()) for c in cols}
        schema[table.casefold()]={"name":table,"columns":names}
    coverage={norm_dispid(r["command_dispid"]):r for r in read_csv(args.contracts/"DSX_CALL_COVERAGE.csv")}
    commands={norm_dispid(r["command_dispid"]):r for r in read_csv(args.contracts/"DSX_COMANDOS_COMPLETO.csv")}
    priority={norm_dispid(r["id"]):r for r in read_csv(args.contracts/"DSX_PENDENTES_PRIORIDADE_V2.csv")}
    pending={k for k,r in coverage.items() if r["status"]!="corroborated_static"}
    need(set(coverage)==set(commands),"DSX command inventory mismatch")
    need(pending==set(priority),"DSX pending sets disagree")
    results=[]
    for dispid in sorted(pending):
        row=commands[dispid]
        need(row["recordset_dispid"].upper()==priority[dispid]["recordset_id"].upper(),f"recordset ID mismatch {dispid}")
        results.append(command_contract(row,schema))
    sql=[r for r in results if r["kind"]=="SQL"]
    procs=[r for r in results if r["kind"]=="SP"]
    summary_out={
        "source_mdf_sha256":source_sha,
        "source_schema_md5":schema_md5,
        "dsx_pending_total":len(results),
        "pending_recordset_declared":sum(r["recordset_dispid"]!="FFFFFFFF" for r in results),
        "pending_command_only":sum(r["recordset_dispid"]=="FFFFFFFF" for r in results),
        "pending_sql_commands":len(sql),
        "pending_stored_procedure_commands":len(procs),
        "sql_schema_matched":sum(r["status"]=="SQL_SCHEMA_MATCHED" for r in sql),
        "sql_schema_mismatched":sum(r["status"]=="SQL_SCHEMA_MISMATCH" for r in sql),
        "missing_tables":sum(len(r["missing_tables"]) for r in results),
        "missing_qualified_columns":sum(len(r["missing_qualified_columns"]) for r in results),
        "missing_dml_columns":sum(len(r["missing_dml_columns"]) for r in results),
        "placeholder_count_mismatches":sum(not r["placeholder_count_matches"] for r in results),
        "procedure_bodies_available_in_mdf":0,
        "new_confirmed_dsx_calls":0,
        "runtime_receivers_confirmed":0,
        "semantic_status":"PARTIAL",
        "interpretation":"Schema corroboration only. Does not prove COM receiver, call reachability, procedure body, or runtime DSX execution.",
        "commands":results
    }
    args.out.parent.mkdir(parents=True,exist_ok=True)
    args.out.write_text(json.dumps(summary_out,ensure_ascii=False,indent=2,sort_keys=True)+"\n",encoding="utf-8")
    print(json.dumps({k:v for k,v in summary_out.items() if k!="commands"},ensure_ascii=False,indent=2,sort_keys=True))
    need(len(results)==23,"expected 23 pending DSX commands")
    need(summary_out["pending_recordset_declared"]==11 and summary_out["pending_command_only"]==12,"pending shape mismatch")
    need(summary_out["pending_sql_commands"]==17 and summary_out["pending_stored_procedure_commands"]==6,"pending kind distribution mismatch")
    need(summary_out["sql_schema_matched"]==18 and summary_out["sql_schema_mismatched"]==0,"SQL schema crosswalk mismatch")
    need(summary_out["missing_tables"]==0 and summary_out["missing_qualified_columns"]==0 and summary_out["missing_dml_columns"]==0,"missing table/column references")
    need(summary_out["placeholder_count_mismatches"]==0,"DSX placeholder count mismatch")

if __name__=="__main__":
    main()
