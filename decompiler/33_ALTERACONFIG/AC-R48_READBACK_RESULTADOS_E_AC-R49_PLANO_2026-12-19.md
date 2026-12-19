# AC-R48 — readback executado e análise dos resultados

Data: 2026-12-19  
Branch: `decompiler`  
Executável: `decompiler/utilitários/AlteraConfig.exe`  
SHA-256 do PE: `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`

## Execução

- Run corrigido: [50457492022](https://github.com/alexoaraujo/sorteio/actions/runs/50457492022)
- Job: `155689225281`, conclusão `success`.
- Ghidra 12.2 concluiu a análise; `ACReadback48.java` foi executado e o readback focado terminou.
- Artefato: `rea-alteraconfig-ghidra-50457492022-1`, ID `17296914930`, 969306 bytes.
- SHA-256 do ZIP: `b13312a964387ebbdb46ac30a9b20d8241cef22ab083ff905d2e9619513dc78f`. ZIP testado localmente sem erro; 85 membros.
- O PE analisado preservou o SHA-256 esperado.

## Resultados diretos

### Produtor e global Variant

O readback confirma uma única referência direta de código a `0040E038` no programa analisado:

- `0040B589: MOV ECX, 0x40E038`
- `0040B58E: CALL [00401018]`, import nomeada no dossier como `MSVBVM60.DLL::__vbaVarMove`.
- O valor fonte/local é preparado em `0040B586: LEA EDX, [EBP-0x20]`.
- O fluxo local de registradores/stack conecta a preparação do endereço local à chamada em `0040B58E`.

Isto confirma o ponto de publicação/movimentação para a global no fim de `0040B130`, coerente com a identificação anterior de `__vbaVarMove` como publicador do Variant. Não identifica um consumidor.

A busca de referências diretas do Ghidra a `0040E038` retornou somente a referência em `0040B589`. Não apareceu leitor absoluto adicional nem referência direta de leitura. A conclusão correta permanece: **produtor conhecido; consumidor direto não localizado**. Isso não exclui alias, ponteiro calculado, referência indireta, leitura via base de globals ou consumidor externo.

### Entrada de `0040B130`

- `00403C8E` é um salto incondicional para `0040B130`.
- O dossier de `0040B130` classifica esse endereço como a única referência de entrada direta de chamada encontrada.
- A rotina constrói/zera o array local e preenche os 20 slots Variant (índices 0–19), com os campos de configuração já inventariados.
- O final contém `__vbaErase` do array local e a chamada de publicação em `0040E038`.

A representação pseudocódigo de Ghidra é incompleta/typeless em algumas chamadas VB6; a sequência de instruções e o readback são evidência mais forte para os offsets exatos.

### Thunks `00401D50`, `00401D56`, `00401D5C`

Os bytes são stubs de salto indireto `FF 25` para slots da IAT:

- `00401D50 -> [004010F8]`
- `00401D56 -> [004010B8]`
- `00401D5C -> [004010EC]`

Há múltiplas referências de dados a cada endereço, mas o readback não atribui essas referências a uma função callback VB6 nem demonstra que sejam leitores da global Variant. Tratá-los como trampolines/stubs de importação é seguro; a semântica dos chamadores exige análise das tabelas/rotinas que os referenciam.

### Base global

`0040E008` recebeu referências de dados diretas em `004024BC` e `00402D9C`, consistentes com a base de globals ancorada em AC-R46. Nenhuma dessas referências, isoladamente, identifica a leitura de `0040E038`.

## Limites

- O script captura xrefs diretas do ReferenceManager; fluxos indiretos/calculados não são enumerados como xrefs se não houver destino resolvido.
- O log registra que `MSVBVM60.DLL` não foi encontrada no caminho de bibliotecas do importador Ghidra. Os imports são representados como externos/imports, mas a análise não recupera os corpos do runtime.
- Dossiers REA das funções auxiliares foram exportados; `failed_dossiers=0`. Isso indica que os pedidos de dossier terminaram, não que cada chamada indireta tenha sido semanticamente resolvida.
- Não houve execução do AlteraConfig nem ativação COM/SQL.

## Estado após AC-R48

- Produtor `0040B130`: confirmado.
- Publicação em `0040E038`: confirmada em `0040B589/0040B58E`.
- Leitor direto de `0040E038`: não encontrado.
- Consumidor indireto/por alias: em aberto.
- Callback/consumidor funcional do Variant: em aberto.

## Próxima etapa

AC-R49 deve percorrer os 35 conjuntos de referências aos stubs `00401D50/56/5C`, identificar as tabelas e rotinas proprietárias dos endereços de origem, separar referências de ponteiro/vtable de chamadas executáveis e procurar a propagação do Variant por aliases e pela base `0040E008`. Não reclassificar os stubs como callbacks sem prova do contrato de chamada.
