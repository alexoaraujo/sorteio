# REV32-O — ABI de persistência e referências aos descritores 00404E20–004051E0

Data: 2026-12-17  
Branch: decompiler  
Binário: AlteraConfig.exe — blob Git 4d85f6841e39be69c224c310b01ce9cf9d3063e3 (65.536 bytes)

## 1. Objetivo

Aprofundar o mapa de argumentos de rtcSaveSetting/rtcGetSetting e seguir as referências estáticas à faixa 00404E20–004051E0. O módulo reconstruído modPersistencia.bas permanece sem alterações.

## 2. Contrato de pilha das chamadas de persistência

### 2.1 rtcSaveSetting

Nos sites examinados, o código prepara quatro argumentos com push nesta ordem:
1. valor/Setting;
2. chave/Key;
3. seção/Section;
4. AppName.

Exemplo em 00407A21–00407A30:
- push var_28;
- push literal "Nm_Server";
- push literal "Conexao";
- push var_24;
- call [00401004] (rtcSaveSetting).

Em x86, no ponto de entrada da rotina, a ordem lógica dos argumentos é o inverso da sequência de push:
- argumento 1: AppName (var_24);
- argumento 2: Section ("Conexao");
- argumento 3: Key ("Nm_Server");
- argumento 4: Setting (var_28).

Este padrão repete-se nos cinco sites Conexao e nos cinco sites EMail. Nos sites META.INI, o arquivo é o argumento AppName, a seção é "LOTO", a chave é uma das quatro chaves de metadados e o último argumento é o valor calculado ou constante.

### 2.2 Origens de Setting

| Chave | Evidência do último argumento antes da chamada | Estado |
|---|---|---|
| Nm_Server | var_28, string preparada imediatamente antes | origem indireta; conteúdo sensível omitido |
| Nm_Database | var_28, string preparada imediatamente antes | origem indireta; conteúdo sensível omitido |
| User | [arg_8+0x3C] | DWORD carregado diretamente do campo do objeto |
| Password | [arg_8+0x40] | DWORD carregado diretamente do campo do objeto |
| StrConexao | [arg_8+0x44] | DWORD carregado diretamente do campo do objeto |
| FromName | valor preparado antes do push | string do controle |
| FromAddress | valor preparado antes do push | string do controle |
| RemoteHost | valor preparado antes do push | string do controle |
| HTM | valor preparado antes do push | string do controle |
| TXT | valor preparado antes do push | string do controle |
| Cd_Cliente | valor preparado no ramo META | conversão/tipo final deve ser fechada |
| Cliente/CopyRight/Sistema | literais de string | constantes de metadados |

Os ponteiros de string/valores em var_28 e os campos do objeto não devem ser automaticamente declarados como tipos de parâmetro da API. O listing comprova os DWORDs empilhados e os caminhos de preparação; a declaração interna exata esperada pelo helper de runtime requer protótipo documentado ou validação dinâmica.

### 2.3 rtcGetSetting

As chamadas empilham:
1. Key;
2. Section;
3. AppName;
4. call rtcGetSetting.

A ordem lógica na entrada da rotina é:
- argumento 1: AppName;
- argumento 2: Section;
- argumento 3: Key.

Exemplo em 00408D75–00408D83:
- push "Nm_Server";
- push "Conexao";
- push var_2C;
- call [00401188] (rtcGetSetting).

A chamada retorna em EAX; em seguida o código move EAX para EDX e chama __vbaStrMove para colocar o retorno no temporário string local. O padrão repete-se para Nm_Database, User, Password e StrConexao.

Para Cd_Cliente, a sequência é:
- push "Cd_Cliente";
- push "LOTO";
- push "META.INI";
- call rtcGetSetting em 0040A2F2;
- retorno em EAX, transferido para temporário string por __vbaStrMove.

### 2.4 Limite de tipagem

Confirmado: ordem de push, literais de seção/chave, variável de AppName, origem imediata do argumento Setting nos sites listados, destino EAX e cópia para temporário string no caminho GetSetting.

Ainda pendente: protótipo C/ABI formal dos helpers do runtime, coerções Variant/BSTR em todos os caminhos, semântica de default omitido em GetSetting e tipo final do argumento Setting em cada chamada. Não se deve substituir isso por uma assinatura inventada.

## 3. Referências à faixa 00404E20–004051E0

Foi feita varredura de DWORDs alinhados e não alinhados no PE, filtrando referências que apontam para endereços múltiplos de quatro entre 00404E20 e 004051E0.

### 3.1 Resultado

Foram encontradas 54 ocorrências no intervalo de imagem considerado. A maior parte pertence à região de registros em 004022E0–00402350, que contém uma sequência ordenada de endereços e valores pequenos, predominantemente 7. A estrutura tem 14 referências principais nessa sequência, começando em 004051E0 e descendo até 00404E20, intercaladas por valores 7; a última entrada observada é seguida por valor 6 e pelo endereço 00404948.

As referências restantes são internas à própria faixa 00404E20–004051E0: endereços adjacentes apontam para registros/string descriptors próximos, inclusive ponteiros para nomes textuais.

### 3.2 Nomes de controles/textos observados

Na região associada aos registros aparecem cadeias ASCII legíveis, entre elas:
- Logon
- Logoff
- Mail
- Next
- Attachments
- Address
- Name

Essas strings estão próximas a estruturas que se referenciam mutuamente. A proximidade e os ponteiros são evidência de metadados de controles/propriedades; não provam que os nomes sejam eventos, nomes de métodos ou destinos dos quatro dispatches +0x704.

### 3.3 Código auxiliar próximo aos registros

Foram observadas sequências de bytes em torno de endereços da faixa contendo instruções que incluem saltos condicionais/indiretos e chamadas a um helper em 00401B40, com o endereço do registro passado como argumento. Um padrão recorrente inclui:
- bytes 00 0B C0 74 02 FF E0;
- push do endereço do registro;
- mov eax, 00401B40;
- call eax.

Isso sugere que os registros são consumidos por stubs/rotinas auxiliares comuns. Sem desmontagem semântica completa do helper 00401B40 e sem seguir todos os seus parâmetros, não classifico os registros como descriptors de evento, propriedades ou métodos. A conclusão segura é que existe uma família de registros referenciada por uma tabela e consumida por código auxiliar.

### 3.4 Relação com +0x704

Nenhum dos 54 xrefs é uma referência direta que prove que um destino de função da tabela de +0x704 está armazenado nesses registros. A região é relevante para a arquitetura de metadados do projeto, mas não resolve o dispatch +0x704.

## 4. Plano de captura dinâmica do slot +0x704

Para fechar o destino em runtime, a captura precisa ocorrer em cada call site:

| Call site | Procedimento | Registrador base | Instrução |
|---|---|---|---|
| 004088F2 | Form_Load | EDX | call dword ptr [EDX+704h] |
| 0040ABAB | optLoto_Click | EAX | call dword ptr [EAX+704h] |
| 0040AEAB | optLotoMania_Click | EAX | call dword ptr [EAX+704h] |
| 0040D299 | frmVBGuard.cmdAcao_Click | EAX | call dword ptr [EAX+704h] |

Em cada breakpoint, registrar:
1. valor do registrador base imediatamente antes da instrução;
2. DWORD em [base+0x704];
3. DWORD em [base] e primeiros DWORDs adjacentes para identificar se base aponta para interface/vtable ou estrutura de objeto;
4. destino resolvido do call;
5. primeiros bytes do destino e convenção de retorno;
6. argumentos efetivos em pilha e registradores;
7. call stack e identidade do objeto/formulário;
8. repetição da captura nos quatro call sites.

Não executar a chamada manualmente nem escrever no processo. Captura somente de leitura. Os resultados precisam ser comparados entre os call sites antes de afirmar se o slot representa um mesmo membro/interface.

## 5. Estado epistemológico

### Confirmado
- Ordem de push nos sites rtcSaveSetting e rtcGetSetting examinados.
- Literais de AppName/Section/Key nos sites examinados.
- Uso de var_24/var_2C como variável de AppName.
- Retorno rtcGetSetting em EAX e cópia para temporário string via __vbaStrMove.
- 54 referências estáticas alinhadas/não alinhadas a endereços da faixa 00404E20–004051E0, com maior concentração na tabela em 004022E0.
- Presença de nomes textuais e registros adjacentes nessa faixa.
- Call sites +0x704 e registradores-base, conforme REV32-L.

### Inferido
- A sequência em 004022E0 funciona como tabela de referências a registros de metadados.
- O código próximo à faixa contém stubs/auxiliares comuns que consomem registros por endereço.

### Pendente
- Protótipos formais dos helpers de persistência e coerções Variant/BSTR completas.
- Semântica dos registros e do helper 00401B40.
- Identidade e finalidade dos nomes Logon/Logoff/Mail/Next/Attachments/Address/Name no modelo de objetos.
- Destino, assinatura e identidade do membro chamado por +0x704.

## 6. Decisão sobre modPersistencia.bas

modPersistencia.bas continua preservado, sem alterações. Este marco melhora a descrição da pilha, mas não fecha ainda as coerções de runtime nem a equivalência de erros/valores default.

## 7. Próximo marco — REV32-P

1. Desmontar 00401B40 e os stubs de 00404E20–004051E0, seguindo argumentos e resultados.
2. Correlacionar os nomes textuais com os descriptors de controles de frmVBGuard/frmConfigura e os eventos declarados no listing.
3. Extrair o grafo completo de origem dos valores em var_28 nos dois primeiros SaveSetting de Conexao.
4. Fechar a conversão de Cd_Cliente e os valores META de cada ramo sem copiar defaults sensíveis.
5. Só após fechar a equivalência de persistência, considerar atualizar modPersistencia.bas.
