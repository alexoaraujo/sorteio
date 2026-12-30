# AUD-477 — STRINGS DO FRX E OPCOES DE cboTipoRodada

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 7904e21ef6bf93e172068c98310518775ac238b4

## 1. Objetivo

Inspecionar estaticamente o arquivo binario complementar `frmConfigGeralRodada.frx` para recuperar strings legiveis que nao aparecem no texto do designer `.frm`, em especial dados potencialmente associados a `cboTipoRodada`.

## 2. Artefato e integridade

Arquivo:

`D:\\PROJETO-AUDITORIA\\novo-projeto\\decompiler-original\\Loto\\Sorteio\\frmConfigGeralRodada.frx`

- Tamanho: 9.863 bytes.
- SHA-256: `9DFFAB6026D7B33E9A2A5BF48A631B5BE5B0D10B58B2E3AAC6F5C42C38717815`.
- Leitura: bytes em modo somente leitura, extraindo sequencias ASCII imprimiveis com comprimento minimo de quatro caracteres.
- Nenhum componente ActiveX foi carregado ou instanciado.

## 3. Strings relevantes recuperadas

Offsets hexadecimais relativos ao inicio do arquivo FRX:

| Offset | String |
|---|---|
| `0x010D` | `qryCadConfigGeralRodada` |
| `0x03A7` | `Vl_Cartela` |
| `0x03B5` | `envTesteBingo` |
| `0x0711` | `Vl_Serie` |
| `0x0A7B` | `Vl_Linha` |
| `0x0DE5` | `Vl_Bingo` |
| `0x114F` | `Vl_Acumulado` |
| `0x14B9` | `Vl_SuperBingo` |
| `0x1807` | `Qt_BolaMaxima` |
| `0x19A0` | `Cd_PreVenda` |
| `0x1A00` | `Descricao` |
| `0x1AC2` | `&Fechar` |
| `0x1B28` | `&Atualizar` |
| `0x1E6F` | `Qt_CartJogador` |
| `0x1F80` | `Especial (Prêmio Fixo)` |
| `0x1F99` | `Padrão` |
| `0x1FA2` | `Prêmio Garantido` |
| `0x1FB5` | `Especial (Pr.Garantido)` |
| `0x2030` | `TipoRodada` |
| `0x203B` | `TipoRodada` |
| `0x216C` | `Habilita a Pré-Venda ?` |

Outras strings visiveis na regiao incluem `Teste`, `EMPTY`, `Column 0`, `Column 1`, `Cd_PreVenda` e `Descricao`.

## 4. Correlacao com o designer textual

O bloco designer de AUD-476 declara:

- `cboTipoRodada` como `SSDataWidgets_B_OLEDB.SSOleDBCombo`;
- referencia `OleObjectBlob = "frmConfigGeralRodada.frx":1A62`;
- `chkHabilitarPreVenda` como `Threed.SSCheck`.

A regiao do FRX que contem as strings `Especial (Prêmio Fixo)`, `Padrão`, `Prêmio Garantido`, `Especial (Pr.Garantido)` e `TipoRodada` esta no mesmo artefato e aparece depois da referencia do blob de `cboTipoRodada`. O conjunto e compativel com dados/lista de opcoes de um combo de tipo de rodada.

Limite importante: a extracao ASCII nao decodifica a estrutura binaria interna do FRX nem estabelece os limites exatos de cada registro/objeto. Por isso, a associacao das strings ao blob de `cboTipoRodada` e uma correlacao estrutural plausivel, nao uma decodificacao formal de propriedades ou itens do controle.

## 5. Relacao potencial com Fl_ValorPremioFixo

A string `Especial (Prêmio Fixo)` e uma nova evidencia de dominio no designer serializado e fornece uma pista para a investigacao da origem do campo SQL `Fl_ValorPremioFixo`.

Entretanto, ainda nao foi demonstrado que:

- selecionar `Especial (Prêmio Fixo)` determine `Fl_ValorPremioFixo`;
- `TipoRodada` e `Fl_ValorPremioFixo` tenham uma relacao booleana ou de equivalencia;
- a string seja o valor armazenado no campo SQL;
- o accessor COM tardio observado em `cmdAtualizar` leia especificamente `cboTipoRodada` ou essa opcao.

AUD-464 comprova que o SQL de `cmdAtualizar` inclui atribuicoes separadas para `TipoRodada` e `Fl_ValorPremioFixo`. AUD-471 a AUD-473 ainda nao identificaram o membro COM dos helpers tardios. A relacao semantica permanece hipotese a testar, nao conclusao.

## 6. Conclusoes

1. O FRX contem strings legiveis associadas a nomes de campos, consultas e rotulos/opcoes.
2. A opcao `Especial (Prêmio Fixo)` aparece em `0x1F80`, junto de outras opcoes de rodada.
3. O designer textual declara `cboTipoRodada` com referencia a blob FRX em `0x1A62`.
4. A proximidade estrutural sugere que a lista de opcoes pertence aos dados serializados do combo, mas requer parser de FRX ou especificacao do formato para confirmacao formal.
5. A opcao oferece uma pista relevante para `Fl_ValorPremioFixo`, sem provar a regra que liga a selecao ao campo SQL.
6. Nao se deve substituir o campo booleano/SQL por `TipoRodada`, nem derivar um valor, ate obter evidencia do handler ou contrato COM.

## 7. Impacto nos projetos reconstruidos

Nenhuma alteracao funcional em VB6, C# ou Python. Registrar a opcao textual como evidencia de dominio e manter a origem do campo SQL pendente. Nao criar controles, setters ou regras derivadas.

## 8. Seguranca e validacao

- Analise estatica de bytes e strings do FRX.
- Nenhum executavel iniciado.
- Nenhuma DLL, OCX ou ActiveX carregada/instanciada.
- Nenhuma alteracao de Registry ou acesso a banco de producao.
- Nenhum build ou teste executado.
- `main` intocada; sem merge, promocao, reset ou force-push.

## 9. Proxima etapa

Correlacionar a opcao textual `Especial (Prêmio Fixo)` com o fluxo nativo que monta `TipoRodada` e `Fl_ValorPremioFixo`, incluindo os blocos de comparacao/condicional imediatamente anteriores a cada concatenacao SQL. Resolver a relacao somente se a condicao e o valor de origem forem rastreados sem ambiguidade.
