# AUD-357 — Verificação operacional de ambiente Ghidra para o frame 4D0750

**Data:** 2026-12-29  
**Repositório:** `alexoaraujo/sorteio`  
**Branch de auditoria:** `docs/aud-242-form-descriptor-20261228`  
**Escopo:** verificação de disponibilidade de runtime para executar o script estático preparado em AUD-356.  
**Segurança:** nenhuma execução do binário-alvo; nenhuma conexão a banco; nenhuma alteração de `main`.

## 1. Objetivo

Determinar se o computador remoto autorizado disponível nesta sessão oferece uma instalação de Ghidra capaz de importar o PE de referência e executar `Frame4D0750Readback.java`. Esta etapa é apenas uma verificação de ambiente: não equivale a desassemblar o executável nem a produzir pseudocódigo.

## 2. Verificações executadas

Foi confirmada a disponibilidade de um dispositivo Desktop Commander online. Em sessão PowerShell foram consultados:

- resolução de comandos `ghidraRun.bat`, `analyzeHeadless.bat` e `ghidraRun`;
- diretórios comuns `C:\\ghidra`, `C:\\Program Files\\Ghidra`, `C:\\Tools\\ghidra` e perfil público;
- busca nominal por `analyzeHeadless.bat` a partir de `C:\\`;
- resolução de ferramentas `objdump`, `llvm-objdump`, `python` e `python3`.

**Resultados observados:**

1. A consulta de comandos não retornou nenhum dos três comandos Ghidra.
2. Nenhum dos diretórios comuns verificados foi listado como existente.
3. A busca de arquivos não retornou correspondências em sua janela de execução, mas encerrou por limite de 3 segundos e explicitamente advertiu que os resultados poderiam estar incompletos.
4. A consulta de ferramentas auxiliares também não retornou caminhos utilizáveis na saída observada.
5. Uma enumeração mais ampla do sistema ficou sem progresso de saída e foi encerrada para não manter uma busca potencialmente onerosa.\n6. O inventário de volumes identificou `C:` e `D:`. A enumeração da raiz de `D:` permaneceu pendente além da janela normal de resposta, sem resultado conclusivo.\n7. Foi encontrado `C:\\Users\\Alex\\AppData\\Local\\Ghidra`, contendo apenas diretórios de cache (`fscache2` e `packed-db-cache`) e arquivos de cache. Esse achado pode refletir uso anterior de Ghidra, mas não identifica o executável nem sua localização.\n8. Não foi resolvido `java`/`javaw`, não foram encontrados atalhos Ghidra nos menus Iniciar verificados e uma busca concluída em `C:\\Users\\Alex` por `ghidraRun.bat` retornou zero resultados.

## 3. Conclusão — bloqueio operacional, não conclusão de inexistência

Não há, até este ponto, evidência positiva de uma instalação Ghidra acessível nesse dispositivo. A busca limitada também **não permite afirmar que Ghidra não esteja instalado em qualquer local**. Portanto, o estado correto é:

- **Ghidra executável/headless:** não localizado nas verificações realizadas; há somente caches residuais em AppData;
- **busca integral no disco:** inconclusiva, limitada por tempo;
- **script AUD-356:** preparado e versionado, ainda não executado;
- **desassemblagem nativa do frame 004D0750:** pendente;
- **pseudocódigo/decompilação Ghidra:** inexistente nesta etapa;
- **rastreio semântico fino de temporários:** continua bloqueado até obtenção de disassembly verificável.

## 4. Limites de segurança e integridade

Nenhuma tentativa de executar `Sorteio.exe` foi feita. Nenhum instalador foi baixado ou executado; nenhuma OCX/ActiveX foi registrada ou carregada; nenhum banco, SQL ou registry foi acessado ou modificado. O processo PowerShell usado na enumeração ampla foi encerrado. A branch `main` permaneceu somente como referência e não recebeu alterações.

## 5. Próxima sequência prioritária

1. Verificar a unidade `D:` por caminhos de instalação conhecidos, sem varredura ilimitada; a listagem da raiz não concluiu nesta sessão.
2. Se não houver runtime, obter autorização/ambiente de análise com Ghidra já instalado ou solicitar que o operador execute o script AUD-356 no ambiente controlado.
3. Ao obter saída real, arquivar o log de execução, disassembly e pseudocódigo, validar ImageBase `0x00400000`, RVA `0xD0750` e limite `0xD1A90`, e então retomar o rastreio dos locais `[EBP-F8]`, `[EBP-100]`, `[EBP-110]`, `[EBP-CC]` e `[EBP-C0]`.
4. Não atribuir nomes ou contratos aos slots COM indiretos sem IID/interface/type library ou contrato independente.

**Critério de saída:** AUD-357 documenta apenas a disponibilidade observada do ambiente. Não promove hipóteses a fatos e não substitui a execução do script de readback em Ghidra.
