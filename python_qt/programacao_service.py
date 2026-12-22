"""Serviço de geração/atualização de programação, sem dependência de banco.

Ordem do update reproduzida: confirmar -> DELETE inclusivo -> INSERTs
individuais em sequência. Nenhuma transação é presumida.
"""
from __future__ import annotations
from dataclasses import dataclass
from datetime import datetime
from typing import Protocol, Sequence
from .programacao import Programacao, dentro_do_periodo, proximo_horario


@dataclass(frozen=True, slots=True)
class DadosGeracao:
    inicio: datetime
    fim: datetime
    intervalo_minutos: int
    vl_cartela: object
    vl_serie: object
    vl_linha: object
    vl_bingo: object
    qt_bola_maxima: int
    tipo_serie: int
    qt_cart_jogador: int
    tipo_rodada: int


def gerar_registros(dados: DadosGeracao, *, confirmou_cartela_zero: bool = False) -> list[Programacao]:
    if dados.intervalo_minutos <= 0:
        raise ValueError("O intervalo deve ser maior que zero.")
    if dados.fim < dados.inicio:
        raise ValueError("O horário final não pode anteceder o inicial.")
    if dados.tipo_rodada != 0 and dados.vl_cartela == 0 and not confirmou_cartela_zero:
        raise PermissionError("É necessária confirmação explícita para cartela zerada.")
    registros: list[Programacao] = []
    instante = dados.inicio
    while dentro_do_periodo(instante, dados.fim):
        registros.append(Programacao(
            data=instante,
            vl_cartela=dados.vl_cartela,
            vl_serie=dados.vl_serie,
            vl_linha=dados.vl_linha,
            vl_bingo=dados.vl_bingo,
            qt_bola_maxima=dados.qt_bola_maxima,
            tipo_serie=dados.tipo_serie,
            qt_cart_jogador=dados.qt_cart_jogador,
            tipo_rodada=dados.tipo_rodada,
            fl_habilitar_pre_venda=True,
            situacao=0,
        ))
        instante = proximo_horario(instante, dados.intervalo_minutos)
    return registros


class ProgramacaoRepository(Protocol):
    def delete_interval(self, inicio: datetime, fim: datetime) -> None: ...
    def insert(self, registro: Programacao) -> None: ...


@dataclass(frozen=True, slots=True)
class UpdateResult:
    deleted_interval: tuple[datetime, datetime]
    inserted_count: int


class ProgramacaoService:
    def __init__(self, repository: ProgramacaoRepository) -> None:
        self._repository = repository

    def atualizar_intervalo(
        self, registros: Sequence[Programacao], inicio: datetime, fim: datetime,
        *, confirmado: bool,
    ) -> UpdateResult | None:
        if fim < inicio:
            raise ValueError("O fim do intervalo não pode anteceder o início.")
        if not confirmado:
            return None
        # A fonte faz DELETE antes de percorrer e inserir. Não inventar transação.
        self._repository.delete_interval(inicio, fim)
        inseridos = 0
        for registro in registros:
            if inicio <= registro.data <= fim:
                self._repository.insert(registro)
                inseridos += 1
        return UpdateResult((inicio, fim), inseridos)
