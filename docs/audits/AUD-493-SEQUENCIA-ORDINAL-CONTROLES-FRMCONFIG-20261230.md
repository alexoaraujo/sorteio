# AUD-493 — SEQUENCIA DO CAMPO +3 NOS REGISTROS DE CONTROLES

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: d4559d7b4293ad0ed271bc30b229755166071ad7

## 1. Objetivo

Verificar se o quarto byte do prefixo dos registros de `frmConfigGeralRodada` apresenta uma sequencia consistente que possa representar um ordinal de controle, sem assumir antecipadamente sua semantica.

## 2. Metodo e correcao de contagem

Foram comparados os valores do byte no deslocamento relativo `+3` dos registros, usando os offsets validados em AUD-490 e os bytes lidos diretamente do PE.

**Correcao de AUD-490:** a saida bruta da enumeracao contem 37 registros no bloco examinado: um registro do formulario e 36 registros de controles. A mencao a "38 registros" em AUD-490 foi um erro de contagem textual; a validacao de correspondencia de nomes foi executada sobre os 37 registros efetivamente enumerados. O resultado positivo individual de cada linha permanece valido.

## 3. Sequencia observada

O byte no deslocamento relativo `+3` assume os valores de `0x00` a `0x24`, sem lacunas e sem repeticoes, quando os registros sao ordenados por esse valor:

| Campo +3 | Registro |
|---:|---|
| `0x00` | `frmConfigGeralRodada` |
| `0x01` | `lblVl_Cartela` |
| `0x02` | `lblVl_Serie` |
| `0x03` | `lblVl_Linha` |
| `0x04` | `lblVl_Bingo` |
| `0x05` | `lblVl_Acumulado` |
| `0x06` | `lblVl_SuperBingo` |
| `0x07` | `lblQt_BolaMaxima` |
| `0x08` | `lblTipoSerie` |
| `0x09` | `lblQt_CartJogador` |
| `0x0A` | `Label1` |
| `0x0B` | `SSPanel1` |
| `0x0C` | `pnlVlCartela` |
| `0x0D` | `txtVl_Cartela` |
| `0x0E` | `pnlVlSerie` |
| `0x0F` | `txtVl_Serie` |
| `0x10` | `pnlVlLinha` |
| `0x11` | `txtVl_Linha` |
| `0x12` | `pnlVlBingo` |
| `0x13` | `txtVl_Bingo` |
| `0x14` | `pnlVlAcumulado` |
| `0x15` | `txtVl_Acumulado` |
| `0x16` | `pnlVlSuperBingo` |
| `0x17` | `txtVl_SuperBingo` |
| `0x18` | `pnlQtBolaMaxima` |
| `0x19` | `txtQt_BolaMaxima` |
| `0x1A` | `pnlTipoSerie` |
| `0x1B` | `cboTipoSerie` |
| `0x1C` | `cmdFechar` |
| `0x1D` | `cmdAtualizar` |
| `0x1E` | `pnlQt_CartJogador` |
| `0x1F` | `txtQt_CartJogador` |
| `0x20` | `SSPanel2` |
| `0x21` | `cboTipoRodada` |
| `0x22` | `chkHabilitarPreVenda` |
| `0x23` | `txtHr_ProxTurno` |
| `0x24` | `txtDt_ProxTurno` |

O conjunto e contiguo e tem 37 valores distintos, incluindo o registro do formulario no valor zero.

## 4. Interpretacao controlada

A sequencia e fortemente compativel com um campo ordinal/indice de objeto no descritor do formulario:
- o valor zero identifica o registro raiz do formulario;
- os 36 controles ocupam valores unicos consecutivos;
- os registros fisicos nao estao armazenados em ordem numerica, mas podem ser ordenados pelo campo para obter a sequencia completa;
- os controles de classes diferentes compartilham o mesmo espaco de valores, sem colisao.

Ainda nao foi localizada uma estrutura independente de eventos que consuma explicitamente esses valores. Por isso, este relatorio chama o campo de `candidate_control_ordinal`, e nao de ID COM, DISPID ou indice de evento. A confirmacao exige encontrar uma referencia/estrutura que associe esse campo a uma tabela de objetos ou a um registro de callback.

## 5. Consequencia para os callsites de +0x37C

Os valores `0x1B` para `cboTipoSerie` e `0x21` para `cboTipoRodada` sao candidatos a ordinais de controle neste formulario. Eles nao devem ser confundidos com o imediato `0x2E` observado antes da chamada virtual em AUD-468/AUD-469. Nao ha evidência de que `0x2E` seja derivado deste campo ou que identifique qualquer controle deste formulario.

## 6. Proxima etapa

Pesquisar no descritor completo do formulario e nas estruturas adjacentes por referencias ao intervalo `0x00..0x24`, verificando se ha uma tabela indexada por esses valores ou uma estrutura de evento que contenha o mesmo ordinal. Repetir a validacao em outro formulario para verificar se o campo reinicia em zero e se mantem unicidade local.

## 7. Integridade e seguranca

- Leitura estatica de bytes do PE e inventario CSV.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso ao banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- Nenhuma alteracao funcional em VB6, C# ou Python.
- Branch exclusiva mantida; `main` intocada.
