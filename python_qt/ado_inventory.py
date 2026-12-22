"""Inventário de comandos ADO parametrizados observados estaticamente no VB6.

Registra o contexto do binder separadamente do texto real do comando: alguns
contextos com nome sp_* executam SQL adCmdText, não stored procedures.
Não executa SQL nem infere corpos T-SQL.
"""
from __future__ import annotations

from dataclasses import dataclass
from enum import IntEnum

from .ado_contracts import Direction, ParameterSpec, SP_SORTEIO_PARAMETERS


class CommandType(IntEnum):
    UNKNOWN = 0
    TEXT = 1
    STORED_PROCEDURE = 4


@dataclass(frozen=True)
class ADOCommandSpec:
    context: str
    command_text: str
    command_type: CommandType
    binder_va: str
    parameters: tuple[ParameterSpec, ...]
    evidence: str


def p(name: str, ado_type: str, direction: Direction, *, size: int = 0, note: str = "") -> ParameterSpec:
    return ParameterSpec(name, ado_type, direction, size=size, note=note)


INPUT = Direction.INPUT
INPUT_OUTPUT = Direction.INPUT_OUTPUT


ADO_COMMANDS = (
    ADOCommandSpec("sp_SORTEIO", "sp_SORTEIO", CommandType.STORED_PROCEDURE, "0x0049EF10", SP_SORTEIO_PARAMETERS,
                   "PARAMETROS_ADO.csv; copyback dos quatro outputs"),
    ADOCommandSpec("sp_NovaRodada", "sp_NovaRodada", CommandType.STORED_PROCEDURE, "0x004A11E0", (
        p("Cd_Rodada", "adInteger", INPUT),
        p("Dt_IniSorteio", "adDBTimeStamp", INPUT),
    ), "COMANDOS_ADO.csv; PARAMETROS_ADO.csv"),
    ADOCommandSpec("rsPausa", "Select Rodadas_Pausadas.*, Usuarios.Apelido as UsuPausa From Rodadas_Pausadas left join Usuarios on Usuarios.Cd_Usuario = Rodadas_Pausadas.Cd_UsuPausa Where ID_Rodada = ?", CommandType.TEXT, "0x004A25E0", (
        p("ID_Rodada", "adInteger", INPUT, size=4),
    ), "COMANDOS_ADO.csv; adCmdText"),
    ADOCommandSpec("sp_AtualizaSituacaoProgramacao", "UPDATE Programacao SET Situacao = ? WHERE Data = ?", CommandType.TEXT, "0x004A3230", (
        p("Situacao", "adTinyInt", INPUT),
        p("Data", "adDate", INPUT),
    ), "COMANDOS_ADO.csv; adCmdText, não stored procedure"),
    ADOCommandSpec("sp_FinalizaRodada", "sp_FinalizaRodada", CommandType.STORED_PROCEDURE, "0x004A3EE0", (
        p("ID_Rodada", "adInteger", INPUT, size=4),
    ), "PARAMETROS_ADO.csv; corpo T-SQL ausente"),
    ADOCommandSpec("sp_AtuInfoRodada_Config", "sp_AtuInfoRodada_Config", CommandType.STORED_PROCEDURE, "0x004A4860", (
        p("Data", "adDate", INPUT_OUTPUT, note="adParamInputOutput"),
        p("Id_Programacao", "adInteger", INPUT_OUTPUT, size=4, note="adParamInputOutput"),
        p("Cd_Rodada", "adInteger", INPUT_OUTPUT, size=4, note="adParamInputOutput"),
    ), "PARAMETROS_ADO.csv; direção 3 nos três parâmetros"),
    ADOCommandSpec("sp_CompraCartelas", "sp_EfetivaCompraCartelas", CommandType.STORED_PROCEDURE, "0x004A5D70", (
        p("Cd_Jogador", "adInteger", INPUT, size=4),
        p("Qt", "adInteger", INPUT, size=4),
        p("Fl_VendaAntecipada", "adInteger", INPUT, size=4, note="origem Variant Boolean"),
        p("Fl_ProcessandoPreReserva", "adInteger", INPUT, size=4, note="origem Variant Boolean"),
    ), "COMANDOS_ADO.csv; contexto VB6 sp_CompraCartelas"),
    ADOCommandSpec("VerStatusRodada", "Select (Select StatusRodada From Rodadas Where ID_Rodada = ?) as StatusRodada, getDate() as Dt", CommandType.TEXT, "0x004A7BA0", (
        p("ID_Rodada", "adInteger", INPUT, size=4),
    ), "COMANDOS_ADO.csv; adCmdText"),
    ADOCommandSpec("Dt_Servidor", "Select getDate() as Dt_Atual", CommandType.UNKNOWN, "0x004A1DE0", (),
                   "COMANDOS_ADO.csv; adCmdUnknown, Recordset"),
    ADOCommandSpec("rsAcompProgramacao", "Select Top 8 ID_Programacao, Convert(varchar(10), Data, 103) + ' ' + Convert(varchar(5), Data, 114) as Dt, TpRodada.Descricao As TipoRodada, Cd_Rodada, Vl_Linha, Vl_Bingo, Fl_HabilitarPreVenda, Fl_HabilitarVendaAntecipada, Situacao, StProgramacao.Descricao as DescSituacao From Programacao Prog left join DescTipoRodada TpRodada on TpRodada.Cd_TipoRodada = TipoRodada left join DescSituacaoProgramacao StProgramacao on StProgramacao.Cd_SituacaoProgramacao = Situacao Where Data > getDate() and Situacao <> 2 Order BY Data", CommandType.TEXT, "0x004A7190", (),
                   "COMANDOS_ADO.csv; Recordset sem parâmetros"),
    ADOCommandSpec("rsQtJogadorRodada", "Select Count(Distinct Cd_Jogador) as Qt From Cartelas Where Not Cd_Jogador is Null", CommandType.TEXT, "0x004A8C20", (),
                   "COMANDOS_ADO.csv; Recordset sem parâmetros"),
    ADOCommandSpec("rsInfoRodadaAtual", "Select Top 1 ID_Rodada, Cd_Rodada, Dt_IniRodada, TipoRodada, StatusRodada, Vl_Linha, Vl_Bingo, Tempo_Ini_Rodada, Tempo_Fim_Venda From Rodadas Order By ID_Rodada Desc", CommandType.TEXT, "0x004AC310", (),
                   "COMANDOS_ADO.csv; Recordset sem parâmetros"),
    ADOCommandSpec("sp_AtuStatusRodada", "Update Rodadas Set StatusRodada = ?, Fl_Interrompida = ? Where ID_Rodada = ?", CommandType.TEXT, "0x004A9530", (
        p("StatusRodada", "adTinyInt", INPUT),
        p("Fl_Interrompida", "adInteger", INPUT, note="origem Variant Boolean"),
        p("ID_Rodada", "adInteger", INPUT, size=4),
    ), "COMANDOS_ADO.csv; adCmdText, não stored procedure"),
    ADOCommandSpec("sp_InterrompeRodada", "sp_InterrompeRodada", CommandType.STORED_PROCEDURE, "0x004AA570", (
        p("ID_Rodada", "adInteger", INPUT, size=4),
    ), "COMANDOS_ADO.csv; PARAMETROS_ADO.csv"),
    ADOCommandSpec("sp_RestartaVendaRodada", "sp_RestartaVendaRodada", CommandType.STORED_PROCEDURE, "0x004AAF50", (
        p("ID_Rodada", "adInteger", INPUT, size=4),
    ), "COMANDOS_ADO.csv; PARAMETROS_ADO.csv"),
    ADOCommandSpec("sp_AtuTempoRodada", "sp_AtuTempoRodada", CommandType.STORED_PROCEDURE, "0x004AB930", (
        p("ID_Rodada", "adInteger", INPUT, size=4),
    ), "COMANDOS_ADO.csv; PARAMETROS_ADO.csv"),
)


def get_command(context: str) -> ADOCommandSpec:
    for command in ADO_COMMANDS:
        if command.context == context:
            return command
    raise KeyError(context)


def validate_command_inventory(actual: ADOCommandSpec) -> None:
    expected = get_command(actual.context)
    if actual != expected:
        raise ValueError(f"Contrato ADO divergente: {actual.context}")

@dataclass(frozen=True)
class ADOCallSites:
    command_execute: tuple[str, ...] = ()
    connection_execute: tuple[str, ...] = ()
    recordset_open: tuple[str, ...] = ()
    err_number: str | None = None
    err_raise: str | None = None


# VA fields transcribed from COMANDOS_ADO.csv. Empty tuples mean no call site
# of that kind was recovered for the binder.
ADO_CALL_SITES = {
    "sp_SORTEIO": ADOCallSites(("0x0049FC95", "0x004A08EB"), err_number="0x004A1063", err_raise="0x004A10CA"),
    "sp_NovaRodada": ADOCallSites(("0x004A1AE8",), err_number="0x004A1C65", err_raise="0x004A1CCC"),
    "Dt_Servidor": ADOCallSites(connection_execute=("0x004A211A",), recordset_open=("0x004A2469",), err_number="0x004A24D0"),
    "rsPausa": ADOCallSites(recordset_open=("0x004A2C9D",), err_number="0x004A3097", err_raise="0x004A30FE"),
    "sp_AtualizaSituacaoProgramacao": ADOCallSites(("0x004A37C3", "0x004A3BEA"), err_number="0x004A3D67", err_raise="0x004A3DCE"),
    "sp_FinalizaRodada": ADOCallSites(("0x004A42EB", "0x004A4569"), err_number="0x004A46E6", err_raise="0x004A474D"),
    "sp_AtuInfoRodada_Config": ADOCallSites(("0x004A4FA6", "0x004A5591"), err_number="0x004A5BB4", err_raise="0x004A5C1E"),
    "sp_CompraCartelas": ADOCallSites(("0x004A6655", "0x004A6E5E"), err_number="0x004A6FDE", err_raise="0x004A7048"),
    "rsAcompProgramacao": ADOCallSites(recordset_open=("0x004A7801",), err_number="0x004A79F3", err_raise="0x004A7A5D"),
    "VerStatusRodada": ADOCallSites(recordset_open=("0x004A82B6",), err_number="0x004A8A91", err_raise="0x004A8AF8"),
    "rsQtJogadorRodada": ADOCallSites(recordset_open=("0x004A91B2",), err_number="0x004A939B", err_raise="0x004A9402"),
    "sp_AtuStatusRodada": ADOCallSites(("0x004A9CA4", "0x004AA270"), err_number="0x004AA3ED", err_raise="0x004AA454"),
    "sp_InterrompeRodada": ADOCallSites(("0x004AA9D4", "0x004AAC51"), err_number="0x004AADCE", err_raise="0x004AAE35"),
    "sp_RestartaVendaRodada": ADOCallSites(("0x004AB3B4", "0x004AB631"), err_number="0x004AB7AE", err_raise="0x004AB815"),
    "sp_AtuTempoRodada": ADOCallSites(("0x004ABD94", "0x004AC011"), err_number="0x004AC18E", err_raise="0x004AC1F5"),
    "rsInfoRodadaAtual": ADOCallSites(recordset_open=("0x004AC8C3",), err_number="0x004ACAAF", err_raise="0x004ACB16"),
}


def validate_call_site_coverage() -> None:
    if set(ADO_CALL_SITES) != {command.context for command in ADO_COMMANDS}:
        raise ValueError("Cobertura dos call sites ADO diverge do inventário de binders")
