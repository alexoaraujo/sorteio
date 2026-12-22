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
