# Continuidade P0 — readback do artefato e análise de indireção

Data: 2026-12-21  
PR: #18  
Branch: `codex/p0-descriptor-provenance-20261216-v12`  
Commit de código auditado: `db1e33f8317e3872c0ef55031c650be54d5bd74c`  
Run: `49949526356` — job `153957613095`  
Artefato: `17067978479` — `sorteio-descriptor-provenance-v7.zip`

## 1. Readback independente do artefato

O ZIP do artefato foi baixado pelo endpoint de artefatos do GitHub Actions e aberto localmente.

- Tamanho ZIP: 112.999 bytes.
- SHA-256 calculado localmente: `2d93622b1f34a0854287bc66fa8221017fee5192fd4e49fdd7e1ea84cdd5e178`.
- Conteúdo: exatamente um arquivo, `report_v7.json`.
- Tamanho descompactado: 1.807.657 bytes.
- O JSON foi parseado com sucesso.

O artefato declara os seguintes identificadores SHA-1 de blobs analisados:

- `Sorteio.exe`: `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`.
- `MSVBVM60.DLL`: `794c35890febf980e4d86402a72bb58d83139110`.
- `MSDERUN.DLL`: `c5c130af8992bc7558a7863a546f5d4fa3bd965b`.

O status do analisador é `PASS_BOUNDED_DESCRIPTOR_PROVENANCE_AUDIT`, mas o próprio escopo do JSON declara: identidade dos bytes PE + CFG intraprocedural limitado + fatias de predecessores; sem observação em runtime e sem prova interprocedural de alias. Portanto, PASS significa que a auditoria limitada terminou conforme suas regras, não que os objetivos semânticos P0 estejam todos provados.

## 2. Reconfirmação objetiva dos gates

Valores lidos diretamente de `report_v7.json`:

| Gate | Valor | Interpretação |
|---|---:|---|
| `descriptor_guid_to_type20_lookup_proven` | true | lookup GUID → tipo 20 rastreado no escopo do analisador |
| `lookup_result_registered_via_66008A7E_proven` | true | associação via rotina 66008A7E rastreada |
| `lookup_result_stored_child74_proven` | true | armazenamento do resultado em child+74h rastreado |
| `descriptor_arg5_proven` | false | identidade com argumento 5 não provada |
| `context_alias_proven` | false | alias entre contextos não provado |
| `actual_callback_target_proven` | false | alvo real do callback não provado |
| `actual_com_receiver_proven` | false | receptor COM efetivo não provado |
| `descriptor_stream_producer_proven` | false | produtor do stream do descritor não provado |
| `methodlinks_base_proven` | false | base de MethodLinks não provada |
| `dsx_pending` | 23 | comandos DSX pendentes |
| `new_confirmed_dsx_calls` | 0 | nenhuma nova chamada DSX confirmada |

## 3. Novo rastreamento de `record+14h` — resultado inconclusivo mais preciso

Na função `6605A11F`, o caminho local para a chamada indireta inclui:

- `6605A2C7`: carrega `edx` a partir de `[eax+28h]`;
- `6605A2D4`: dereferencia `edx`;
- `6605A2D7`: executa `call [edx+10h]`;
- `6605A310`: executa outra chamada indireta `call [edx+14h]`.

Entre as duas chamadas, o listing mostra instruções que usam/recarregam `eax`, `ecx`, `edi` e `esi`, mas não mostra uma nova definição explícita de `edx` depois da chamada em `6605A2D7`.

Consequência: a evidência intraprocedural não permite nomear o destino de `[edx+14h]`. O valor de `edx` após uma chamada indireta depende do contrato e do comportamento do método chamado em `[edx+10h]`; não é correto assumir preservação do registrador. O ponteiro carregado antes da primeira chamada também não basta, por si só, para provar o alvo da segunda.

**Resultado:** endereço do callsite confirmado; alvo efetivo permanece não resolvido. Próximo passo é identificar o alvo e contrato do primeiro método indireto e rastrear suas saídas/efeitos, além de ampliar a análise de fluxo de dados até todos os predecessores do callsite. Não converter o offset `+14h` em nome de método COM sem evidência de vtable.

## 4. Cadeia HGLOBAL / IStream — separação de módulos mantida

No listing de `MSDERUN.DLL`, existem três chamadas à IAT de `CreateStreamOnHGlobal`:

- `5720518D`;
- `572052DD`;
- `57205643`.

No primeiro callsite, o código prepara um ponteiro de saída local, empilha o valor de `EBX` e o literal `1`, e chama a IAT de `CreateStreamOnHGlobal`. A ordem é compatível com os argumentos da API (HGLOBAL, fDeleteOnRelease, ppstm), mas o valor efetivo de EBX não foi estabelecido nesta fatia linear.

Isso prova que `MSDERUN.DLL` usa a API para criar um IStream em pelo menos esses caminhos. **Não prova** que o HGLOBAL seja o recurso `004283EC` do executável Sorteio, nem que o stream resultante seja aquele entregue a `IPersistStreamInit::Load`. Os módulos continuam separados até existir uma cadeia de argumentos/retornos que os conecte.

## 5. Outros limites mantidos

- `004283EC` tem referência de ponteiro no recurso/objeto em `0040D944`, mas o vínculo até o produtor de stream não foi provado.
- A análise do descritor registra estrutura de 80 bytes e campos estáticos, mas não resolve o argumento 5 do normalizador.
- A vtable analisada para o objeto filho não contém correspondência direta para os callsites `6605A425`, `6605AE3D` ou `6606484B`; isso não exclui interfaces obtidas por outros objetos ou subobjetos.
- O scan linear de campos gera muitos falsos positivos em código x86; candidatos não substituem cadeia def-use nem prova de escrita do campo em objeto identificado.
- Os callsites IAT em `MSDERUN.DLL` têm janelas lineares candidatas, não donos CFG confirmados. Não usar essas janelas como prova de contexto de função.

## 6. Próximas tarefas técnicas

1. Expandir CFG e def-use de `6605A11F` ao redor de `6605A2D7` e `6605A310`; identificar o alvo do primeiro método e o contrato de preservação/retorno.
2. Rastrear o registrador `EDX` e os objetos apontados por `[eax+28h]`, incluindo os caminhos alternativos que chegam à região.
3. Reconstruir os donos CFG reais dos três callsites `CreateStreamOnHGlobal` em `MSDERUN.DLL`, identificando a origem de EBX e os resultados de retorno.
4. Seguir a saída `IStream**` para chamadas COM posteriores e comparar com o receptor de `IPersistStreamInit::Load`.
5. Só então testar, por proveniência estática, se existe caminho de dados entre o recurso `004283EC` e o stream. Manter o gate falso se faltar uma aresta.
6. Prosseguir separadamente com MethodLinks e os 23 comandos DSX.

## 7. Estado desta revisão

- Readback do ZIP e SHA-256 local: **confirmados**.
- JSON íntegro e parseável: **confirmado**.
- Hash table compartilhada entre inserção/consulta: **corroborada estaticamente na revisão anterior**.
- Callsite `6605A310`: **confirmado**.
- Alvo de `[edx+14h]`: **não resolvido**.
- Conexão entre HGLOBAL de Sorteio e IStream de MSDERUN: **não provada**.
- Gates de identidade, alias, callback, COM receiver, stream producer e MethodLinks: **abertos**.
- 23 DSX pendentes: **abertos**.
- PR #18: **manter Draft; não mesclar**.

Nenhum binário foi executado, alterado ou patchado. Nenhuma interface de autorização/licenciamento foi contornada.
