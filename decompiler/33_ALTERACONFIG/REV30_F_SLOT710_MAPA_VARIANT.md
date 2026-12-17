# REV30-F — análise do slot +0x710 e do mapa Variant global

Data: 2026-12-17  
Branch: `decompiler`  
Fonte: `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmConfigura.frm`  
Blob: `e65476180c7f320999b7c5a81c7363555dad4e5c`  
Análise correlata: `ANALISE_FORENSE.md`, blob `65e5557350f47b47d3ff6a0e2a27872ca8ab3179`.

## 1. Conclusão

O slot customizado `frmConfigura +0x710` aponta para o corpo `Proc_0_6_40B130` (VA `0x0040B130`). Seu comportamento estático é resolvido: ele cria um SAFEARRAY/Variant com vinte elementos, organizados como dez pares nome/referência a campo da instância, converte o array por `rtcArray` e publica o Variant global em `0x0040E038`.

O procedimento não é a rotina de leitura/gravação do Registro e não é a recuperação dos controles. É um produtor de mapa/descritor de configuração.

O nome original do método continua desconhecido. `Proc_0_6_40B130` é rótulo mecânico por endereço.

## 2. Estrutura da rotina

| VA | Operação | Interpretação |
|---:|---|---|
| 0040B130 | prólogo, SEH e reserva de 0x15C bytes | frame VB6 com variáveis Variant locais |
| 0040B15E–0040B1DE | inicialização de locais e `__vbaRedim` | prepara array Variant dinâmico |
| 0040B1E7–0040B537 | `__vbaVarCopy` / `__vbaVarZero` | preenche descritores e referências aos campos |
| 0040B56D–0040B575 | `rtcArray` | materializa array Variant |
| 0040B57E–0040B580 | `__vbaErase` | libera o array temporário de construção |
| 0040B586–0040B58E | `__vbaVarMove` para 0040E038 | publica resultado no global |
| 0040B594–0040B5C4 | epílogo e retorno | finaliza o método |

O corpo usa referências BYREF; não copia o conteúdo textual dos campos para strings independentes. O descritor aponta para os campos do objeto recebido em `arg_8`.

## 3. Dez pares nome/referência

| Par | Nome literal | Campo da instância | Tipo Variant do campo |
|---:|---|---:|---|
| 1 | Nm_Server | +0x34 | VT_BYREF | VT_BSTR |
| 2 | Nm_Database | +0x38 | VT_BYREF | VT_BSTR |
| 3 | User | +0x3C | VT_BYREF | VT_BSTR |
| 4 | Password | +0x40 | VT_BYREF | VT_BSTR |
| 5 | StrConexao | +0x44 | VT_BYREF | VT_BSTR |
| 6 | AbreDialogoImpressao | +0x48 | VT_BYREF | VT_BSTR |
| 7 | ImprimeNotaAbaixoColorida | +0x4C | VT_BYREF | VT_BSTR |
| 8 | PathFotos | +0x50 | VT_BYREF | VT_BSTR |
| 9 | LayOutPlano | +0x54 | VT_BYREF | VT_BSTR |
| 10 | Cd_Cliente | +0x58 | VT_BYREF | VT_I2 |

Os nomes dos campos adicionais (+0x48..+0x58) são demonstrados pelo mapa, mas não significam que o formulário exponha controles para eles. O mapa é uma estrutura de configuração, não uma lista de controles visuais.

## 4. O que a rotina não faz

A leitura do corpo integral não mostra:
- chamadas a `rtcGetSetting` ou `rtcSaveSetting`;
- chamadas aos getters de controles +0x308..+0x348;
- leitura ou escrita de `Text`;
- conexão ADO/ODBC/SQL;
- decodificação CRIPTO.

Portanto, o produtor do mapa não substitui `RecuperaRegistro` nem `cmdOk_Click`. O canal de persistência comprovado continua sendo `GetSetting/SaveSetting` sob os AppNames `LOTO` e `LOTOMANIA`, mais os metadados `META.INI`.

## 5. Consumidor do global 0040E038

A análise estática correlata registra zero consumidores diretos confirmados do global `0x0040E038` na varredura linear disponível. A escrita em `0x0040B58E` é confirmada; leitura/consumo não está demonstrada.

Possibilidades ainda abertas:
1. consumidor via código externo ou outro módulo não incluído na listagem;
2. consumidor por indireção/descritor de dados não alcançado pela varredura linear;
3. estrutura mantida por compatibilidade/interface sem consumidor no fluxo observado.

Nenhuma das possibilidades deve ser promovida a fato sem novo call-site, referência de dados ou execução instrumentada.

## 6. Correção da interpretação do slot

A tabela de métodos em `ANALISE_FORENSE.md` resolve:
- `+0x6F8` → CRIPTO, VA 0040A5B0;
- `+0x6FC` → cmdOk_Click, VA 004071F0;
- `+0x700` → Form_Load, VA 00408430;
- `+0x704` → RecuperaRegistro, VA 00408BA0;
- `+0x708` → optLoto_Click, VA 0040AB30;
- `+0x70C` → optLotoMania_Click, VA 0040AE30;
- `+0x710` → Proc_0_6_40B130, VA 0040B130.

O último slot é método customizado da instância, mas não foi localizado call-site direto para ele dentro do trecho linear de frmConfigura. A existência no mapa de métodos prova o destino do slot; não prova quando/quem o invoca.

## 7. Próximos passos de prova

1. Procurar referências xref ao global `0x0040E038` em todos os módulos do AlteraConfig, no PE completo e nos demais binários que possam compartilhar a interface.
2. Verificar a tabela de membros/TypeInfo e os métodos expostos para determinar se o +0x710 é invocado por automação externa.
3. Comparar a identidade do método e a estrutura do array com consumidores do projeto Sorteio sem assumir que eles leiam o mesmo global.
4. Instrumentar em VM isolada, observando entrada/saída do slot +0x710 e acessos ao global, sem conectar a banco real.

## 8. Estado

- Slot frmConfigura +0x710 → VA 0040B130: **CONFIRMADO ESTATICAMENTE**.
- Produção de Variant array com 20 elementos: **CONFIRMADO**.
- Dez pares nome/campo: **CONFIRMADOS**.
- Campos +0x48..+0x58: **MAPEADOS COMO DESCRITORES, NÃO COMO CONTROLES**.
- Escrita global 0040E038: **CONFIRMADA**.
- Consumidor de 0040E038: **NÃO LOCALIZADO / PENDENTE**.
- Execução e equivalência: **NÃO TESTADAS**.
