# REV32-N — cadeia de ObjectInfo e contratos de inicialização/persistência

Data: 2026-12-17  
Branch: decompiler  
Binário primário: decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/AlteraConfig.exe  
Blob SHA-1 Git: 4d85f6841e39be69c224c310b01ce9cf9d3063e3

## 1. Escopo e método

Este marco continua REV32-M em duas frentes: (1) seguir os ponteiros dos três ObjectInfo, distinguindo registros de metadados de possíveis tabelas de dispatch; (2) revalidar no listing os contratos de Form_Load, cmdOk_Click e RecuperaRegistro.

Arquivos relidos na branch decompiler:
- frmConfigura.frm — blob e65476180c7f320999b7c5a81c7363555dad4e5c;
- modVBGuard.bas — blob 862d056714fb7763a702cd33d4c6be1be7e79b4a;
- frmVBGuard.frm — blob 956c78b07974fe5f0e9faf6148a45c2225641834;
- Project.vbp — blob 1edd3935a3a442cb3a3f575dd63c378fe303012c;
- VB6_METADATA.json — blob f71b45955b68c32209b996fd480a0b328f66fdd7.

O executável foi decodificado do blob Git; tamanho conferido: 65.536 bytes. Endereços VA usam ImageBase 00400000.

## 2. Cadeia estática de ObjectInfo

### 2.1 Relações diretas observadas

| Objeto | ObjectInfo | Campo | Valor |
|---|---:|---:|---:|
| frmConfigura | 00402D80 | +0x0C | 00406F94 |
| frmConfigura | 00402D80 | +0x18 | 00403CE8 |
| frmConfigura | 00402D80 | +0x1C | 0040E008 |
| frmVBGuard | 004026E0 | +0x0C | 00406FD4 |
| frmVBGuard | 004026E0 | +0x18 | 00403D48 |
| frmVBGuard | 004026E0 | +0x1C | 0040E04C |
| modVBGuard | 004022A8 | +0x18 | 00403D18 |
| modVBGuard | 004022A8 | +0x1C | 0040E01C |
| modVBGuard | 004022A8 | +0x24/+0x34 | 004022E0 |

Os endereços e valores são transcrições diretas dos DWORDs do PE.

### 2.2 Estrutura 00406F94 (referenciada por frmConfigura)

DWORDs iniciais:
- +0x00 = 00000000
- +0x04 = 00402D80
- +0x08 = FFFFFFFF
- +0x0C = 00000000
- +0x10 = 0000000B
- +0x14 = 00000000
- +0x18 = 00406EE0
- +0x20 = 00406F68
- +0x24/+0x28 = 00406EB4

O ponteiro +0x04 retorna ao ObjectInfo de frmConfigura. Os demais campos incluem valores escalares e referências para outras estruturas da imagem.

### 2.3 Estrutura 00406FD4 (referenciada por frmVBGuard)

DWORDs iniciais:
- +0x00 = 00000000
- +0x04 = 004026E0
- +0x08 = FFFFFFFF
- +0x0C = 00000000
- +0x10 = 00000035
- +0x14 = 00000003
- +0x18 = 00407014
- +0x20 = 00407104
- +0x24 = 00406EB4
- +0x28 = 00406EC8

Também há retorno ao ObjectInfo do formulário em +0x04 e referências a estruturas auxiliares. Não foi encontrada uma sequência que possa ser identificada com segurança como a tabela de funções do slot +0x704.

### 2.4 Região 004022E0 de modVBGuard

A sequência começa com:
- 004022E0 = 000001F2
- 004022E4 = 00000007
- 004022E8 = 004051E0
- 004022EC = 00000007
- 004022F0 = 00405194
- 004022F4 = 00000007
- 004022F8 = 00405148
- 004022FC = 00000007

Continua com referências decrescentes até 00404E20, intercaladas por valores pequenos, predominantemente 7. A forma é compatível com registros/descritores de metadados, mas não permite classificá-los como tabela de eventos, propriedades ou vtable sem validar o formato e os consumidores. Os endereços 00404E20–004051E0 não são, por si, destinos de código confirmados.

### 2.5 Outros registros

Os ObjectInfo em 00402D80 e 004026E0 contêm sequências heterogêneas de ponteiros, contadores, flags e descritores. Em frmConfigura, por exemplo, 00402DF8 e 00402DFC apontam para 00403E68 e 00403E78; 00402E00 contém 00120040; 00402E08 aponta para 00403E88. Em frmVBGuard, o bloco a partir de 00402700 também apresenta campos mistos e referências a metadados de controles.

Não são listas planas de funções.

### 2.6 Conclusão sobre +0x704

A análise estática percorreu ObjectInfo, as estruturas auxiliares 00406F94 e 00406FD4, a região de registros 004022E0 e referências a estruturas de controles/propriedades. Nenhuma foi identificada, com prova suficiente, como a tabela-base dos quatro call sites [base+0x704].

**Conclusão:** a hipótese estática está delimitada, mas não resolvida. A prova decisiva continua sendo dinâmica: capturar o objeto-base no momento da chamada, o ponteiro de tabela/dispatch aplicável e o DWORD efetivamente lido em +0x704. Não atribuir nome ou assinatura ao membro.

## 3. Form_Load — cadeia de inicialização

Procedimento: Private Sub Form_Load(), início VA 00408430.

### 3.1 Ordem observada

1. Configura o tratamento de erro VB por __vbaOnError.
2. Verifica a referência global em 0040E3CC; se nula, chama __vbaNew2 para inicialização e conserva a referência para uso local.
3. Obtém uma referência de objeto pelo dispatch +0x14.
4. Consulta propriedades por dispatches +0xB8, +0xC0 e +0xC8. Cada chamada é seguida por fnclex, teste de EAX e __vbaHresultCheckObj no ramo de falha.
5. Concatena texto fixo e valores convertidos de 16 bits por __vbaStrI2 para montar o Caption.
6. Atribui o Caption ao formulário pelo dispatch +0x54, com verificação de HRESULT.
7. Libera temporários string e referências de objetos.
8. Executa call [edx+0x704] em 004088F2, passando também arg_8 como argumento.
9. No caminho de erro, constrói os contextos Form_Load e frmConfigura, chama 0040B5D0 em 00408928 e trata os retornos 3, 4 e 5.

### 3.2 Limites de nomeação

Os slots +0x14, +0xB8, +0xC0, +0xC8 e +0x54 são offsets confirmados de chamadas/dispatches. Ainda não foram associados, todos, a nomes formais de propriedades ou a uma interface COM identificada. A mesma cautela vale para +0x704.

## 4. cmdOk_Click — contrato de gravação

Procedimento: Private Sub cmdOk_Click(), início VA 004071F0.

### 4.1 Conexao

Os cinco sites estáticos usam a seção Conexao:

| VA | Chave | Origem observada |
|---|---|---|
| 00407A30 | Nm_Server | valor string preparado antes da chamada |
| 00407ADB | Nm_Database | valor string preparado antes da chamada |
| 00407B0F | User | campo do objeto +0x3C |
| 00407B31 | Password | campo do objeto +0x40 |
| 00407B53 | StrConexao | campo do objeto +0x44 |

O AppName é mantido em var_24. RecuperaRegistro confirma seleção do perfil LOTO/LOTOMANIA. Defaults sensíveis e valores de conexão não são reproduzidos.

### 4.2 META.INI — ramos alternativos

O código contém dois blocos mutuamente exclusivos de quatro gravações cada, na seção LOTO do arquivo META.INI:

| Ramo | Chave | Valor |
|---|---|---|
| A | Cd_Cliente | valor obtido/calculado no ramo |
| A | Cliente | constante do produto |
| A | CopyRight | constante de copyright |
| A | Sistema | constante de identificação |
| B | Cd_Cliente | valor obtido/calculado no ramo |
| B | Cliente | constante do fornecedor |
| B | CopyRight | constante de copyright |
| B | Sistema | constante de identificação |

Sites do ramo A: 00407C8A, 00407CB4, 00407CD5, 00407CF6.  
Sites do ramo B: 00407D2B, 00407D55, 00407D76, 00407D97.

Há oito sites no binário, mas apenas quatro são executados em uma execução normal desse bloco. Os valores textuais constantes foram classificados sem copiá-los para a reconstrução de persistência.

### 4.3 EMail

| VA | Seção | Chave |
|---|---|---|
| 00407E30 | EMail | FromName |
| 00407EDB | EMail | FromAddress |
| 00407F86 | EMail | RemoteHost |
| 00408031 | EMail | HTM |
| 004080DC | EMail | TXT |

As origens são os controles correspondentes do formulário. O controle TXT é o TextBox declarado como txt no formulário, não um controle chamado txtTXT.

### 4.4 Contagem e tratamento

- 18 sites estáticos de rtcSaveSetting: 5 Conexao + 8 META.INI (dois ramos) + 5 EMail.
- Caminho normal: 14 gravações: 5 Conexao + 4 META.INI + 5 EMail.
- São chamadas reais do runtime VB6, não wrappers reconstruídos por conveniência.
- O caminho de erro usa 0040B5D0 com contexto cmdOk_Click / frmConfigura. Os códigos 3, 4 e 5 correspondem a encerrar, tentar novamente e ignorar, conforme a UI de frmVBGuard mapeada em REV32-I.

## 5. RecuperaRegistro — contrato de leitura

O corpo está no listing como Proc_0_5_408BA0(), VA inicial 00408BA0. A identificação funcional como RecuperaRegistro tem alta confiança: o bloco de erro passa literalmente RecuperaRegistro e frmConfigura a 0040B5D0.

### 5.1 Seleção do perfil

O procedimento escolhe AppName LOTO ou LOTOMANIA conforme o estado do controle de opção. Conexao e EMail são lidas sob esse AppName. A leitura de Cd_Cliente, porém, usa explicitamente META.INI, seção LOTO.

### 5.2 Conexao

| VA | Chave | Destino no objeto |
|---|---|---|
| 00408D83 | Nm_Server | +0x34 |
| 00408E03 | Nm_Database | +0x38 |
| 00408EF6 | User | +0x3C |
| 00409006 | Password | +0x40 |
| 004090A3 | StrConexao | +0x44 |

Cada retorno de rtcGetSetting é copiado como string para o campo indicado. A sequência de leitura corresponde à ordem acima.

### 5.3 Normalização/CRIPTO da conexão

Após ler StrConexao, o procedimento executa rotinas de análise/normalização e injeta os campos de usuário e senha no estado do formulário. O listing mostra chamadas de runtime para comparação, uppercase e extração de caracteres, além de conversões e setters de controles. A implementação dos casos de borda do parser permanece sob REV32-D/E/F; não simplificar isso para uma substituição textual única.

### 5.4 EMail

| VA | Chave | Getter/controle |
|---|---|---|
| 00409E57 | FromName | getter +0x320 / txtEMailFromName |
| 00409F49 | FromAddress | getter +0x31C / txtEMailFromAddress |
| 0040A03B | RemoteHost | getter +0x324 / txtEMailRemoteHost |
| 0040A12D | HTM | getter +0x308 / txtHTM |
| 0040A21F | TXT | getter +0x30C / controle txt |

O retorno de cada rtcGetSetting é aplicado ao controle por setter Text em +0xA4, com tratamento de HRESULT.

### 5.5 META.INI / Cd_Cliente

Em 0040A2F2, lê Cd_Cliente de META.INI, seção LOTO. O retorno string passa por __vbaI2Str; o valor de 16 bits é armazenado em arg_8+0x58 na instrução 0040A30D. O bloco de erro constrói RecuperaRegistro e frmConfigura, chama 0040B5D0 em 0040A34A e interpreta os retornos 3/4/5.

## 6. Matriz consolidada leitura × gravação

| Armazenamento | Chave | cmdOk_Click grava | RecuperaRegistro lê | Estado |
|---|---|---:|---:|---|
| Conexao | Nm_Server | Sim | Sim | correspondência confirmada |
| Conexao | Nm_Database | Sim | Sim | correspondência confirmada |
| Conexao | User | Sim | Sim | correspondência confirmada |
| Conexao | Password | Sim | Sim | correspondência confirmada |
| Conexao | StrConexao | Sim | Sim | correspondência confirmada |
| EMail | FromName | Sim | Sim | correspondência confirmada |
| EMail | FromAddress | Sim | Sim | correspondência confirmada |
| EMail | RemoteHost | Sim | Sim | correspondência confirmada |
| EMail | HTM | Sim | Sim | correspondência confirmada |
| EMail | TXT | Sim | Sim | correspondência confirmada |
| META.INI / LOTO | Cd_Cliente | Sim, ambos os ramos | Sim | correspondência confirmada |
| META.INI / LOTO | Cliente | Sim | Não identificado neste procedimento | só escrita aqui |
| META.INI / LOTO | CopyRight | Sim | Não identificado neste procedimento | só escrita aqui |
| META.INI / LOTO | Sistema | Sim | Não identificado neste procedimento | só escrita aqui |

A matriz descreve somente os procedimentos auditados. “Não identificado neste procedimento” não significa que a chave nunca seja lida em outro ponto do programa.

## 7. Estados epistemológicos

### Confirmado por bytes/listing
- Endereços e valores DWORD das relações ObjectInfo descritas.
- Quatro call sites +0x704 confirmados em REV32-L.
- Sequência de dispatches de Form_Load e atribuição do Caption em +0x54.
- Sites e chaves de rtcSaveSetting em cmdOk_Click.
- Sites e chaves de rtcGetSetting em RecuperaRegistro.
- Conversão de Cd_Cliente para I2 e armazenamento em +0x58.
- Contextos de erro passados a 0040B5D0.

### Inferido com alta confiança
- Proc_0_5_408BA0 é funcionalmente RecuperaRegistro, pela operação de leitura e pelo literal de contexto no caminho de erro.
- Os blocos associados aos ObjectInfo são metadados heterogêneos do modelo de objetos VB6.

### Pendente
- Semântica formal de todos os campos dos descritores auxiliares.
- Identidade da tabela usada por +0x704, destino e assinatura.
- Mapeamento nominal completo dos slots +0x14/+0xB8/+0xC0/+0xC8/+0x54.
- Equivalência integral do parser de conexão e dos tipos/conversões de todos os argumentos do runtime.
- Prova dinâmica da ordem/resultado dos dispatches em execução real.

## 8. Impacto e decisão sobre modPersistencia.bas

modPersistencia.bas **não foi alterado**.

A matriz estática de persistência está substancialmente fechada para Conexao e EMail e para leitura/gravação de Cd_Cliente. Ainda não se declara equivalência executável do módulo reconstruído: é necessário preservar seleção de perfil, ordem das operações, coerção I2, parser e tratamento de erros.

## 9. Próxima etapa — REV32-O

1. Criar mapa de argumentos por pilha para cada rtcSaveSetting e rtcGetSetting, incluindo tipos Variant/String/I2 e valores de origem, sem expor defaults sensíveis.
2. Seguir os descritores 00404E20–004051E0 até seus consumidores, comparando-os com o mapa de procedimentos e eventos dos formulários.
3. Identificar nomes formais de propriedades/controles a partir dos registros de metadados, sem assumir que offsets de dispatch sejam nomes de propriedades.
4. Preparar plano de captura runtime para +0x704: objeto-base, DWORD de dispatch e destino.
5. Só após fechar a equivalência de persistência, revisar modPersistencia.bas.
