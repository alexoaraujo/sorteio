# Auditoria estática da resolução ProgID — v38

Data: 2026-12-22  
Branch: `integration/p0-descriptor-clean-20261222`  
PR: #22  
Base binária: `MSVBVM60.DLL`, SHA-1 `794c35890febf980e4d86402a72bb58d83139110`

## Resultado do readback v37

O artefato do commit `b80d334131c2de3a7dcb784bb99b917416dfd579` foi baixado e o `report_v37.json` parseado localmente.

- Run `51191604396`: job `audit`, **success**.
- Artefato `17604310605`, SHA-256 declarado `48c6c9561797ea4cbfb6d617e436b31ce5f206bbfaaecbffee4c654be04c4d03`.
- Status do relatório: `PASS_BOUNDED_RUNTIME_HASH_SELECTOR_AUDIT`.

## IATs e strings resolvidas em 0x6607009A

| Endereço | Resolução |
|---|---|
| `0x66001070` | `kernel32!GetModuleHandleA` |
| `0x660011F4` | `kernel32!GetProcAddress` |
| `0x66001954` | `ole32!CLSIDFromProgID` (fallback IAT) |
| `0x66019A24` | `ole32.dll` (ANSI, 9 bytes) |
| `0x66019A10` | `CLSIDFromProgIDEx` (ANSI, 17 bytes) |

O readback byte-backed do artefato v38 confirma os bytes:
- `ole32.dll`: `6f6c6533322e646c6c`;
- `CLSIDFromProgIDEx`: `434c53494446726f6d50726f6749444578`.

O CFG limitado mostra que a rotina:
1. lê o cache global `0x66110930`;
2. se vazio, chama `GetModuleHandleA("ole32.dll")`;
3. chama `GetProcAddress(module, "CLSIDFromProgIDEx")`;
4. grava o ponteiro retornado em `0x66110930`;
5. se o ponteiro permanecer nulo, carrega a entrada IAT `ole32!CLSIDFromProgID`;
6. invoca o ponteiro selecionado em `0x660700D9`, passando o ProgID recebido em `[EBP+8]` e o endereço de saída em `[EBP+0Ch]`.

**Conclusão refinada:** o caminho primário tenta resolver dinamicamente `ole32!CLSIDFromProgIDEx`; `ole32!CLSIDFromProgID` é o fallback quando o ponteiro não está disponível. A hipótese anterior de `CLSIDFromString` está descartada para esse caminho.

A janela de `0x6605C3AC` confirma que o resultado da rotina é testado e que o caminho de sucesso segue para `OleRegGetMiscStatus` e depois `0x6605C433`. Isso não revela o valor semântico do ProgID nem o CLSID produzido.

## Validação v38

- Run `51192804724`: job `audit`, **success** em todas as etapas, inclusive upload do artefato.
- Artefato `17605100677`, nome `sorteio-descriptor-provenance-v38`.
- SHA-256 declarado: `eebf1ee55f88261c235722ebcb8f8236302144d92d4290c47248505997e29bf9`.
- ZIP baixado e `report_v38.json` parseado localmente.
- Status: `PASS_BOUNDED_RUNTIME_HASH_SELECTOR_AUDIT`.

O validador v38 executa os validadores v36/v37 sem alterar suas conclusões, confirma as três identidades IAT, lê as duas strings ANSI terminadas em NUL, registra o CFG de `0x6607009A` e captura a janela do chamador `0x6605C3AC`.

## Limites mantidos

- Não está provado qual ProgID é recebido em uma execução concreta.
- A seleção runtime entre `CLSIDFromProgIDEx` e o fallback `CLSIDFromProgID` não foi observada.
- Não está provado qual CLSID concreto é produzido nem se corresponde a uma classe MSDERUN específica.
- Não está provada identidade entre o objeto COM produzido por `CoGetClassObject` e a cadeia descriptor/child+74h.
- Nenhum binário foi executado ou modificado.
- Nenhum BSTR retornado por `IClassFactory2::RequestLicKey` foi lido, copiado ou reconstruído; não há inferência de senha/licença.

## Estado das frentes

- PR #22: Draft, sem merge; v38 validado e artefato inspecionado.
- PR #20: aberta, não mesclada; CI Python/Qt consultado e aprovado no head verificado.
- PR #21: aberta, não mesclada; CI do scaffold isolado consultado e aprovado no head verificado.

A aprovação do CI comprova somente os testes e auditorias executados. Não substitui revisão funcional nem aprovação humana.
