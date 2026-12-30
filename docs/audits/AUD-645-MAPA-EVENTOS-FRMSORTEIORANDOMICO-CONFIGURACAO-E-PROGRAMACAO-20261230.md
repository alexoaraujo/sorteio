# AUD-645 — Mapa de eventos dos formulários de configuração e programação
Data: 2026-12-30

## Identidade
Branch: `docs/aud-242-form-descriptor-20261228`
HEAD antes da escrita: `397806eb552abb914a078be8dc7c77fde66d651d`
Fonte: `Sorteio/decompile/Sorteio.bas`, blob `633dd994a7db6d281533b3d517be53262a5ba8e3`.

## frmConfigGeralRodada
Bloco de 1.447 linhas, com 11 procedimentos decompilados.

| Procedimento | VA | Linhas do bloco |
|---|---:|---:|
| `Form_Activate` | `0047D770` | 512 |
| `txtVl_Linha_UnknownEvent_11` | `00481000` | 61 |
| `txtVl_Serie_UnknownEvent_11` | `00481340` | 61 |
| `cboTipoRodada_UnknownEvent_10` | `0047B960` | 57 |
| `cmdAtualizar_UnknownEvent_9` | `0047BCB0` | 267 |
| `cmdFechar_UnknownEvent_9` | `0047D3E0` | 63 |
| `txtVl_Cartela_UnknownEvent_11` | `00480CE0` | 60 |
| `txtVl_Bingo_UnknownEvent_11` | `004809A0` | 61 |
| `txtVl_Acumulado_UnknownEvent_11` | `00480660` | 61 |
| `txtVl_SuperBingo_UnknownEvent_11` | `00481680` | 61 |
| `Proc_2_10_47FC00` | `0047FC00` | 156 |
| `Proc_2_11_4819C0` | `004819C0` | 14 |

Os wrappers `UnknownEvent_11` e `UnknownEvent_10` contêm tratamento/logging que referencia nomes terminados em `_KeyPress`; isso não substitui a identificação do DISPID/evento original. `cmdAtualizar` tem bloco próprio e já foi analisado em AUD-313/AUD-462/AUD-463/AUD-464. O shell não deve executar o UPDATE até confirmar contexto de persistência, schema-alvo, autorização e validações completas.

## frmProgramacao
Bloco de 3.309 linhas, com 19 procedimentos decompilados.

| Procedimento | VA | Linhas do bloco |
|---|---:|---:|
| `txtVl_Serie_UnknownEvent_11` | `0049B7D0` | 61 |
| `txtVl_Linha_UnknownEvent_11` | `0049B490` | 61 |
| `cmdApagar_UnknownEvent_9` | `00490F00` | 87 |
| `cmdProcessar_UnknownEvent_9` | `00494DD0` | 332 |
| `cmdChecaInconsistencia_UnknownEvent_9` | `00493D60` | 183 |
| `txtQt_BolaMaxima_UnknownEvent_1` | `0049A830` | 103 |
| `Form_Load` | `004975C0` | 477 |
| `Form_Unload` | `00499870` | 75 |
| `txtVl_Bingo_UnknownEvent_11` | `0049AE30` | 61 |
| `grd_UnknownEvent_C` | `00499ED0` | 84 |
| `grd_UnknownEvent_14` | `0049A3F0` | 65 |
| `txtVl_Cartela_UnknownEvent_11` | `0049B170` | 60 |
| `cmdVisualizar_UnknownEvent_9` | `00496850` | 148 |
| `cboTipoRodada_UnknownEvent_10` | `00490BB0` | 57 |
| `cmdAtualizar_UnknownEvent_9` | `004913F0` | 596 |
| `cmdFechar_UnknownEvent_9` | `00494A40` | 63 |
| `Proc_10_16_49BB10` | `0049BB10` | 554 |
| `Proc_10_17_49E0A0` | `0049E0A0` | 160 |
| `Proc_10_18_49EC60` | `0049EC60` | 62 |

## Interpretação e limites
- Os endereços são VAs de cabeçalhos no dump decompilado; os tamanhos contam linhas até `End Sub`/`End Function` no texto, não linhas de código-fonte original.
- Os nomes `UnknownEvent_*` são preservados para não converter inferência em fato.
- O tamanho dos blocos auxiliares não representa complexidade de negócio nem confiabilidade do pseudocódigo.
- A existência de `cmdProcessar`, `cmdApagar` e `cmdAtualizar` não autoriza a execução de SQL ou a implementação de CRUD.
- Os nomes dos controles e os handlers de teclado devem ser reconciliados com descriptors VDD e evidência COM/typelib antes de gerar designers ou declarações `WithEvents`.

## Próximas ações
1. Descompor `cmdAtualizar` de `frmConfigGeralRodada` em atribuições/validações e callgraph, preservando a distinção entre SQL inline e procedures ADO.
2. Descompor `cmdAtualizar` de `frmProgramacao` em ramos e dependências, sem executar as instruções SQL.
3. Correlacionar os eventos `grd_*` com o tipo de controle/typelib sem carregar ActiveX.
4. Correlacionar propriedades e eventos de cada controle com os registros do VDD e os offsets de metadata.
5. Comparar arquivos locais do usuário com os blobs versionados quando o acesso à estação for possível.

## Segurança
Leitura estática apenas. Nenhum binário legado, DLL, OCX, ActiveX ou Registry utilizado. Nenhum SQL executado e nenhuma conexão aberta. Nenhum código de produção foi alterado.