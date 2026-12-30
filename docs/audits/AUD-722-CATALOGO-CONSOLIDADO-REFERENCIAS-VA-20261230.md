# AUD-722 — Catálogo consolidado de referências VA, status e pendências

**Data:** 2026-12-30  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**HEAD antes da escrita:** `d37a4d23c231ae31febbdf0aea39246eaf066716`

## 1. Resultado consolidado

Foi consolidado o inventário de referências VA das auditorias AUD-716 a AUD-721, com deduplicação por endereço VA e preservação de tipos, fontes, ocorrências e detalhes disponíveis.

- **98.314 endereços VA únicos** no núcleo CSV AUD-716 a AUD-721.
- **98.332 endereços VA únicos** na união com os suplementos AUD-723 e AUD-724 (18 novos endereços; os 32 contextos de binder/lifecycle de AUD-724 já pertencem ao núcleo).
- **98.669 associações de tipo** no núcleo; mais 39 mapeamentos de agenda e 32 contextos de binder/lifecycle nos suplementos.
- **98.307 VAs** aparecem como rótulos `loc_` em pelo menos uma das fontes textuais.
- **142 entradas declaradas** no índice `Sorteio.txt`.
- **37 alvos Proc_** listados no catálogo AUD-717.
- **120 símbolos Proc_** no cross-reference AUD-718, representando **83 VAs distintos**.
- **42 alvos `call` diretos** distintos nos módulos FRM/BAS examinados.
- **49 destinos de slots** e **6 callsites prioritários**; os seis callsites apontam para três VAs de destino distintos.

Os VAs foram normalizados para oito dígitos hexadecimais e deduplicados apenas por igualdade literal do endereço. Não foram convertidos para RVA nem reinterpretados com base em image base não demonstrada.

## 2. Status de auditoria

| Status | Significado | Situação |
|---|---|---|
| Entrada indexada; xref parcial | Endereço declarado em `Sorteio.txt`; associação estática disponível | Catalogado; falta validar identidade, assinatura e semântica/runtime |
| Referência VA lexical/estática; xref parcial | Encontrado como `loc_`, alvo `Proc_`, destino de slot ou callsite/destino explícito | Catalogado no escopo textual; falta xref binária e análise indireta |
| Sem confirmação dinâmica | Nenhuma chamada foi validada por execução do programa | Pendente para todos os itens |
| Xref binária integral | Relações PE/RVA, operandos, relocations, referências de dados, vtables e callbacks confirmadas | Não concluído |

## 3. Tipos incluídos

| Tipo | Quantidade distinta |
|---|---:|
| Rótulo `loc_` | 98.307 VAs |
| Entrada declarada em `Sorteio.txt` | 142 VAs |
| Alvo `Proc_` de AUD-717 | 37 VAs |
| VA associado a símbolo Proc (incluindo ordinais) | 83 VAs / 120 símbolos |
| Alvo de chamada direta | 42 VAs |
| Destino de slot | 49 VAs |
| Destino de chamada prioritária | 3 VAs |
| Callsite prioritário | 6 VAs |

As contagens por tipo não devem ser somadas para obter endereços únicos, pois um VA pode constar em várias classes. As ocorrências por fonte são preservadas nas colunas do CSV.

## 4. Estrutura da tabela CSV

Cada registro contém:

1. `VA`: endereço hexadecimal de oito dígitos.
2. `tipos`: todas as classes observadas para esse VA.
3. `status`: nível de confirmação estática.
4. `pendente`: validações que ainda faltam.
5. `ocorrencias_loc`: ocorrências somadas de rótulos `loc_` nas fontes incluídas.
6. `ocorrencias_call_direto`: ocorrências de alvos `call` explícitos.
7. `ocorrencias_proc`: ocorrências dos tokens Proc catalogados em AUD-717/AUD-718.
8. `nome_ou_simbolo`: nome de entrada ou símbolo Proc, quando disponível.
9. `slots_ou_callsites`: slot, callsite e destino relacionados, quando disponíveis.
10. `fontes_auditoria`: artefatos de origem e relatórios que sustentam o registro.

Delimitador CSV: ponto e vírgula. Campos que contêm delimitadores ou quebras de linha estão entre aspas duplas. Os arquivos estão ordenados por VA crescente e não possuem cabeçalho repetido além do cabeçalho próprio de cada parte.

## 5. Partes da tabela completa

- [AUD-722-VA-REFERENCES-01.csv](./AUD-722-VA-REFERENCES-01.csv) — 5000 VAs
- [AUD-722-VA-REFERENCES-02.csv](./AUD-722-VA-REFERENCES-02.csv) — 5000 VAs
- [AUD-722-VA-REFERENCES-03.csv](./AUD-722-VA-REFERENCES-03.csv) — 5000 VAs
- [AUD-722-VA-REFERENCES-04.csv](./AUD-722-VA-REFERENCES-04.csv) — 5000 VAs
- [AUD-722-VA-REFERENCES-05.csv](./AUD-722-VA-REFERENCES-05.csv) — 5000 VAs
- [AUD-722-VA-REFERENCES-06.csv](./AUD-722-VA-REFERENCES-06.csv) — 5000 VAs
- [AUD-722-VA-REFERENCES-07.csv](./AUD-722-VA-REFERENCES-07.csv) — 5000 VAs
- [AUD-722-VA-REFERENCES-08.csv](./AUD-722-VA-REFERENCES-08.csv) — 5000 VAs
- [AUD-722-VA-REFERENCES-09.csv](./AUD-722-VA-REFERENCES-09.csv) — 5000 VAs
- [AUD-722-VA-REFERENCES-10.csv](./AUD-722-VA-REFERENCES-10.csv) — 5000 VAs
- [AUD-722-VA-REFERENCES-11.csv](./AUD-722-VA-REFERENCES-11.csv) — 5000 VAs
- [AUD-722-VA-REFERENCES-12.csv](./AUD-722-VA-REFERENCES-12.csv) — 5000 VAs
- [AUD-722-VA-REFERENCES-13.csv](./AUD-722-VA-REFERENCES-13.csv) — 5000 VAs
- [AUD-722-VA-REFERENCES-14.csv](./AUD-722-VA-REFERENCES-14.csv) — 5000 VAs
- [AUD-722-VA-REFERENCES-15.csv](./AUD-722-VA-REFERENCES-15.csv) — 5000 VAs
- [AUD-722-VA-REFERENCES-16.csv](./AUD-722-VA-REFERENCES-16.csv) — 5000 VAs
- [AUD-722-VA-REFERENCES-17.csv](./AUD-722-VA-REFERENCES-17.csv) — 5000 VAs
- [AUD-722-VA-REFERENCES-18.csv](./AUD-722-VA-REFERENCES-18.csv) — 5000 VAs
- [AUD-722-VA-REFERENCES-19.csv](./AUD-722-VA-REFERENCES-19.csv) — 5000 VAs
- [AUD-722-VA-REFERENCES-20.csv](./AUD-722-VA-REFERENCES-20.csv) — 3314 VAs

**Cobertura:** partes 01–19 têm 5.000 registros cada; parte 20 tem 3.314 registros. Total: 98.314 VAs únicos. Todas as partes foram gravadas e relidas para confirmação de conteúdo exato.

## 6. Pendências globais

1. Ampliar as xrefs binárias independentes além dos subconjuntos já validados: AUD-725 cobre 1.543 arestas REL32 em 142 procedimentos; AUD-727/728/731 cobrem 921 callsites COM/accessor/ADO; AUD-729 cobre 61 chamadas indiretas ME/slot. Ainda falta cobrir todos os bytes/callsites e referências de dados do PE, com mapeamento VA↔RVA/image base comprovado.
2. Identificar referências de dados, operandos e ponteiros que não aparecem como rótulos `loc_`.
3. Resolver chamadas indiretas, vtables COM, callbacks e dispatch do runtime sem carregar ou executar os controles legados.
4. Reconciliar cada slot com typelib/FRM/FRX original e confirmar identidade de classe, interface e assinatura.
5. Resolver discrepâncias de ordinal e nomes `UnknownEvent` sem renomeação especulativa.
6. Separar endereços de entrada, rótulos internos, callsites e destinos de chamada em grafo de fluxo/callgraph validado.
7. Não declarar “todas as referências VA do executável” até que as referências binárias e indiretas tenham sido cobertas.

## 7. Limites de segurança e execução

Esta consolidação foi feita por leitura estática dos textos e relatórios versionados. Nenhum `Sorteio.exe`, DLL, OCX ou ActiveX foi executado/carregado. Nenhuma alteração de Registry, acesso a banco ou execução de SQL foi realizada. Nenhum build ou teste dinâmico foi alegado.

**Conclusão:** o núcleo de 98.314 VAs está disponível em 20 partes CSV; a união com os 18 endereços adicionais de agenda em AUD-723 totaliza 98.332 VAs únicos. AUD-724 acrescenta 32 linhas de contexto de binder/lifecycle para endereços já presentes no núcleo. As auditorias AUD-725 a AUD-731 acrescentam xrefs REL32, chamadas COM/vtable, accessors, MethodLinks, ADO e candidatos não confirmados. A cobertura binária avançou substancialmente, mas ainda não comprova a totalidade das referências VA do executável.

## 5.1 Suplemento de agenda — AUD-723
AUD-723 acrescenta a classificação de 18 thunks de acesso a campo, 16 callsites da agenda e cinco destinos distintos (39 VAs distintos na união dessas três categorias). Esses endereços podem coincidir com VAs já presentes na tabela CSV; AUD-723 preserva a função específica de thunk, callsite ou destino que não era expressa no escopo de AUD-716 a AUD-721. Ver `AUD-723-REFERENCIAS-VA-AGENDA-THUNKS-CALLSITES-20261230.md`.


## 5.2 Suplemento de binders ADO e lifecycle — AUD-724
AUD-724 documenta 32 referências VA de binders ADO, parâmetros, callsites de compra, retornos VARIANT e procedures de lifecycle. Todos os 32 endereços já aparecem no núcleo CSV; o suplemento acrescenta o papel contextual específico e as pendências de cada ocorrência. Ver `AUD-724-VA-BINDERS-ADO-E-LIFECYCLE-20261230.csv`.

## 5.3 Xrefs binárias REL32 — AUD-725
AUD-725 acrescenta 1.543 arestas PE REL32 (1.054 `call`, 489 `jmp`) de 142 procedimentos. Cada origem foi conferida contra bytes E8/E9 nos mapas PE, o deslocamento signed little-endian foi recalculado e o destino conferido; 1.543/1.543 também estão dentro do intervalo de procedimento declarado. São 261 destinos distintos, dos quais 37 coincidem com entradas de procedimento conhecidas. A tabela integral está em `AUD-725-XREF-REL32-PE-1543.csv`. O subconjunto não cobre chamadas indiretas, dados, relocations completas ou callbacks/COM dinâmicos.

## 5.4 MethodLinks de dez formulários — AUD-726
AUD-726 catalogou 122 entradas MethodLinks em dez formulários: 104 `native_jmp` e 18 thunks de acesso a campo. Todos os 104 destinos coincidem com entradas de procedimento conhecidas; 47 nomes coincidem exatamente e 57 permanecem divergentes entre manifesto e inventário. A tabela enriquecida está em `AUD-726-FORM-METHODLINKS-VA-122.csv`.

## 5.5 Callsites COM por vtable — AUD-727
AUD-727 catalogou 502 callsites COM indiretos (129 form-flow e 373 timers/ADO). Todos foram localizados como instruções `call` nos mapas PE e dentro dos intervalos de procedimento. Dois registros permanecem com interface `Unresolved`; IID, slot, assinatura e dispatch runtime ainda exigem validação. Tabela: `AUD-727-COM-VTABLE-CALLSITES-502.csv`.

## 5.6 Callsites de acesso a controles — AUD-728
AUD-728 catalogou 306 callsites de acesso a controles: 113 em `frmProgramacao` e 193 em `frmSorteioRandomico`. Todos foram localizados como `call` nos mapas PE A/B e dentro dos intervalos de procedimento; 305 apresentam evidência `arg8_pattern` e um permanece `offset_only_candidate`. Tabela: `AUD-728-ACCESSOR-CALLSITES-306.csv`.

## 5.7 Estado da cobertura binária após AUD-725 a AUD-728
A cobertura agora inclui 1.543 arestas REL32 validadas por bytes/opcode/destino, 502 callsites COM por vtable e 306 callsites de acesso a controles, além de 122 MethodLinks. Esses conjuntos podem se sobrepor e não devem ser somados como VAs únicos. Ainda não equivalem à totalidade das referências PE: indiretas não inventariadas, dados/ponteiros, relocations, callbacks e dispatch runtime continuam pendentes.

## 5.8 Grafo de chamadas e indiretas ME/slot — AUD-729
O `DE_CALL_GRAPH.csv` contém 302 arestas: 241 `rel32`, já incluídas no subconjunto de AUD-725, e 61 chamadas indiretas `me_slot`. As 61 novas arestas foram validadas por bytes exatos nos PE_MAPs, opcode `call`, displacement do slot, intervalo do procedimento e correlação formulário/slot/destino com MethodLinks V4 (61/61). São 61 callsites distintos, 30 destinos e 28 slots. Ver `AUD-729-ME-SLOT-INDIRECT-CALLS-20261230.md` e CSV associado.

## 5.9 Candidatos de literais/DSX e runtime — AUD-730
AUD-730 separa 40 DWORDs brutos `raw_dword_not_def_use`, 34 candidatos textuais DSX sem designer call verificado e 21 VAs de assinatura do runtime em domínio de imagem separado. Os candidatos não foram promovidos a xrefs; as assinaturas externas não entram no conjunto de VA de `Sorteio.exe`. Ver `AUD-730-VA-CANDIDATES-AND-RUNTIME-SIGNATURES-20261230.md` e CSV associado.

## 5.10 Callsites ADO com slot físico — AUD-731
AUD-731 acrescenta 113 callsites ADO distintos (`CreateParameter` 47, `Execute` 40, `Open` 26). Todos foram localizados nos mapas PE A/B como `call FF /2`, com displacement igual ao slot de typelib e dentro do intervalo do procedimento (113/113). O join de parâmetros permanece `typelib_contract_join_not_physical_argument_proof`: ordem/valores físicos, defaults, out parameters e retorno ainda pendentes. Ver `AUD-731-ADO-VTABLE-CALLSITES-20261230.md` e CSV.

## 5.11 Consolidação de chamadas indiretas sem dupla contagem
As quatro tabelas de callsites indiretos — AUD-727 (502 COM vtable), AUD-728 (306 accessors), AUD-729 (61 ME/slot) e AUD-731 (113 ADO) — foram comparadas por VA de callsite. Não há interseções entre esses conjuntos: **982 callsites indiretos distintos**. Todos foram localizados nos mapas PE como instruções `call`; para AUD-729/AUD-731 também foi conferido o slot físico, e para AUD-729 o alvo MethodLink foi correlacionado 61/61. Essa contagem não inclui as 1.543 arestas REL32 diretas de AUD-725.

