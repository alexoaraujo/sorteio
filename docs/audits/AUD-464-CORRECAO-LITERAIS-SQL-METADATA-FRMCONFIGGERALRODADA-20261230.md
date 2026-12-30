# AUD-464 — Correção de endereços SQL e rastreamento do metadata de frmConfigGeralRodada

**Data:** 2026-12-30  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**HEAD antes da auditoria:** `dc3b0113486eb105060890ec2eca4de909efea7b`

## 1. Objetivo e método

Continuar AUD-463 verificando diretamente o PE32 versionado, corrigir os endereços dos literais SQL e examinar o metadata apontado pelo registro de `frmConfigGeralRodada` sem inferir semântica de slots COM.

Fonte: `Sorteio/Sorteio.exe`, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`, SHA-256 de referência `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`. Base64 foi normalizado e decodificado em 909.312 bytes. PE32 x86, ImageBase `00400000`; seção `.text` RVA/RawPointer `0x1000`. As strings foram verificadas em UTF-16LE e suas referências absolutas foram procuradas no binário. Somente leitura estática.

## 2. Errata de endereços SQL — AUD-313 e AUD-463

A reextração mostra que alguns VAs da tabela original da AUD-313 não iniciam os literais correspondentes. Em particular, `004194E8` não inicia `Fl_ValorPremioFixo`; o literal UTF-16LE começa em `00419524`.

| Literal | Início UTF-16LE | Referência no handler |
|---|---:|---:|
| Prefixo `Update Rodada_Config Set Vl_Cartela =` | `00419374` | `0047BE67` |
| `Vl_Serie =` | `004193E4` | `0047BF2A` |
| `Vl_Linha =` | `00419400` | `0047C003` |
| `Vl_Bingo =` | `0041941C` | `0047C0DC` |
| `Vl_Acumulado =` | `00419438` | `0047C1B5` |
| `Vl_SuperBingo =` | `0041945C` | `0047C28E` |
| `Qt_BolaMaxima =` | `00419484` | `0047C33A` |
| `TipoSerie =` | `004194BC` | `0047C3F0` |
| `Qt_CartJogador =` | `004194FC` | `0047C566` |
| `Fl_ValorPremioFixo =` | `00419524` | `0047C64D` |
| `TipoRodada =` | `00419554` | `0047C782` |
| `Fl_HabilitarPreVenda =` | `00419574` | `0047C83E` |
| `Dt_ProxTurno = Null` | `004195A8` | `0047C95A` |
| `Dt_ProxTurno = '` | `004195D8` | `0047C9E0` |

O literal inicial inclui `Vl_Cartela`; a substring `Vl_Cartela =` começa em `004193A8`. A referência `0047C64D` aponta para `00419524`, e o CALL em `0047C651` corresponde a `__vbaStrCat` (AUD-299). Isso confirma a concatenação do fragmento, não a origem do valor dinâmico.

AUD-313 continua sustentada quanto ao UPDATE montado e à chamada ADO descrita naquela auditoria; os endereços individuais acima substituem os incorretos. AUD-463 continua sustentada quanto à lacuna de origem do valor, com `00419524` substituindo `004194E8`.

## 3. Descriptor e registro do formulário

A leitura direta confirmou o descriptor `0040CCD8` e o registro `00417E04`:

- Descriptor `0040CCD8 + 0x18 = 00417E04`.
- Registro `00417E04 + 0x00 = 0040CCD8`.
- O registro nominal em `00417DEC` aponta para o nome ANSI `frmConfigGeralRodada` em `004182CC`.
- O pool de nomes é apontado pelo campo `00417E1C = 004182E4`.

A relação descriptor↔registro↔nome permanece confirmada. A busca por ocorrências DWORD little-endian de `0040CCD8` encontrou `0040CCD4` e `00417E04`, ambas referências em dados. Não foi encontrada ocorrência DWORD absoluta desse endereço na seção `.text`. Isso não exclui acesso indireto, endereçamento relativo ou dispatch genérico do runtime; não prova ausência de eventos.

## 4. Bloco de metadata compartilhado

O sub-registro `00417E04` aponta em `+0x08` para `0041891C`. O bloco contém os DWORDs iniciais `0008000C, 00000000, 00000000`, a sequência `33AD4F39 11CF6699 AA000CB7 93D36000`, os valores `00000002, 00000073, 00000016`, a string UTF-16LE `Fl_Cancelar` em `00418944` e `VBA6.DLL` em `0041895C`. Nomes auxiliares com prefixo `__vb__` seguem a partir de `00418968`.

O endereço `0041891C` também é referenciado por campos de dados em `00417FBC` e `0041801C`. Portanto, o bloco é compartilhado por pelo menos três registros, não exclusivo de `frmConfigGeralRodada`. Os campos GUID-like e nomes são registrados sem atribuição de interface, evento ou controle.

Na listagem `Sorteio/decompile/Sorteio.bas`, as ocorrências de `Fl_Cancelar` aparecem em `frmDtIniSorteio.Proc_0_3_47ABD0` (linha 209) e `qryBINGO.Proc_11_0_49EF10` (linha 9349). Não há ocorrência no bloco de `frmConfigGeralRodada`. Não associar esse nome a um controle do formulário de configuração nem a `Fl_ValorPremioFixo`.

## 5. Busca nas versões decompiladas

Busca literal por `Fl_ValorPremioFixo` em cinco versões:

| Arquivo | Blob SHA | Linhas | Hits |
|---|---|---:|---:|
| `Sorteio/decompile/Sorteio.bas` | `633dd994a7db6d281533b3d517be53262a5ba8e3` | 24.574 | 0 |
| `Sorteio/decompile/Sorteio_inventariado_REV32_AN.bas` | `6d35f00ad2f341f3465159695195844a362f8d86` | 24.643 | 0 |
| `Sorteio/decompile/Sorteio_inventariado_REV32_AO.bas` | `a3ab2aa6d170aa7345e71d2c6a63dec2b810dd0a` | 24.701 | 0 |
| `Sorteio/decompile/Sorteio_reconstruido_REV32_AP.bas` | `852e5029c1d375b76fdedec2264be141956a926e` | 24.860 | 0 |
| `Sorteio/decompile/Sorteio_reconstruido_REV32_AQ.bas` | `9ce69a0ca503c17f12af5dd7d2d695f462d77e68` | 24.966 | 0 |

A ausência do literal nas listagens não contradiz a ocorrência UTF-16LE no binário. Também não identifica o controle ou propriedade que fornece o valor.

## 6. Decisão para os três projetos

Nenhuma alteração funcional é justificada. VB6, C# e Python recebem somente atualização documental. Não criar controle, evento, propriedade de domínio, parâmetro, default, coluna ou conversão para preencher a origem ainda desconhecida.

## 7. Arquivos atualizados e readback

| Arquivo | Commit | Blob SHA | Linhas |
|---|---|---|---:|
| AUD-313 | `cc7835418fec0f1ea7eccbb38258406979d6cd94` | `5a08685a206660d8ddb96dd5a72cd0ae81e6e185` | 123 |
| AUD-463 | `489e7a791631d3f32cd628c74625b36c7dfc9702` | `27d8bccb921309b1dcd2a03b9f0ad481dd0e082f` | 93 |
| VB6 README | `3f10ecb5f961670dfd4d973798b555101183c92e` | `f6af3d4b3f0218e33a4c19758ca66a554e6872a5` | 85 |
| C# README | `4f4b713655a1cd5b15d8c07fdb7cbadd10e61215` | `86ff163947d4f5ba7fdfee2f8ce01363b5c109f0` | 72 |
| Python README | `0e942a1a0cfdf7e8db1521b7bb7817d6685ddd2a` | `41c8e1add9b461bee3bc41dd4960bf8de21b680f` | 78 |

Os cinco arquivos foram relidos após a gravação; os blob SHAs de readback coincidem com os blob SHAs retornados.

## 8. Pendências

1. Resolver o produtor do valor dinâmico concatenado em `0047C64D`, rastreando VARIANT/BSTR e objeto receptor com disassembly/CFG verificável.
2. Determinar a função do bloco compartilhado `0041891C` por comparação independente, sem atribuir semântica aos slots.
3. Recuperar o designer original ou outra evidência independente que identifique o controle fonte.
4. Prosseguir a análise do handler sem associar o prompt da rodada em venda a procedure por semelhança nominal.

## 9. Testes e segurança

Builds e testes não executados. `Sorteio.exe` não executado; `MSVBVM60.DLL`, OCX e ActiveX não carregados; Registry não alterado; nenhuma conexão com banco/Neon; nenhum SQL/DML executado. Nenhuma alteração em `main`, merge, reset, promoção ou force-push.
