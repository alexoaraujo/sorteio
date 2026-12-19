# MARCO05 P0-v7 — triagem cruzada dos contratos existentes

Data: 2026-12-19  
Escopo: leitura cruzada de evidências versionadas já existentes; nenhuma chamada ou consumidor foi promovido por inferência.

## 1. Resultado relevante: os contratos históricos já limitam as hipóteses

### Descriptor xrefs

`DE_DESCRIPTOR_XREF_FULL.csv` contém 11 linhas de metadados para comandos/Recordsets. Todas terminam em `metadata_verified_no_execution_site`. O arquivo documenta relações entre object_offset, ControlInfo, descriptor, forward/back pointers e owner pointer, mas explicitamente não oferece um callsite de execução. Logo, não pode ser usado para fechar os 23 comandos DSX ainda pendentes nem para provar receptor efetivo do callback.

### Receptor +30

`DE_SLOT30_RECEIVER_TRACE.csv` dá uma cadeia local de chamadas até `6606D4F3`, onde a chamada é indireta em `[arg2.vtable+30h]`, selector `2Dh`, ainda com `vtable_pending`. A ligação do registro `0040D8FC` ao produtor IStream está marcada como pending. Isso reforça que o receptor concreto ainda não foi identificado.

### Stream

`DE_MSDERUN_LOAD_STREAM_CALLS.csv` descreve uma cadeia coerente dentro de MSDERUN:
- `57204EA7` abre `RuntimeSaveStream` via IStorage::OpenStream (+10h);
- `57204ED3` chama IPersistStreamInit::Load (+14h);
- `57204C63` chama IStream::Read (+0Ch) para ler o cabeçalho.

Essa cadeia é evidência de um loader/stream em MSDERUN, mas não prova que o ponteiro `004283EC` ou o objeto recebido pelo callback em Sorteio seja a mesma instância. A ponte entre as duas imagens permanece ausente.

### MethodLinks

`DE_METHODLINK_SLOT_RESCAN.csv` mantém os três usos de `+6F8/+6FC` como `raw_candidate_not_DE_confirmed`. Não há base para declarar a estrutura-base ou sua semântica.

## 2. Implicações para v7

| Trilha | Estado após leitura cruzada |
|---|---|
| Origem normalizada 004131D8 / 00413308 até consumidores | Pendente: contratos de xref não substituem cadeia def-use |
| Receptor efetivo / slot +14h | Pendente |
| Receptor +30h / selector 2Dh | Pendente de vtable |
| Registro 0040D8FC até stream produtor | Pendente |
| Loader MSDERUN RuntimeSaveStream | Evidência local de loader, sem identidade cruzada |
| MethodLinks +6F8/+6FC | Candidatos brutos, não confirmados |
| DSX | 23 pendentes; zero novas chamadas confirmadas |

## 3. Critérios preservados

Não contar proximidade de endereços como fluxo de dados; não equiparar loader local em MSDERUN à origem do objeto do Sorteio; não converter metadados de descriptor em execução; não converter candidato bruto de slot em MethodLinks validado.

Este relatório é uma auditoria cruzada documental dos CSVs já versionados. Não constitui novo readback de binários, CFG, execução dinâmica ou fechamento dos objetivos 6/7.
