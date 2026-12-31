# AUD-826 — Reconciliação do cleanup caller-side dos helpers VarCat e LateIdCallLd — 2026-12-31

## Escopo e fonte

Releitura programática das 73 linhas de dados do CSV `DE_HELPER_VARCAT_LATEID_CALLSITE_CONTEXT.csv` (blob SHA-1 `10f39c2e28855ec987e21920d0ad21e0c36beb5b`), produzido no AUD-824. A etapa compara somente instruções efetivamente registradas no dump e não reconstrói a semântica dos argumentos.

## Resultados reproduzidos

| Helper | CALLs | ADD ESP imediatamente após | Bytes removidos |
|---|---:|---:|---|
| `__vbaLateIdCallLd` | 53 | 53/53 | 50 × 16; 3 × 32 |
| `__vbaVarCat` | 20 | 0/20 | Não observado |

A inspeção dos quatro comandos posteriores registrados no CSV confirma que:
- `__vbaLateIdCallLd`: todos os 53 registros começam por `ADD ESP` (opcode `83 C4`), conforme a contagem anterior.
- `__vbaVarCat`: nenhum dos 20 registros contém `ADD ESP` imediatamente após o CALL. Em 4 dos 20 contextos aparece `SUB ESP,08h` entre as quatro instruções seguintes; isso é alocação de espaço local/temporário posterior e não deve ser confundido com cleanup dos argumentos do CALL anterior.

## Correlação com o export

A entrada exportada de `__vbaLateIdCallLd` foi revalidada no AUD-825:
- ordinal 283, RVA `0x108B65`, VA `0x66108B65`;
- o prefixo contém `push ebp; mov ebp,esp`, acessos a `[ebp+08h]`, `[ebp+0Ch]`, `[ebp+10h]`, `[ebp+14h]`, `[ebp+18h]`, chamada interna e retorno simples `pop ebp; ret` no primeiro caminho de entrada observado.

Essa observação é compatível com a limpeza caller-side vista nos 53 callsites. Não prova, por si só, a assinatura semântica completa, nem que todos os caminhos do helper tenham o mesmo epílogo.

Para `__vbaVarCat`:
- ordinal 452, RVA `0x0E5E41`, VA `0x660E5E41`;
- o prefixo apresenta prólogo, alocação local e processamento de dados VARIANT, mas o epílogo ainda não foi desmontado.
- A ausência de `ADD ESP` imediatamente após os 20 CALLs **não prova** `RET N`: podem existir convenções ou sequências de cleanup não capturadas pela janela local. Não classificar como callee-cleanup até verificar o epílogo e todos os caminhos.

## Conclusões

1. Caller-cleanup de `__vbaLateIdCallLd` está confirmado nos 53 callsites: 50 × 16 bytes e 3 × 32 bytes.
2. Para `__vbaVarCat`, só está confirmado que não há `ADD ESP` imediatamente após os 20 CALLs examinados.
3. O padrão `SUB ESP,08h` encontrado em quatro contextos posteriores a `__vbaVarCat` não é evidência de cleanup dos argumentos.
4. Nenhuma direção de parâmetro (in/out/inout), destino de escrita ou tipo de slot VARIANT foi inferida.
5. Não atualizar a classificação dos 253 slots até que o ABI completo de `__vbaVarCat` e `__vbaLateIdCallLd` seja comprovado.

## Limitação operacional

A desmontagem integral continua pendente. O Desktop Commander reportou cota mensal esgotada; não foi possível usar a ferramenta para uma segunda leitura independente. Nenhum binário foi executado ou carregado.

## Próxima etapa

Obter disassembly estático integral dos exports, confirmar todos os epílogos e caminhos de retorno, e correlacionar offsets de argumentos com os callsites individuais do AUD-824. Preservar os estados atuais como observações, sem extrapolar para semântica.
