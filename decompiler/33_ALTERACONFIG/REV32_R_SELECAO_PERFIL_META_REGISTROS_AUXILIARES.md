# REV32-R — seleção de perfil, condição META e registros auxiliares

**Branch:** `decompiler`  
**Base revisada:** `5665b9cb0d66530673fc9391b62e8f5f6eefe2f8` (REV32-Q)  
**Escopo:** `frmConfigura.frm`, `frmVBGuard.frm`, `MARCO05_REV8_VTABLES.json` e mapa CRIPTO já versionado.  
**Regra de preservação:** nenhum fonte original, executável ou `modPersistencia.bas` foi alterado.

## 1. Resolução do getter +0x300 — perfil LOTO/LOTOMANIA

### Evidência estática

- `cmdOk_Click` chama `[eax+0x300]` em VA `0040726B`.
- `RecuperaRegistro` chama o mesmo getter em VA `00408C04`.
- O retorno é convertido em objeto por `__vbaObjSet`; em seguida, ambos os caminhos consultam a propriedade no slot `+0xE0`.
- O valor da propriedade é tratado como I2/Boolean e usado em `rtcImmediateIf`:
  - condição verdadeira → literal `LOTOMANIA`;
  - condição falsa → literal `LOTO`.
- O formulário declara `optLotoMania` antes de `optLoto`; `optLoto` tem `Value = 255` (True) no arquivo de formulário. A sequência de accessors do formulário põe o primeiro OptionButton no getter `+0x300`, o segundo no getter `+0x304`; o getter `+0x308` é o controle de texto HTM já correlacionado no REV32-Q.

### Conclusão

**+0x300 = getter de `optLotoMania` — confiança alta, sustentada pela ordem dos membros/controles e pela cadeia de uso.** O slot `+0xE0` lê `Value`. Assim:
- `optLotoMania.Value = True` seleciona `LOTOMANIA`;
- `optLotoMania.Value = False` seleciona `LOTO`.

O padrão inicial `optLoto.Value = True` é coerente com `optLotoMania.Value = False`, portanto o perfil inicial é LOTO. Os eventos `optLoto_Click` e `optLotoMania_Click` chamam `RecuperaRegistro` pelo slot +0x704 já resolvido no REV32-Q, atualizando os dados conforme a seleção.

**Limite:** a correspondência do accessor foi reconstruída pela ordem dos controles e pelas referências de accessor já mapeadas; a tabela de membros completa do form ainda não foi extraída em uma listagem independente de todos os accessors.

## 2. Condição META — origem e fluxo completos

Em `cmdOk_Click`, depois da persistência das cinco chaves de Conexao:

1. Getter `+0x344` recupera o controle `txtNm_Server`.
2. O código lê `Text` pelo slot `+0xA0`.
3. Aplica `rtcUpperCaseVar` ao valor obtido.
4. Compara o Variant resultante por `__vbaVarTstEq` com uma constante BSTR compilada no executável.
5. O resultado Boolean dirige dois blocos mutuamente exclusivos de gravação META.

A constante comparada é um identificador de infraestrutura presente no binário; seu conteúdo foi deliberadamente omitido deste relatório. Não é necessário reproduzi-lo para documentar o contrato.

### Ramos de persistência META

| Ramo | Condição | `Cd_Cliente` | Outras chaves META |
|---|---|---:|---|
| A | Texto de `txtNm_Server`, após conversão para maiúsculas, igual à constante interna | I2 1 convertido para String | `Cliente`, `CopyRight`, `Sistema` |
| B | Comparação não verdadeira | I2 0 convertido para String | As mesmas três chaves, com valores alternativos |

Nos dois ramos, o contrato de persistência é:
- AppName: `META.INI`;
- Section: `LOTO`;
- Key: `Cd_Cliente`, `Cliente`, `CopyRight`, `Sistema`.

O valor numérico de `Cd_Cliente` passa por `__vbaStrI2` antes de `rtcSaveSetting`. A leitura em `RecuperaRegistro` usa `rtcGetSetting` com o mesmo AppName/seção/chave e converte o resultado textual de volta para I2, guardando-o em `arg_8+0x58`.

### Distinções importantes

- A condição META é baseada em `txtNm_Server.Text`, não no OptionButton do perfil.
- A seleção LOTO/LOTOMANIA e o ramo META são decisões independentes.
- O nome `META.INI` é o AppName passado às APIs de configuração do VB; isso, por si só, não prova que o arquivo físico `meta.ini` seja o destino efetivo.
- No trecho examinado não aparece uma etapa de Trim antes da conversão para maiúsculas e comparação. Não se deve acrescentar Trim à reconstrução sem evidência.

## 3. Proc_0_6_40B130 — contrato do array auxiliar

O procedimento `Proc_0_6_40B130` (VA `0040B130`, slot de formulário `+0x710`) aloca um SAFEARRAY de Variant, preenche 20 elementos como dez pares nome/referência, converte o array em Variant via `rtcArray` e publica o Variant global em `0040E038` por `__vbaVarMove` no trecho `0040B586–0040B58E`.

### Mapa dos dez pares

| Índice lógico do par | Nome publicado | Campo referenciado | Tipo do campo |
|---:|---|---:|---|
| 0 | `Nm_Server` | `arg_8+0x34` | BSTR |
| 1 | `Nm_Database` | `arg_8+0x38` | BSTR |
| 2 | `User` | `arg_8+0x3C` | BSTR |
| 3 | `Password` | `arg_8+0x40` | BSTR |
| 4 | `StrConexao` | `arg_8+0x44` | BSTR |
| 5 | `AbreDialogoImpressao` | `arg_8+0x48` | BSTR |
| 6 | `ImprimeNotaAbaixoColorida` | `arg_8+0x4C` | BSTR |
| 7 | `PathFotos` | `arg_8+0x50` | BSTR |
| 8 | `LayOutPlano` | `arg_8+0x54` | BSTR |
| 9 | `Cd_Cliente` | `arg_8+0x58` | I2 |

Os descritores de Variant usados nos elementos de referência são `0x4008` para BSTR por referência e `0x4002` para I2 por referência. Os nomes são elementos BSTR. Isso demonstra que o array não é apenas uma lista de nomes: cada nome é pareado com uma referência tipada a um campo vivo do objeto.

### Estado do consumidor de 0040E038

O artefato `MARCO05_REV8_VTABLES.json` registra:
- global em RVA `0xE038` (VA `0040E038`);
- produtor em RVA `45360` (VA `0040B130`);
- slot produtor `+0x710`;
- atribuição em RVA `46478` (VA `0040B58E));
- um único operando absoluto de atribuição, em RVA `46474`;
- **zero consumidores confirmados** no inventário estático.

A listagem atual também não mostra uma leitura explícita do global. Portanto, o resultado rigoroso é: **produtor e formato do array confirmados; consumidor interno/indireto não localizado**. Não há base para atribuir finalidade de serialização, exportação ou dispatch. Uma leitura externa por código não incluído no PE permanece hipótese, não conclusão.

## 4. Continuidade dos demais procedimentos e limites

- `Form_Load`, `cmdOk_Click`, `RecuperaRegistro`, `optLoto_Click` e `optLotoMania_Click` permanecem correlacionados com seus VAs e contratos já registrados.
- `+0x704` continua resolvido por classe: `frmConfigura` → `RecuperaRegistro`; `frmVBGuard` → `Proc_2_6_40CE80`.
- O helper `00401B40` segue pendente de validação direta no PE. Não há evidência suficiente para chamá-lo de helper de dispatch.
- Os testes de `cripto_compat.py` permanecem como testes versionados, mas não foram executados nesta revisão. Não se declara equivalência diferencial com MSVBVM60.
- `modPersistencia.bas` permanece intocado: ainda falta prova de equivalência completa de ordem, argumentos, tipos, coerções, ramos e efeitos.

## 5. Matriz de evidência

| Achado | Estado | Evidência principal |
|---|---|---|
| Getter +0x300 retorna o OptionButton usado na seleção | Inferido com alta confiança | `frmConfigura.frm`: chamadas em `0040726B` e `00408C04`; ordem de controles; accessor +0x308 correlacionado |
| Slot +0xE0 lê `Value` do OptionButton | Confirmado pelo fluxo de chamada | `00407298`, `00408C31` |
| True seleciona LOTOMANIA; False seleciona LOTO | Confirmado | `rtcImmediateIf` em `004072DF` e `00408CE9` |
| Perfil inicial LOTO | Inferido diretamente do estado inicial do formulário | `optLoto.Value = 255` e mapeamento do primeiro accessor |
| Condição META nasce de `txtNm_Server.Text`, normalizado em maiúsculas | Confirmado | `00407B69`–`00407C4F` |
| Comparação META tem dois ramos, gravando Cd_Cliente como 1/0 | Confirmado | `00407C4F`–`00407D2B` |
| Proc_0_6_40B130 publica dez pares nome/referência | Confirmado | `0040B1E7`–`0040B567` |
| Global `0040E038` tem consumidor estático confirmado | Não localizado | JSON de vtables: `confirmed_consumers = 0`; xref absoluto só para atribuição |
| Finalidade externa do array | Pendente | Nenhum consumidor externo ou contrato de interface demonstrado |
| Equivalência de `modPersistencia.bas` | Pendente | Sem alteração ou alegação de equivalência |

## 6. Próximo marco — REV32-S

1. Extrair a tabela integral de accessors/membros de `frmConfigura` para fechar formalmente +0x300 e +0x304 sem depender da ordem dos controles.
2. Revalidar `0040E038` no PE bruto: operandos absolutos, referências relativas ao bloco global e eventuais leitores por ponteiro/base de projeto.
3. Desmontar `00401B40` a partir do VA/RVA calculado, validar bytes, limites de seção e todos os xrefs; não atribuir semântica antes dessa prova.
4. Continuar a reconstrução de procedimentos auxiliares e da cadeia de inicialização sem modificar `modPersistencia.bas`.
