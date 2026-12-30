# AUD-463 — Lacuna de origem do campo Fl_ValorPremioFixo no formulário

**Data:** 2026-12-30  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**HEAD antes da criação:** `54f1384f40d2b871d09e63e3b92aa02a04ded6ae`

## 1. Objetivo

Resolver a diferença entre o campo `Fl_ValorPremioFixo`, cuja atribuição SQL estática foi identificada no handler `cmdAtualizar`, e a ausência de um nome de propriedade/control equivalente na listagem decompilada do formulário.

## 2. Evidências

### 2.1 Atribuição SQL no binário

AUD-313 e AUD-299 registram:

- Fragmento: `Fl_ValorPremioFixo = `.
- Endereço do fragmento no binário: `004194E8`.
- Consumidor associado no handler: `0047C64D`.
- O fragmento integra a montagem do UPDATE de `Rodada_Config` no procedimento `frmConfigGeralRodada.cmdAtualizar_UnknownEvent_9`.

A atribuição SQL estática é, portanto, mantida como evidência. Ela não revela, por si só, qual controle ou propriedade fornece o valor.

### 2.2 Listagem decompilada

- Arquivo: `Sorteio/decompile/Sorteio.bas`.
- Blob SHA: `633dd994a7db6d281533b3d517be53262a5ba8e3`.
- Total: 24.574 linhas.
- Busca literal em todo o arquivo por `Fl_ValorPremioFixo`: zero ocorrências.
- O bloco `frmConfigGeralRodada.Form_Activate` (linhas 446–957) contém literais para outros campos de configuração, incluindo `Fl_HabilitarPreVenda` e `Dt_ProxTurno`, mas não o nome `Fl_ValorPremioFixo`.

A ausência do literal na listagem não invalida o fragmento recuperado diretamente do binário: o decompilador não expõe necessariamente todos os dados de string ou referências de controle.

### 2.3 Designer e árvore do repositório

A árvore GitHub da branch foi lida recursivamente:

- Total de entradas: 364.
- Único arquivo com extensão `.frm`: `reconstruction/sorteio_vb6/frmMain.frm`.
- Nenhum `frmConfigGeralRodada.frm`.
- Nenhum arquivo `.frx`.

O descriptor binário candidato para o módulo é `0040CCD8`, conforme AUD-253, mas a associação de sub-blocos, controles e eventos ainda não foi decodificada. AUD-253 explicitamente mantém a relação entre `Form_Activate` e o descriptor como candidata, não como dispatch comprovado.

## 3. Hipóteses não promovidas a fatos

A origem do valor pode estar em controle sem nome recuperado, propriedade acessada por slot, valor auxiliar ou dado de formulário não exposto na listagem. Nenhuma dessas alternativas foi demonstrada. Não inferir checkbox, radio button, default, domínio de valores, regra booleana ou controle específico.

## 4. Impacto nos três projetos

- VB6: manter projeto mínimo; não criar controle/evento para `Fl_ValorPremioFixo`.
- C#: não criar propriedade de domínio ou parâmetro administrativo sem contrato de origem.
- Python: não criar campo/argumento ou conversão baseada em hipótese de UI.
- O DDL de AUD-460 confirma `Fl_ValorPremioFixo dbo.TP_FLAG NOT NULL`, com tipo-base `smallint NOT NULL` e default DDL `0`; isso não identifica a fonte do valor na tela nem autoriza assumir que o aplicativo use sempre o default.

## 5. Arquivos atualizados e readback

Os três READMEs receberam apenas o registro da lacuna e da proibição de reconstrução especulativa.

| Arquivo | Commit | Blob SHA | Linhas |
|---|---|---|---:|
| `reconstruction/sorteio_vb6/README.md` | `10cc0b47a3c52b8d8e2eabc144e7ead6b28aa295` | `5de34fa113b5d4a7da27bb249c45269d095fb4f4` | 79 |
| `reconstruction/sorteio_csharp/README.md` | `7fa61ef3e7ad39503f61dadb402ee42f4d60ec65` | `a60342ef654f3f412d6405b15ae726a63c384c09` | 66 |
| `reconstruction/sorteio_python/README.md` | `54f1384f40d2b871d09e63e3b92aa02a04ded6ae` | `964141eb98b9b66f9913a1b48a3af819e70e7d05` | 72 |

Readback remoto executado após cada gravação; os três blob SHAs conferem com os valores retornados pela gravação.

## 6. Próxima atividade

1. Seguir as referências do descriptor `0040CCD8` e do sub-bloco `00417E04` individualmente.
2. Procurar relação independente entre `004194E8`, o valor consumido em `0047C64D` e um membro/controle do formulário.
3. Recuperar, se disponível, o designer original ou um inventário de controles confiável.
4. Não decodificar slots COM por suposição e não implementar o campo até existir associação de origem verificável.

## 7. Testes e segurança

- Builds e testes: não executados.
- `Sorteio.exe`: não executado.
- `MSVBVM60.DLL`, OCX e ActiveX: não carregados.
- Registry: não alterado.
- Banco/Neon: nenhuma conexão; nenhum SQL/DML executado.
- Nenhuma alteração em `main`; nenhum merge, reset, promoção ou force-push.

## 8. Conclusão

AUD-463 confirma uma lacuna específica: o UPDATE contém a atribuição de `Fl_ValorPremioFixo`, mas a listagem decompilada e os artefatos versionados não identificam o controle ou a propriedade que fornece seu valor. O campo permanece documentado no contrato SQL, porém sem reconstrução de UI ou implementação nos adaptadores.


## Errata de endereço — Fl_ValorPremioFixo (AUD-464)

Correção do endereço citado na seção 2.1: a string UTF-16LE `Fl_ValorPremioFixo = ` começa em `00419524`, não em `004194E8`. A referência do handler em `0047C64D` aponta para `00419524`; o CALL em `0047C651` corresponde ao helper `__vbaStrCat`. O endereço `004194E8` não contém o início do literal. A origem do valor dinâmico continua não mapeada; nenhuma propriedade ou controle foi inferido.
