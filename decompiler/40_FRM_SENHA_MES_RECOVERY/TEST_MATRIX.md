# Matriz de testes sintéticos — scaffold frmSenhaMes

Nenhum caso usa senha real, banco real, conexão ADO, credencial ou executável original.

| ID | Cenário | Ação | Resultado esperado | Estado |
|---|---|---|---|---|
| UI-01 | Abrir formulário | Iniciar o projeto VB6 | Diálogo centralizado, título inicial Senha do Mês | A executar em VB6 |
| UI-02 | Navegação | TAB a partir do campo | Foco passa para cmdOK | A executar em VB6 |
| UI-03 | Enter | Pressionar Enter | cmdOK é acionado como botão Default | A executar em VB6 |
| UI-04 | Metadados | Inspecionar .frm | ClientWidth=3255, ClientHeight=1050, Fixed Dialog, sem Max/Min e fora da taskbar | Revisão estática |
| UI-05 | Tentativa padrão | Abrir com Tentativa=0 ou 1 | Caption permanece Senha do Mês | Declarado no scaffold |
| UI-06 | Tentativa superior a um | Definir Tentativa=3 antes de carregar o formulário | Caption recebe sufixo (3ª tentativa) | Declarado no scaffold |
| UI-07 | Preservação do campo | Verificar Form_Load | Tentativa não é zerada pelo evento | Revisão estática |
| META-01 | Nome da propriedade | Inspecionar Proc_9_2 | Campo de metadados nomeado Tentativa | Revisão estática |
| META-02 | Referência do campo | Inspecionar descritor Variant | Referência ao campo da instância em +0x34 | Revisão estática |
| META-03 | Transferência do array | Inspecionar sequência rtcArray / __vbaVarMove | Array transferido para 004DC038; scaffold não implementa persistência | Revisão estática |
| META-04 | Classificação do procedimento | Conferir nome/assinatura exportados e evidência de chamada | Não classificar como ReadProperties/WriteProperties/PropertyBag sem assinatura/evento comprovado | Revisão estática |
| META-05 | Unicidade do nome de propriedade | Contar o literal `\"Tentativa\"` no descritor exportado de Proc_9_2 | Uma ocorrência no descritor; outras aparições da palavra têm papéis distintos | Revisão estática |
| META-06 | Destino da transferência Variant | Conferir instruções `00490B6D–00490B75` e export externo | `EDX` aponta para local `var_20`, `ECX` recebe `004DC038`, helper é `MSVBVM60!__vbaVarMove` | Readback Ghidra |
| META-07 | Referências cruzadas da global | Contar referências IN a `004DC038` e cruzar VAs com mapa nominal | Nove referências de dados em nove funções; sem atribuir semântica ao conteúdo global | Readback Ghidra + mapa de procedimentos |
| META-08 | Contexto adjacente das nove referências | Inspecionar a instrução imediatamente após cada `MOV ECX,0x4dc038` e resolver o destino do CALL | Nove de nove callsites resolvidos para `MSVBVM60.DLL!__vbaVarMove`; sem leitura do conteúdo global | Readback Ghidra run 50680040704 |
| META-09 | Preparação do endereço local | Inspecionar a instrução imediatamente anterior ao MOV de `004DC038` nos nove callsites | Nove de nove apresentam `LEA EDX,[EBP-n]`; slots `-0x20` (6), `-0x24` (1), `-0x28` (1), `-0x30` (1); sem inferir semântica | Readback Ghidra run 50682668273 |
| META-10 | Contrato COM compartilhado | Cruzar os callsites de `004DCB20` com IID `00419C7C`, slots e IDL/vtable | `+0x10` = Unload, `+0x14` = App/get_App; `+0x18` permanece sem nome; matriz com 24 callsites observados | Fontes exportadas + auditoria estática |
| MOCK-01 | Adaptador desconectado | Confirmar qualquer texto sintético | smNotConfigured; aviso informativo | Declarado no scaffold |
| MOCK-02 | Limpeza da entrada | Confirmar texto sintético | campo e variável local limpos após chamada | Declarado no scaffold |
| DB-01 | Sem conexão | Abrir/confirmar | nenhuma conexão SQL/ADO é iniciada | Revisão estática |
| SEC-01 | Sem logging | Confirmar texto sintético | nenhum texto é gravado em arquivo/log | Revisão estática |
| SEC-02 | Sem autenticação | Qualquer entrada | nenhuma entrada é aceita como credencial | Declarado no adaptador |
| REG-01 | Preservação | Comparar hashes das fontes originais | nenhum arquivo original alterado | Pré-condição |

## Evidência de origem da interface

A geometria e propriedades foram transcritas da fonte original exportada (blob SHA e38dec5408b03b7ed44fd5655a95d02c7be34db7). O evento original Form_Load compara o campo Tentativa com 1 e, quando maior, monta o título Senha do Mês (nª tentativa). O scaffold reproduz apenas esse comportamento de apresentação; não reproduz o restante do fluxo de tratamento de erros/telemetria nem qualquer lógica de autenticação. A estrutura de metadados de Proc_9_2 está descrita separadamente em FORM_STATE_METADATA.md e não é executada pelo scaffold.

## Critérios de aceite

- O projeto VB6 compila em bancada licenciada.
- O formulário abre e respeita a ordem de tabulação.
- Propriedades visuais e dimensões correspondem à fonte exportada.
- Form_Load preserva o valor recebido em Tentativa e só altera o título quando Tentativa > 1.
- O mock sempre retorna smNotConfigured.
- Nenhuma referência ADO/SQL ou conexão de rede está presente no scaffold.
- Não existe caminho de aceitação de senha.
- Relatório de teste registra versão do VB6, sistema, hash do pacote e resultado; não inclui dados digitados.

## Não coberto

- Equivalência funcional com o binário original.
- Comportamento de PedeSenha, GeraSenhaMetaNEW, CRIPTO, Modulo11 ou GetIdentKey.
- Semântica integral dos sete procedimentos Proc_8_*.
- Persistência de _TabCod e tipo do campo ULTIMO.


## Evidência META-08 — execução 50680040704

O artefato `global-004DC038-context.tsv` contém nove linhas de contexto: as nove instruções `MOV ECX,0x4dc038` são imediatamente seguidas por `CALL dword ptr [0x00401028]`, resolvido em todos os casos como `MSVBVM60.DLL!__vbaVarMove`. O PE manteve o SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3` antes/depois. Evidência limitada ao fluxo de instruções e ao destino externo; não classifica o valor global nem implementa o mecanismo no scaffold.


## Evidência META-09 — execução 50682668273

`global-004DC038-context.tsv` registra, para cada uma das nove referências, a instrução anterior e posterior. O padrão integral 9/9 é `LEA EDX,[EBP - n]` → `MOV ECX,0x4dc038` → `CALL dword ptr [0x00401028]`, com destino `MSVBVM60.DLL!__vbaVarMove`. Os deslocamentos locais estão discriminados em `FORM_STATE_METADATA.md` e `DEPENDENCY_GRAPH.md`. A leitura foi apenas de instruções e referências; nenhum conteúdo da global foi acessado. Hash PE antes/depois idêntico: `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.


## Evidência META-10 — matriz COM compartilhada

A matriz `SHARED_VBGLOBAL_CALLSITE_AUDIT.md` registra 24 callsites observados em 13 procedimentos: seis no slot `+0x10` (Unload), 14 no slot `+0x14` (App/get_App) e quatro no slot `+0x18` (membro não identificado). A classificação é por contrato de interface e instruções de callsite; não atribui semântica funcional uniforme aos procedimentos nem representa cobertura global garantida. `FUN_004ACC40` permanece sem callsite de membro COM classificado no recorte.


## Evidência META-11 — forma dos quatro callsites VBGlobal+0x18

Readback estático dos quatro CALLs efetivos em `frmSorteioRandomico.frm`: `004CD36B`, `004CD902`, `004CDCCB`, `004CDF97`. Cada chamada usa a global `004DCB20`, slot `+0x18`, e um ponteiro de saída; o objeto retornado é usado no slot `+0x7C`, com IID de verificação `0041E08C`. Os operandos imediatos observados são `0x0B` e `0x00`. Os endereços de verificação HRESULT foram diferenciados dos endereços CALL no relatório. O teste é documental/estático e não nomeia os membros nem interpreta os argumentos; não constitui teste runtime.


## Evidência META-12 — VBGlobal.get_Screen e estado do cursor

A vtable pública de `MSVBVM60.CVBApplication` identifica `VBGlobal+0x18` como `get_Screen()`, compatível com os quatro callsites locais que retornam objeto Screen. As chamadas subsequentes usam slot `+0x7C` com operandos `0x0B` e `0x00`, coincidentes com `vbHourglass=11` e `vbDefault=0`. A sequência é fortemente compatível com `Screen.MousePointer` e sua restauração. O nome `put_MousePointer` para o slot `_Screen+0x7C` continua pendente de TypeInfo/IDL local e leitura do GUID em `0041E08C`; a correlação externa não é tratada como equivalência runtime nem como prova direta do slot nominal.