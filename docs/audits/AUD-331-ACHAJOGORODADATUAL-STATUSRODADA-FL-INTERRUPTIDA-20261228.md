# AUD-331 — AchaJogoRodadaAtual: UPDATE textual de StatusRodada e limpeza de Fl_Interrompida

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Chamador:** `frmSorteioRandomico.AchaJogoRodadaAtual(pID_Rodada)`, início `004CE2B0`.

## 1. Chamada ao wrapper Proc_14_8

- CALL rel32: `004CE92D` → `Rotinas.Proc_14_8_4A9530`.
- O wrapper executa SQL textual:
  `UPDATE Rodadas Set StatusRodada = ?, Fl_Interrompida = ? Where ID_Rodada = ?`.
- Parâmetros:
  - `StatusRodada`: `adTinyInt`, entrada;
  - `Fl_Interrompida`: `adInteger`, entrada;
  - `ID_Rodada`: `adInteger`, entrada.

## 2. Argumentos observados

O chamador passa:
- argumento 1: endereço de variável local que fornece `StatusRodada`;
- argumento 2: endereço de variável local com valor imediato `0`, usado como `Fl_Interrompida`;
- argumento 3: parâmetro `pID_Rodada` recebido pela função.

Assim, o UPDATE é direcionado ao `ID_Rodada` recebido e envia `Fl_Interrompida=0`. O valor concreto de `StatusRodada` é preparado a partir de um Variant/local, mas sua origem semântica não foi fechada nesta etapa.

## 3. Contexto da função

A rotina referencia:
- `Não existem Jogos Cadastrados ou Jogos já realizados para a Rodada !`;
- `INICIAR RODADA`;
- `Sem Jogo`;
- `VerRodadaJogoValido`;
- `Select StatusRodada From Rodadas Where ID_Rodada = `;
- `Rodada não Iniciada ou Terminada !!!`;
- `INFORMAR BOLA SORTEADA`;
- `SortearBola`;
- `FinalizarRodada`;
- `Rodada Finalizada !!!`.

A rotina tem papel amplo na verificação/execução de jogos da rodada. A atualização de status/flag ocorre como parte desse fluxo.

## 4. Distinção importante

`sp_AtuStatusRodada` não é o CommandText do wrapper. Essa string aparece apenas no caminho de guarda/erro (AUD-325). O comando efetivamente executado por `Proc_14_8` é o UPDATE textual acima.

## 5. Limites

- O valor de `StatusRodada` enviado pelo chamador permanece sem identificação semântica.
- A chamada estática não comprova execução nem commit.
- Não se conclui que o valor zero para `Fl_Interrompida` tenha sido persistido.
- A rotina também contém consultas e operações de jogo/prêmios; elas não são integralmente auditadas neste relatório.

## 6. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Nenhum UPDATE foi executado, nenhum banco foi acessado, nenhum DML foi realizado, e não houve alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
