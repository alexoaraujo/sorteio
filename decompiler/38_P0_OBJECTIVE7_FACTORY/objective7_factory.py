#!/usr/bin/env python3
"""Static proof of the conditional COM class-factory contract for Sorteio."""
import argparse, json, pathlib, struct, sys
HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / "decompiler/35_P0_STARTUP_STORAGE"))
from startup_storage import PEImage, blob, import_at, rd32, require, own
ASSOC = json.loads((ROOT / "decompiler/36_P0_ASSOCIATION_FACTORY/evidence.json").read_text(encoding="utf-8"))
REG = json.loads((ROOT / "decompiler/37_P0_THREAD_REGISTRY_QI/class_registry_evidence.json").read_text(encoding="utf-8"))
MSD = json.loads((ROOT / "decompiler/37_P0_THREAD_REGISTRY_QI/msderun_qi_evidence.json").read_text(encoding="utf-8"))
CLSID_RAW = bytes.fromhex("f26b5c3da369d011b39300a0c9055d8e")
IID_IUNKNOWN = bytes.fromhex("0000000000000000c000000000000046")
IID_ICLASSFACTORY = bytes.fromhex("0100000000000000c000000000000046")
IID_ICLASSFACTORY2 = bytes.fromhex("8fb296b1b4ba1a10b69c00aa00341d07")
FACTORY_VTABLE = (0x5720888E, 0x5720891E, 0x5720892B, 0x57208950, 0x572089BD, 0x572089DC, 0x57208A22, 0x57208A80)

def edge(img, site, target):
    b = img.read_raw(site, 5)
    require(b[0] == 0xE8 and ((site + 5 + struct.unpack_from("<i", b, 1)[0]) & 0xffffffff) == target,
            "CALL edge %08X -> %08X" % (site, target))

def exact(img, site, raw, label):
    require(img.read_raw(site, len(bytes.fromhex(raw))) == bytes.fromhex(raw), label)

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", type=pathlib.Path, required=True)
    a = ap.parse_args()
    out = a.out.resolve()
    require(not out.is_relative_to(ROOT) and not out.exists(), "fresh external output")
    out.mkdir(parents=True)
    rt = PEImage(ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    exe = PEImage(ROOT / "decompiler/sorteio_original/Sorteio.exe")
    de = PEImage(ROOT / "decompiler/sorteio_original/MSDERUN.DLL")
    require(blob(rt) == ASSOC["runtime_blob"], "MSVBVM60 original blob")
    require(blob(exe) == ASSOC["exe_blob"], "Sorteio original blob")
    require(blob(de) == MSD["blobs"]["msderun"], "MSDERUN original blob")

    for site, target in (("66068F65", "6606E3BC"), ("6606E3C6", "6606E581"),
                         ("6606E410", "6606FF18"), ("6606E46C", "6606FF18")):
        edge(rt, int(site, 16), int(target, 16))
    exact(rt, 0x66068F10, "807837207437", "tag-20h caller gate")
    exact(rt, 0x66068F4D, "8b4328c1e01ec1f81f84c07422", "request bit-1 outer argument selector")
    exact(rt, 0x66068F5A, "8b430c8d4dfc518b4e7c50", "bit-set argument and join")
    exact(rt, 0x66068F7C, "33c0ebdd", "bit-clear zero and jump to join 66068F5D")
    exact(rt, 0x6606E3D1, "8b480485c9747a51", "cache key alias branch")
    exact(rt, 0x6606E452, "50eb84", "cache key original record")
    edge(rt, 0x6606E3D9, 0x6600C165)
    exact(rt, 0x6606E3F7, "85c00f859a000000", "cache hit skips class-object acquisition")
    exact(rt, 0x6606E3EE, "81c2840000008955f8", "factory CLSID field +84h")
    exact(rt, 0x6606E455, "81c184000000894df8", "factory CLSID fallback field +84h")

    exact(rt, 0x6606E3FF, "8d45fcbfd007036650576a006a01ff75f8e8031b0000", "CoGetClassObject argument setup")
    exact(rt, 0x6606FF18, ASSOC["rt_locks"]["6606FF18"], "CoGetClassObject wrapper bytes")
    require(import_at(rt, 0x6600195C) == ("ole32.dll", "CoGetClassObject"), "CoGetClassObject IAT")
    require(rt.read_raw(0x660307D0, 16) == IID_ICLASSFACTORY, "requested IID_IClassFactory")
    require(rt.read_raw(0x660307C0, 16) == IID_ICLASSFACTORY2, "IID_IClassFactory2")
    require(rt.read_raw(0x6601A0F0, 16) == IID_IUNKNOWN, "created object IID_IUnknown")

    exact(rt, 0x6606E493, "ff51108b45fc", "IClassFactory::LockServer slot +10h")
    exact(rt, 0x6606E49F, "83b99400000000", "metadata +94h branch")
    exact(rt, 0x6606E4A8, "744c8d55f85268c007036650ff1185c07c92", "IClassFactory2 QueryInterface branch")
    exact(rt, 0x6606E4DA, "ff511c8bf0", "IClassFactory2::CreateInstanceLic slot +1Ch")
    exact(rt, 0x6606E503, "ff510c85c0", "IClassFactory::CreateInstance slot +0Ch")
    exact(rt, 0x6606E525, "8981bc0e0000", "created object publication at context +0EBCh")

    require(exe.read_raw(0x40D8FC + 0x30, 16) == CLSID_RAW, "Sorteio embedded DE CLSID")
    require(exe.read_raw(0x40D92C, 16) == CLSID_RAW, "Sorteio startup DE CLSID")
    require([r["clsid_raw"] for r in REG["rows"][:2]] == [CLSID_RAW.hex(), CLSID_RAW.hex()], "startup external class records")
    require(de.read_raw(0x57212540, 16) == CLSID_RAW, "MSDERUN class-table CLSID")
    descriptor = rd32(de, 0x572151BC)
    require(descriptor == 0x572150C0, "MSDERUN CLSID descriptor pointer")
    require(rd32(de, descriptor) == 0x57212540, "MSDERUN descriptor GUID pointer")
    require(rd32(de, descriptor + 0x10) == 0x57204458, "MSDERUN DE creation callback")
    require(rd32(de, descriptor + 0x14) == 0, "MSDERUN DE license callback slot")
    require(de.read_raw(0x57212AB8, 32) == struct.pack("<8I", *FACTORY_VTABLE), "MSDERUN IClassFactory2 vtable")
    require(de.read_raw(0x57213180, 16) == IID_ICLASSFACTORY, "MSDERUN IID_IClassFactory")
    require(de.read_raw(0x57213170, 16) == IID_ICLASSFACTORY2, "MSDERUN IID_IClassFactory2")
    require(de.read_raw(0x57213030, 16) == IID_IUNKNOWN, "MSDERUN IID_IUnknown")

    for site in ("5720815E", "572081D3", "57208854", "57208950", "57208AEA", "57204458"):
        raw = MSD["locks"][site]
        require(de.read_raw(int(site, 16), len(bytes.fromhex(raw))) == bytes.fromhex(raw), "MSDERUN factory lock " + site)
    cfg = own.structural_cfg(rt, 0x6606E3BC, [(0x6606E3BC, 0x6606E544)], budget=16000)
    require(not cfg["stops"] and not cfg["budget_exhausted"], "factory CFG closure")

    result = {
        "status": "PASS_STATIC_FACTORY_BINDING",
        "scope": "original-byte static proof; no COM activation or application execution",
        "source_blobs": {"sorteio_exe": blob(exe), "msvbvm60": blob(rt), "msderun": blob(de)},
        "caller": {"entry": "66068EFE", "factory_call": "66068F65", "target": "6606E3BC",
                   "condition": "record tag 20h; both request bit-1 paths structurally converge at 66068F65; bit set supplies [EBX+0Ch], bit clear supplies zero"},
        "factory": "6606E3BC",
        "factory_cfg": {"instructions": len(cfg["instructions"]), "edges": len(cfg["edges"]),
                        "stops": cfg["stops"], "budget_exhausted": cfg["budget_exhausted"]},
        "cocreate": {"wrapper": "6606FF18", "iat": "6600195C", "api": "ole32!CoGetClassObject",
                     "clsctx": "1 (CLSCTX_INPROC_SERVER)", "requested_iid": "IClassFactory",
                     "clsid_source": "metadata via [ESI+18h]+74h; nonnull alias +84h else metadata +84h; actual value at use unproven"},
        "clsid": "3D5C6BF2-69A3-11D0-B393-00A0C9055D8E",
        "msderun_static_class_entry": {"descriptor": "572150C0", "guid": "57212540",
                                       "creation_callback": "57204458", "factory_vtable": "57212AB8",
                                       "create_instance": "57208950", "lock_server": "572089BD",
                                       "create_instance_lic": "57208A80"},
        "factory_modes": {"standard": "IClassFactory::CreateInstance (+0Ch)",
                          "licensed": "QI IClassFactory2 then CreateInstanceLic (+1Ch)",
                          "selector": "metadata +94h"},
        "lock_server": "LockServer(TRUE) via slot +10h on a conditional cache-miss path; cache hit skips this site",
        "published_object_field": "context +0EBCh",
        "registered_server_identity_confirmed": False,
        "runtime_factory_call_observed": False,
        "actual_sorteio_instance_confirmed": False,
        "objective6_remains_open": True,
        "objective7_status": "STATIC_FACTORY_BINDING_CONFIRMED_RUNTIME_SERVER_UNPROVEN",
        "next_gate": "observe CoGetClassObject resolution and factory result on the actual original application instance in isolated lab"
    }
    (out / "objective7_factory.json").write_text(json.dumps(result, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    print(json.dumps(result, indent=2))

if __name__ == "__main__":
    main()
