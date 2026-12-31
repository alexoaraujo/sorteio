"""Evidence-backed late-bound Value member metadata for cmdProcessar_UnknownEvent_9."""
from __future__ import annotations
from dataclasses import dataclass

@dataclass(frozen=True)
class ControlValueContract:
    callsite_va: str
    control: str
    vtable_slot: int
    typelib: str
    interface: str
    iid: str
    dispid: int
    member: str = "Value"
    typelib_kind: str = "FUNCTION/PROPERTYGET"
    runtime_wflags: int = 0x3\n    argument_count: int = 0\n    argument_vector_present: bool = False\n    named_argument_count: int = 0\n    named_argument_vector_present: bool = False\n    lcid_source: str = "runtime global field +0x44; fallback 0x409"

_CONTROL_VALUE_ROWS = (
    ("00494E79","txtDt_Inicio",0x39C,"TDBDate","ITDBDate","A49CE0E2-C0F9-11D2-B0EA-00A024695830",0x00,"FUNCTION/PROPERTYGET"),
    ("00494EB8","txtHr_Inicio",0x384,"TDBTime","ITDBTime","66A5AC42-25A9-11D2-9BBF-00A024695830",0x00,"FUNCTION/PROPERTYGET"),
    ("00494F48","txtDt_Fim",0x3A0,"TDBDate","ITDBDate","A49CE0E2-C0F9-11D2-B0EA-00A024695830",0x00,"FUNCTION/PROPERTYGET"),
    ("00494F87","txtHr_Fim",0x388,"TDBTime","ITDBTime","66A5AC42-25A9-11D2-9BBF-00A024695830",0x00,"FUNCTION/PROPERTYGET"),
    ("004950B0","cboTipoRodada",0x36C,"DataWidgets","_DSSDBCombo","4A4AA698-3E6F-11D2-822F-00104B9E07A1",0x2E,"VARIABLE/VARKIND_3"),
    ("004950EF","txtVl_Cartela",0x35C,"TDBNumber","ITDBNumber","49CBFCC1-1337-11D2-9BBF-00A024695830",0x00,"FUNCTION/PROPERTYGET"),
    ("00495852","txtVl_Cartela",0x35C,"TDBNumber","ITDBNumber","49CBFCC1-1337-11D2-9BBF-00A024695830",0x00,"FUNCTION/PROPERTYGET"),
    ("00495954","txtVl_Serie",0x364,"TDBNumber","ITDBNumber","49CBFCC1-1337-11D2-9BBF-00A024695830",0x00,"FUNCTION/PROPERTYGET"),
    ("00495A56","txtVl_Linha",0x368,"TDBNumber","ITDBNumber","49CBFCC1-1337-11D2-9BBF-00A024695830",0x00,"FUNCTION/PROPERTYGET"),
    ("00495B58","txtVl_Bingo",0x374,"TDBNumber","ITDBNumber","49CBFCC1-1337-11D2-9BBF-00A024695830",0x00,"FUNCTION/PROPERTYGET"),
    ("00495C5A","txtQt_BolaMaxima",0x360,"TDBNumber","ITDBNumber","49CBFCC1-1337-11D2-9BBF-00A024695830",0x00,"FUNCTION/PROPERTYGET"),
    ("00495D5C","cboTipoSerie",0x370,"DataWidgets","_DSSDBCombo","4A4AA698-3E6F-11D2-822F-00104B9E07A1",0x2E,"VARIABLE/VARKIND_3"),
    ("00495E5E","txtQt_CartJogador",0x378,"TDBNumber","ITDBNumber","49CBFCC1-1337-11D2-9BBF-00A024695830",0x00,"FUNCTION/PROPERTYGET"),
    ("00495F60","cboTipoRodada",0x36C,"DataWidgets","_DSSDBCombo","4A4AA698-3E6F-11D2-822F-00104B9E07A1",0x2E,"VARIABLE/VARKIND_3"),
    ("00496304","txtIntervalo",0x380,"TDBNumber","ITDBNumber","49CBFCC1-1337-11D2-9BBF-00A024695830",0x00,"FUNCTION/PROPERTYGET"),
)

CONTROL_VALUE_CONTRACTS = tuple(
    ControlValueContract(*row[:7], "Value", row[7]) for row in _CONTROL_VALUE_ROWS
)
_BY_CALLSITE = {item.callsite_va: item for item in CONTROL_VALUE_CONTRACTS}

def get_control_value_contract(callsite_va: str) -> ControlValueContract:
    try:
        return _BY_CALLSITE[callsite_va.upper()]
    except KeyError as exc:
        raise KeyError(f"unknown or unverified LateId callsite: {callsite_va}") from exc

def validate_control_value_contracts() -> None:
    if len(CONTROL_VALUE_CONTRACTS) != 15 or len(_BY_CALLSITE) != 15:
        raise ValueError("expected 15 unique LateId callsites")
    if sum(item.dispid == 0x2E for item in CONTROL_VALUE_CONTRACTS) != 3:
        raise ValueError("expected exactly three combo DISPID 0x2E callsites")
    if any(item.member != "Value" or item.runtime_wflags != 0x3 for item in CONTROL_VALUE_CONTRACTS):
        raise ValueError("unexpected member or runtime dispatch flags")\n    if any(item.argument_count != 0 or item.argument_vector_present or item.named_argument_count != 0 or item.named_argument_vector_present for item in CONTROL_VALUE_CONTRACTS):\n        raise ValueError("expected empty DISPPARAMS for all 15 Value calls")
