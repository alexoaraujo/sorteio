# REV30-G — reconstrução do fluxo de erros e frmVBGuard

Data: 2026-12-17  
Branch: `decompiler`  
Fontes:
- `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/modVBGuard.bas` — blob `862d056714fb7763a702cd33d4c6be1be7e79b4a`
- `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmVBGuard.frm` — blob `956c78b07974fe5f0e9faf6148a45c2225641834`
- `frmConfigura.frm` — blob `e65476180c7f320999b7c5a81c7363555dad4e5c`.

## 1. Resultado executivo

O caminho de erro do AlteraConfig estática e estruturalmente recuperado. A rotina principal `modVBGuard.Proc_1_0_40B5D0`:
1. lê o objeto global `Err` (Number e Description, entre outras propriedades);
2. compõe um relatório textual com identificação da rotina, número da linha e data/hora;
3. acrescenta usuário do Windows e nome do computador;
4. registra o contexto de erro no arquivo `Erros.txt` por meio da rotina de log;
5. prepara um Variant array de seis posições com dados do programa/desenvolvedor;
6. chama `frmVBGuard.SetProgrammerData` pelo slot +0x6F8;
7. atribui `ErrDetails` pelo slot +0x6FC;
8. invoca o método de apresentação do formulário por slot +0x2B0.

A sequência confirma que o manipulador não é apenas uma caixa de mensagem: coleta contexto, grava log e prepara o formulário de diagnóstico.

## 2. Rotinas e endereços

| Rotina | VA | Papel recuperado |
|---|---:|---|
| `Proc_1_0_40B5D0` | 0040B5D0 | manipulador principal de erro |
| `Proc_1_1_40C150` | 0040C150 | obtém nome do computador via GetComputerName |
| `Proc_1_2_40C2C0` | 0040C2C0 | rotina auxiliar de log/arquivo e contexto |
| `SetProgrammerData` | 0040D330 | recebe array e copia dois elementos para campos internos |
| `ErrDetails Let` | 0040D470 | recebe texto detalhado |
| `frmVBGuard.Form_Load` | 0040D5C0 | inicialização e estado do envio MAPI |
| `cmdEmail_Click` | 0040C730 | prepara e envia relatório via MAPI |
| `cmdAcao_Click` | 0040D200 | trata opções de ação do usuário |
| `Proc_2_6_40CE80` | 0040CE80 | registra/consulta conteúdo de Erros.txt |

## 3. Relatório textual de erro

A rotina principal usa o objeto VB6 `Err` e monta os seguintes campos:

| Campo no relatório | Evidência |
|---|---|
| Número do Erro | `Err.Number`, convertido por `__vbaStrI4` |
| Descrição | propriedade Description do objeto Err |
| Controle interno | texto/identificador de controle recebido |
| Aplicação/Rotina | identificador da aplicação + contexto |
| Nome do Procedimento | segundo argumento textual do chamador |
| Numero da Linha | `rtcGetErl` |
| Data e hora | `rtcGetPresentDate` |
| Usuário do sistema | linha acrescentada no bloco posterior |
| Nome do Computador | obtido por `GetComputerName` em 0040C150 |
| Código do Módulo | resultado da rotina auxiliar 0040C2C0 |

A presença de `rtcGetErl` confirma coleta do número de linha VB6 quando disponível. Não significa que todo executável tenha linhas-fonte úteis em todos os procedimentos.

## 4. Gravação de Erros.txt

O método `frmVBGuard.Proc_2_6_40CE80` constrói o caminho a partir de uma propriedade do objeto COM global e concatena o sufixo `\\Erros.txt`. O fluxo observado usa operações de arquivo VB6 e encerra o handle ao final.

O adendo forense classifica a abertura como Append. Consequência: o arquivo recebe novas entradas; o fluxo não demonstra truncamento integral do histórico a cada erro.

O caminho-base depende da propriedade COM lida no call-site `0040CF84` (slot +0x50 do objeto global). Não atribuir uma pasta fixa sem resolver o valor dessa propriedade em runtime.

## 5. Contrato SetProgrammerData e ErrDetails

### SetProgrammerData

O chamador constrói um Variant array de seis elementos em `0040BC8C`–`0040BE08` e o passa pelo slot `frmVBGuard +0x6F8` em `0040BE33`.

O corpo em `0040D330` lê os elementos de índice 0 e 1:
- índice 0 → BSTR copiado para `[instância +0x34]`;
- índice 1 → BSTR copiado para `[instância +0x38]`.

Os demais elementos são passados no array, mas este método não os copia para os dois campos identificados. Não inferir seu uso pelo método sem outro consumidor.

### ErrDetails

Em `0040BEE9`, o chamador chama o slot `+0x6FC` com a string detalhada montada em `var_2C`. A propriedade Let em `0040D470` recebe esse texto. O getter de detalhes é usado por `cmdEmail_Click` para compor o corpo do e-mail.

## 6. Inicialização do formulário de erro

`frmVBGuard.Form_Load` em `0040D5C0` lê a configuração MAPI em `WIN.INI`:
- seção `MAIL`;
- chave `MAPI`;
- default textual `-1`;
- leitura por `GetPrivateProfileInt` em `00404E38`.

O resultado é aplicado à propriedade Enabled do controle obtido pelo getter de instância `+0x304), por setter de controle `+0x8C`.

A rotina também compara o campo interno `[instância+0x38]` com o literal/sentinela `CRIPTO` (BSTR UTF-16, endereço literal `004046B8`). Quando coincide, desabilita a ação de e-mail e apresenta a mensagem “Não existe endereço de e-mail para envio!”. Portanto, o texto `CRIPTO` é sentinela observada nesse caminho, não string vazia.

## 7. Envio de relatório

`cmdEmail_Click`:
- recupera dados do formulário global;
- obtém `ErrDetails` e os campos de contexto;
- compõe o assunto com o sufixo `RELATÓRIO DE ERROS`;
- monta a seção “Condições onde o erro ocorreu”;
- prepara dados do destinatário e da mensagem;
- chama `MAPISendMail` em `00405088`;
- apresenta mensagem de resultado via `rtcMsgBox`.

A evidência confirma MAPI. A ocorrência do literal `SMTP:` no fluxo não autoriza concluir que a função use SMTP direto; o ponto de envio observado é `MAPISendMail`.

## 8. Ações do usuário

O formulário declara botões de ação com índices distintos, incluindo:
- “Ignorar e Continuar”;
- “Tentar Novamente”.

O evento `cmdAcao_Click(Index)` chama o slot `frmConfigura +0x704` (RecuperaRegistro) no caminho de ação em `0040D299`, e depois manipula o estado/fechamento do formulário. O significado completo de cada índice e a relação entre “tentar novamente” e retomada da instrução original precisam de validação adicional; não afirmar que exista um mecanismo geral de resume de execução apenas pela legenda do botão.

## 9. Limites e segurança

- A gravação do log e a composição do relatório são confirmadas estaticamente.
- O caminho exato de `Erros.txt` depende da propriedade COM global e não está fixado por literal completo.
- O conteúdo do array de seis elementos contém metadados de desenvolvedor/contato; o relatório técnico não reproduz números de telefone ou identificadores pessoais.
- O envio de e-mail depende da configuração MAPI do Windows.
- A equivalência em execução e o comportamento real dos botões não foram testados em VM.

## 10. Estado REV30-G

- Manipulador principal e coleta de Err: **CONFIRMADOS ESTATICAMENTE**.
- Campos do relatório: **MAPPADOS**.
- Nome do computador: **CONFIRMADO VIA GetComputerName**.
- Arquivo Erros.txt em Append: **CONFIRMADO POR ANÁLISE CORRELATA**.
- SetProgrammerData e ErrDetails: **CONTRATOS RESOLVIDOS**.
- Configuração MAPI e chamada MAPISendMail: **CONFIRMADAS ESTATICAMENTE**.
- Semântica completa dos índices cmdAcao_Click: **PENDENTE**.
- Runtime, MAPI real, impressora e recompilação: **NÃO TESTADOS**.

## 11. Próxima etapa

REV30-H: integrar os módulos recuperados em projeto VB6 reconstruído, preservando os nomes reais de controles e separando código comprovado de stubs. Antes de qualquer execução, criar testes isolados para Registro e arquivo de log, sem usar credenciais ou banco de produção.
