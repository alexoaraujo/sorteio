# AUD-515 — Comparação dos scripts REV32BHReadback e contratos de extração

Data: 2026-12-30
Branch de auditoria: docs/aud-242-form-descriptor-20261228
Branch de referência somente leitura: decompiler

## Objetivo

Localizar a origem das diferenças entre os critérios de saída dos dois workflows REV32-BH. Revisão estática; nenhum workflow, Ghidra, PE, DLL ou ActiveX foi executado/carregado.

## Arquivos comparados

- Branch de auditoria: decompiler/33_ALTERACONFIG/REV32BHReadback.java, blob b972139f4847c47614886b9162b25ec84e53c5d0.
- Branch decompiler: decompiler/33_ALTERACONFIG/REV32BHReadback.java, blob 605efdeb2854ad8d8f8b94aefaba0befc63cfe03.
- Branch decompiler: decompiler/33_ALTERACONFIG/restore_msvbvm60_project.py, blob 82539456f9a6fc604f1672ddab3e7e58182b8404.
- O restaurador no mesmo caminho não existe na branch de auditoria (404 confirmado).

## Diferenças objetivas

1. TARGETS: script da branch de auditoria declara 25 endereços; script da branch decompiler declara 29. A versão decompiler acrescenta 660c4af5, 660c4b47, 660c4b86 e 66006e10.
2. DATA: ambos declaram os mesmos 14 endereços.
3. Tabela em 0x6602e700:
   - Branch de auditoria lê o DWORD em 0x6602e700 como endereço de armazenamento e percorre 32 DWORDs nesse armazenamento.
   - Branch decompiler define storage = table e percorre quatro DWORDs diretamente a partir de 0x6602e700.
   - A versão decompiler também tenta desassemblar e criar função para cada destino sem função identificada. Isso modifica o projeto Ghidra em memória durante o script; não equivale a uma leitura estritamente passiva.
4. As contagens de saída esperadas pelos workflows correspondem a seus scripts:
   - YAML da branch de auditoria: 25 linhas de dados de alvo no resumo (mais cabeçalho), 14 dados/interface e 32 slots; também exige dois arquivos C específicos.
   - YAML da branch decompiler: 29 alvos, 14 dados/interface e 4 slots; não exige os mesmos arquivos C específicos.
5. O restaurador existe somente na branch decompiler. Ele lê prior-artifacts.json, verifica duas cópias preservadas de MSVBVM60.DLL contra um SHA-256 esperado, baixa um artefato Actions por ID, valida tamanho/hash/manifesto/arquivos internos, valida o tar e extrai o projeto Ghidra histórico. O código registra que não repete autoanálise. A revisão estática não executou nem validou operacionalmente esse processo.
6. Os dois scripts compartilham a maior parte da estrutura de exportação, mas suas diferenças de alvos e sobretudo de interpretação da tabela impedem tratar os resultados como a mesma medição.

## Avaliação técnica

A divergência não é apenas um erro nos números de assert do YAML. Ela está implementada no código Java: a leitura da tabela e o limite de slots são diferentes, assim como a lista de alvos. A variante da branch decompiler inclui operações de desassemblagem/criação de funções, que devem ser consideradas ao avaliar a alegação de readback estático.

Não é possível escolher entre as duas leituras de 0x6602e700 apenas comparando os scripts. A semântica do DWORD inicial e a validade dos 32 ou quatro slots exigem evidência independente do projeto/bytes e referências cruzadas. Não classificar slots como callbacks, eventos ou sinks sem essa validação.

## Próximas etapas seguras

1. Revisar prior-artifacts.json e o manifesto associado ao projeto histórico, somente para estabelecer identidade, commit e hashes esperados.
2. Comparar os bytes e referências já documentados em evidência existente para 0x6602e700 e para o DWORD que a versão de auditoria interpreta como ponteiro.
3. Examinar os quatro alvos adicionais da lista decompiler contra inventários estáticos existentes, sem executar binário.
4. Decidir se o script canônico deve ser estritamente read-only; se sim, remover criação/desassemblagem automática de funções apenas após documentar a decisão e preservar a versão histórica.
5. Fixar SHA imutável do checkout e das actions em proposta separada, após definir a revisão de código canônica.

## Limites

- Nenhum workflow foi disparado.
- Nenhum Ghidra foi iniciado.
- Nenhum PE/DLL/OCX/ActiveX foi executado ou carregado.
- Nenhum banco foi acessado.
- Nenhum código VB6, C# ou Python foi alterado.
- Nenhuma escrita foi feita na branch decompiler ou em main.

## Conclusão

AUD-515 identifica diferenças reais de implementação entre os dois extratores. O número de slots e o modelo de endereçamento da tabela não estão reconciliados. A execução permanece bloqueada até que a semântica da tabela e a revisão canônica sejam determinadas por evidência independente.
