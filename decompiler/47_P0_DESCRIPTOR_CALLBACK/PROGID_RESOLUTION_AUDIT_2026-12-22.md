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

## IATs resolvidas em 0x6607009A

| IAT | Símbolo |
|---|---|
| `0x66001070` | `kernel32!GetModuleHandleA` |
| `0x660011F4` | `kernel32!GetProcAddress` |
| `0x66001954` | `ole32!CLSIDFromProgID` |

O CFG limitado mostra que a rotina:
1. tenta obter um módulo pelo nome apontado em `0x66019A24`;
2. tenta obter um símbolo pelo nome apontado em `0x66019A10`;
3. guarda o ponteiro resolvido em `0x66110930`;
4. se a resolução não fornecer ponteiro, carrega a entrada IAT `ole32!CLSIDFromProgID`;
5. invoca a função indiretamente em `0x660700D9`, passando o ponteiro de entrada recebido em `[EBP+8]` e o endereço de saída em `[EBP+0Ch]`.

A evidência, portanto, sustenta uma resolução **ProgID → CLSID**. A hipótese anterior de `CLSIDFromString` não é sustentada por esse caminho e deve ser descartada.

## Nova auditoria v38

Foi criado `validate_v38.py` para:
- executar os validadores v36/v37 sem alterar suas conclusões;
- ler os bytes ANSI terminados em NUL nos endereços `0x66019A24` e `0x66019A10`;
- assertar as três identidades IAT acima;
- registrar CFG de `0x6607009A` e janela do chamador `0x6605C3AC`;
- emitir `report_v38.json`.

O workflow `58-sorteio-descriptor-provenance.yml` foi atualizado para executar v38 e publicar o artefato `sorteio-descriptor-provenance-v38`.

## Limites mantidos

- Os nomes ASCII apontados por `0x66019A24` e `0x66019A10` ainda aguardam confirmação pelo artefato v38.
- A seleção runtime entre ponteiro obtido por `GetProcAddress` e fallback IAT não é conhecida.
- A origem semântica do ProgID passado pelo chamador não está provada.
- Não se conclui qual CLSID concreto é produzido nem se corresponde a uma classe MSDERUN específica.
- Nenhum binário foi executado ou modificado.
- Nenhum BSTR retornado por `IClassFactory2::RequestLicKey` foi lido, copiado ou reconstruído; não há inferência de senha/licença.

## Estado

- v37: auditoria e readback concluídos com sucesso.
- v38: commit de script e workflow realizado; CI run `51192804724` em execução no momento do registro.
- PR #22 permanece Draft e não foi mesclada.
