# REV32-BQ — Readback estático do SQLOLEDB

Data: 2026-12-18
Workflow: https://github.com/alexoaraujo/sorteio/actions/runs/50333321646
Commit analisado: `0fb62b8133eee2a84e1d8193085b9f0201ec2c35`
Artifact ID: `17243537458`

## Integridade e inventário
| Item | Resultado |
|---|---|
| ZIP | 2.853.953 bytes |
| SHA-256 ZIP | `154d473f997e500720b95be2446be79d413af60aae5c92cb256afc1ee38b9a8a` |
| Binário | `SQLOLEDB.DLL` |
| Tamanho DLL | 545.040 bytes |
| SHA-256 DLL | `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec` |
| Arquitetura | PE32 x86 |
| Inventário Ghidra | 1.815 funções selecionadas; 1.501 pseudocódigos; 314 entradas externas; zero falhas reportadas |

O ZIP foi recuperado e seu hash recalculado, coincidindo com o digest publicado pelo GitHub Actions.

## Exports
Foram identificadas seis entradas: `DllMain`, `SQLDebug`, `DllCanUnloadNow`, `DllGetClassObject`, `DllRegisterServer` e `DllUnregisterServer`.

## Evidência de autorregistro COM
O corpo de `DllRegisterServer` contém chamadas a `GetModuleFileNameA`, `DllUnregisterServer`, `RegCreateKeyExA`, `RegSetValueExA` e `RegCloseKey`. O código usa `HKEY_CLASSES_ROOT` para criar entradas associadas ao provider, enumerador e componentes auxiliares. `DllUnregisterServer` contém operações de exclusão de chaves. Isso descreve o mecanismo implementado; não significa que o registro foi executado nesta auditoria.

## Propriedades de conexão
Strings recuperadas incluem `Data Source`, `Initial Catalog`, `Integrated Security`, `Persist Security Info`, `Provider`, `Provider Version` e `Trusted_Connection`, compatíveis com propriedades de um provider OLE DB para SQL Server.

## Interpretação e limites
A análise confirma a natureza de provider OLE DB/COM para SQL Server e a implementação de rotinas de autorregistro. Não comprova que `AlteraConfig.exe`, `Sorteio.exe` ou `Gerencial.exe` carreguem esta DLL, nem que a conexão efetiva passe por SQLOLEDB. Também não comprova autenticação, consultas ou equivalência funcional.

A conexão efetiva deve ser demonstrada por rastreamento desde a configuração persistida até o consumidor ADO/OLE DB e a chamada de abertura da conexão.

## Segurança e reprodutibilidade
O workflow concluiu com sucesso. CI e análise estática não substituem teste em Windows isolado. Nenhuma DLL foi registrada, executável iniciado ou conexão SQL tentada.