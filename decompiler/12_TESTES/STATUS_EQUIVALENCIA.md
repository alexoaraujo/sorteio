# Testes de equivalência — status atualizado

## Estado

Nenhum teste dinâmico foi executado nesta passagem. Nenhum EXE, DLL ou OCX foi executado. Os testes abaixo são plano para laboratório isolado, não resultados.

## Casos prioritários

| ID | Caso | Evidência de referência | Resultado atual |
|---|---|---|---|
| EQ-001 | Inicialização da matriz 1..90 | `Proc_15_20_4BC830`, loop de 1 a 90 | Código x86 observado; sem teste runtime |
| EQ-002 | Fisher–Yates descendente | `rtcRandomize`, `rtcRandomNext`, `__vbaFPFix`, `__vbaFpI2` | Pseudocódigo reconstruído; sem comparação runtime |
| EQ-003 | Índices válidos | `j = Fix(i*Rnd())+1`, loop i=90..1 | Inferência matemática da instrução; sem teste |
| EQ-004 | Consumo sequencial | `Me+0x9C`, `Me+0x90`, `Me+0xA0` | Fluxo x86 observado; sem teste |
| EQ-005 | Binder `sp_SORTEIO` | CommandText/CommandType/Execute | Chamada ADO confirmada estaticamente |
| EQ-006 | Parâmetros ADO | 3 Input, 4 Output | Tipos/direções e copyback confirmados estaticamente |
| EQ-007 | Escrita em `BolasRodada` | Corpo de `sp_SORTEIO` | BLOCKED — MDF ainda não anexado; DDL disponível não contém procedures; writer/DML não provados |
| EQ-008 | Cancelamento | `Fl_Cancelar` e `Fl_Cancelada` | BLOCKED — semântica SQL não provada |
| EQ-009 | Fim de rodada | `FimRodada` Output, dispatch do formulário, `Proc_15_40`, binder `sp_FinalizaRodada` | Dispatch, parâmetro ID_Rodada e SQL cliente de vencedores/prêmios observados; corpo SQL e atomicidade ausentes |
| EQ-010 | Controles ActiveX | TypeLibs e métodos públicos | Assinaturas/alguns corpos x86; sem teste COM |
| EQ-011 | Cancelamento/transação | `Fl_Cancelar`, `Fl_Cancelada`, módulos SQL | BLOCKED — semântica de cancelamento e transação server-side não recuperadas |
| EQ-012 | Finalização financeira | `sp_FinalizaRodada`, `GanhadoresRodada`, `Jogador.Premios` | SQL cliente estático observado; procedure e efeitos totais não testados |

## Ambiente necessário

- VM Windows x86 isolada, snapshot antes/depois.
- Runtime VB6 e versões exatas dos controles ActiveX.
- Banco SQL Server 2016+ descartável, restaurado de backup autorizado da versão correspondente; o MDF anexado exige LDF compatível ou recuperação em cópia isolada.
- Captura de SQL Profiler/Extended Events e logs ADO.
- Dados sintéticos e IDs de rodada não produtivos.
- Hashes dos binários usados no teste.
- Repetição com sementes controladas em harness separado, se possível; o caminho observado chama `Randomize()` sem argumento explícito.

## Critérios de aprovação

1. A sequência deve ser comparada com o binário original sob condições de seed/tempo equivalentes.
2. Os sete parâmetros enviados devem corresponder aos valores e tipos observados.
3. Os quatro outputs devem ser iguais após conversão/copyback (as gravações ByRef estão agora confirmadas estaticamente).
4. O banco deve apresentar exatamente os mesmos efeitos, registros e transações.
5. Pausa, cancelamento, erro e finalização devem produzir o mesmo estado final.
6. Os controles ActiveX devem expor os mesmos eventos, propriedades e resultados visuais relevantes.

Não marcar PASS sem evidência reproduzível e logs. O anexo dbBingo.sql não é backup lógico completo (cria Projeto_Auditoria e não inclui procedures); o dbBingo.mdf não foi anexado nesta execução. Nenhum binário foi executado, e equivalência real permanece HOLD.
