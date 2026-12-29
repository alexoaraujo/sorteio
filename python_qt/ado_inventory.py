"""Inventário de comandos ADO observados estaticamente no cliente VB6.

Este módulo descreve apenas binders e metadados recuperados. Não executa SQL,
não infere corpos de procedures e não cria adaptadores de persistência.
"""
from __future__ import annotations

from dataclasses import dataclass

from .ado_contracts import Direction, ParameterSpec, SP_SORTEIO_PARAMETERS


@dataclass(frozen=True)
class ADOCommandSpec:
    name: str
    command_type: int
    binder_va: str
    parameters: tuple[ParameterSpec, ...]
    evidence: str


def p(name: str, ado_type: str, direction: Direction, *, size: int = 0, note: str = "") -> ParameterSpec:
    return ParameterSpec(name, ado_type, direction, size=size, note=note)


INPUT = Direction.INPUT
OUTPUT = Direction.OUTPUT
INPUT_OUTPUT = Direction.INPUT_OUTPUT


ADO_COMMANDS = (
    ADOCommandSpec("sp_SORTEIO", 4, "0x0049EF10", SP_SORTEIO_PARAMETERS,
                   "qryBINGO.bas 0x0049EF10; parâmetros e copyback rastreados em AUD-365"),
    ADOCommandSpec("sp_NovaRodada", 4, "0x004A11E0", (
        p("Cd_Rodada", "adInteger", INPUT),
        p("Dt_IniSorteio", "adDBTimeStamp", INPUT),
    ), "PARAMETROS_ADO.csv"),
    ADOCommandSpec("UPDATE Programacao SET Situacao = ? WHERE Data = ?", 1, "0x004A3230", (
        p("Situacao", "adTinyInt", INPUT),
        p("Data", "adDate", INPUT),
    ), "PARAMETROS_ADO.csv; comando adCmdText"),
    ADOCommandSpec("sp_FinalizaRodada", 4, "0x004A3EE0", (
        p("ID_Rodada", "adInteger", INPUT, size=4),
    ), "PARAMETROS_ADO.csv; corpo SQL AUD-387; callsite VB6 0x004D1F38 em AUD-388; adaptadores RoundLifecycleRepository C#/Python"),
    ADOCommandSpec("sp_AtuInfoRodada_Config", 4, "0x004A4860", (
        p("Data", "adDate", INPUT_OUTPUT, note="adParamInputOutput"),
        p("Id_Programacao", "adInteger", INPUT_OUTPUT, size=4, note="adParamInputOutput"),
        p("Cd_Rodada", "adInteger", INPUT_OUTPUT, size=4, note="adParamInputOutput"),
    ), "PARAMETROS_ADO.csv; direção 3 nos três parâmetros"),
    ADOCommandSpec("sp_EfetivaCompraCartelas", 4, "0x004A5D70", (
        p("Cd_Jogador", "adInteger", INPUT, size=4),
        p("Qt", "adInteger", INPUT, size=4),
        p("Fl_VendaAntecipada", "adInteger", INPUT, size=4, note="origem Variant Boolean"),
        p("Fl_ProcessandoPreReserva", "adInteger", INPUT, size=4, note="origem Variant Boolean"),
    ), "PARAMETROS_ADO.csv"),
    ADOCommandSpec("UPDATE Rodadas Set StatusRodada = ?, Fl_Interrompida = ? Where ID_Rodada = ?", 1, "0x004A9530", (
        p("StatusRodada", "adTinyInt", INPUT),
        p("Fl_Interrompida", "adInteger", INPUT, note="origem Variant Boolean"),
        p("ID_Rodada", "adInteger", INPUT, size=4),
    ), "binário: CommandType=adCmdText; UPDATE textual; sp_AtuStatusRodada é contexto de guarda/erro"),
    ADOCommandSpec("sp_InterrompeRodada", 4, "0x004AA570", (
        p("ID_Rodada", "adInteger", INPUT, size=4),
    ), "PARAMETROS_ADO.csv; corpo SQL AUD-387; callsite VB6 0x004B0D93 em AUD-388; adaptadores RoundLifecycleRepository C#/Python"),
    ADOCommandSpec("sp_RestartaVendaRodada", 4, "0x004AAF50", (
        p("ID_Rodada", "adInteger", INPUT, size=4),
    ), "PARAMETROS_ADO.csv; corpo SQL AUD-387; callsite VB6 0x004BBF34 condicional em AUD-388; AUD-392 confirma arg_C como ponteiro para int16 signed usado como guarda zero/não-zero, mas origem e semântica de negócio desconhecidas; adaptadores RoundLifecycleRepository C#/Python"),
    ADOCommandSpec("sp_AtuTempoRodada", 4, "0x004AB930", (
        p("ID_Rodada", "adInteger", INPUT, size=4),
    ), "PARAMETROS_ADO.csv"),
)


def get_command(name: str) -> ADOCommandSpec:
    for command in ADO_COMMANDS:
        if command.name == name:
            return command
    raise KeyError(name)


def validate_command_inventory(actual: ADOCommandSpec) -> None:
    expected = get_command(actual.name)
    if actual != expected:
        raise ValueError(f"Contrato ADO divergente: {actual.name}")
