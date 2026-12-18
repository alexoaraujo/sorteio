# AUD-07 — SQLOLEDB: CICLO DE VIDA DOS REGISTROS E PERSISTÊNCIA INI

Data: 18/12/2026  
Branch: `decompiler`  
Base técnica: artefato REV32-BQ, run `50333321646`  
DLL: SHA-256 `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`

## 1. Conclusão principal

A revisão direta dos pseudocódigos corrigiu e aprofundou a interpretação preliminar do AUD-06:

- `FUN_753cf661` é um wrapper de leitura de perfil INI: chama `GetPrivateProfileStringW` ou, no caminho de conversão, `GetPrivateProfileStringA`.
- `FUN_753cf7a7` é um wrapper de escrita de perfil INI: chama `WritePrivateProfileStringW` ou `WritePrivateProfileStringA`.
- `FUN_753cfa1f` move/substitui o arquivo: usa `MoveFileExW` com flags `3`; no caminho alternativo faz `CopyFileA` seguido de `DeleteFileA`.
- `FUN_753b01a4` lê propriedades da seção `SQLOLEDB` de um arquivo indicado pelo chamador.
- `FUN_753b033f` prepara um arquivo temporário, grava valores de propriedades na seção `SQLOLEDB` e substitui o arquivo de destino.

Portanto, este caminho implementa importação/exportação de propriedades por arquivo de perfil/INI. Não há, nesses pseudocódigos, evidência de gravação dessas propriedades no Registro do Windows. Outras rotinas da DLL podem usar o Registro, mas isso precisa ser demonstrado separadamente.

## 2. Caminho de leitura — FUN_753b01a4

Sequência observada:

1. Chama `FUN_753b02ca(path, ..., -0x80000000)` para validar/preparar o arquivo de destino em modo de abertura compatível com leitura.
2. Percorre uma lista de propriedades mapeadas pela tabela interna.
3. Para cada propriedade, chama `FUN_753cf661(L"SQLOLEDB", propertyName, L"##SpecialDefault##", buffer, 1000, path)`.
4. O wrapper usa `GetPrivateProfileStringW(section, key, default, buffer, size, file)` quando `DAT_753e2480 == 0`.
5. Se o modo de conversão estiver ativo, converte os argumentos para ANSI, chama `GetPrivateProfileStringA` e converte o resultado de volta para UTF-16.
6. Se o valor for diferente do marcador `##SpecialDefault##`, o valor é aplicado ao registro interno por `FUN_753b04d7`, com tratamento especial para uma propriedade booleana de ID 11.

A seção usada pelo código é literalmente `SQLOLEDB`. O nome da chave é obtido da tabela interna iniciada em `Server`, com stride `0x14`.

## 3. Caminho de escrita — FUN_753b033f

Sequência observada:

1. Inicializa contexto e chama `FUN_7537fc14` para montar os registros atuais de propriedades.
2. Chama `FUN_753b02ca(path, ..., 0x40000000)` para preparar/criar o arquivo-alvo.
3. Cria um nome temporário com `_wtempnam`.
4. Usa `FUN_753cf998` para preparar/copiar o arquivo de destino para o temporário; se o destino não existir (erro 2), o fluxo também permite continuar.
5. Percorre uma tabela de propriedades, consultando flags e selecionando valor textual, valor nulo ou caso especial.
6. Para cada chave selecionada, chama `FUN_753cf7a7(L"SQLOLEDB", propertyName, value, tempPath)`.
7. Após a gravação, chama `FUN_753cfa1f(tempPath, targetPath, 3)` para substituir o destino.
8. Em caso de falha, retorna `0x80004005`; se o temporário foi criado, chama `FUN_753cfaad` para removê-lo.

A substituição é feita por wrapper compatível com Unicode/ANSI. No caminho Unicode, `MoveFileExW` recebe flags `3`; no caminho alternativo, a implementação usa cópia seguida de exclusão. Não classificar o caminho alternativo como operação atômica.

## 4. Wrappers e contratos de arquivo

| Função | API nativa observada | Papel |
|---|---|---|
| `FUN_753b02ca` | `CreateFileW/A` | Valida/cria/abre arquivo com acesso e disposição conforme parâmetro |
| `FUN_753cf661` | `GetPrivateProfileStringW/A` | Lê seção/chave/valor de arquivo de perfil |
| `FUN_753cf7a7` | `WritePrivateProfileStringW/A` | Grava seção/chave/valor em arquivo de perfil |
| `FUN_753cfa1f` | `MoveFileExW` ou `CopyFileA` + `DeleteFileA` | Substitui/move arquivo |
| `FUN_753cfaad` | `DeleteFileW/A` | Remove arquivo temporário |
| `FUN_753cf384` | `_wfullpath` ou `_fullpath` | Normaliza caminho |

A seleção entre caminhos W e A depende de `DAT_753e2480`; o caminho A realiza conversões explícitas via `FUN_753cf4c8` e libera buffers temporários.

## 5. Ciclo dos registros e flags — observações confirmadas

### 5.1 Inicialização e preenchimento

`FUN_7537fc14` zera um bloco de tamanho `0x2b08` e popula posições fixas por meio de chamadas a `FUN_7537fe8b`. Também interpreta a string de conexão via `FUN_7537ff6b`.

`FUN_7537fe8b`:

- Consulta descritor de tipo da propriedade.
- Converte tipos inteiros para texto decimal.
- Copia valores textuais para o registro.
- Converte uma propriedade booleana para uma das duas strings constantes.
- Marca bit `0x01` no byte de flags do registro.
- Marca `0x20` ou `0x02` conforme o bit baixo do byte de flags no descritor da propriedade.

### 5.2 Aplicação de propriedades à estrutura OLE DB

`FUN_753b0106` percorre dez registros de stride `0x20c`. Quando o bit `0x10` está presente, localiza a propriedade OLE DB de destino por meio de duas tabelas de mapeamento. Para o índice 9, há tratamento especial que fornece `SSPI` se o bit `0x20` não estiver marcado. Para os demais, copia o valor textual quando não vazio e quando a flag `0x20` não suprime a aplicação.

Isso sugere uma separação entre flags de presença/seleção e flags de política/default, mas o significado global de cada bit ainda depende do produtor de todos os registros e dos descritores. Não declarar um contrato universal de precedência sem examinar todos os caminhos de escrita.

### 5.3 Parser de string de conexão

`FUN_7537ff6b` reconhece nomes da tabela de 21 entradas e mapeia aliases aos IDs canônicos. Para o ID reconhecido, usa stride `0x20c`; quando o bit `0x02` está limpo, atualiza flags com `(*flags & 0xffdf) | 3`, copia até `0x104` WCHAR e termina a string.

O parser define comportamento local para essa operação, mas não resolve sozinho a precedência com valores carregados de descritores, defaults ou arquivos INI.

## 6. Chamadores e gating observados

- `FUN_7537fa55` chama `FUN_7537fc14` como parte de um fluxo de inicialização/configuração de objeto de conexão.
- `FUN_753b6698` chama `FUN_753b01a4` somente quando o campo de estado `*(this+8)` do objeto envolvente tem valor 1; caso contrário retorna `-0x7fffbffb`.
- `FUN_753b670a` chama `FUN_753b033f` sob o mesmo teste de estado.
- `FUN_753b033f` também chama `FUN_7537fc14` para serializar o estado atual antes da exportação.

A evidência disponível não identifica o nome público da interface ou o método COM correspondente aos wrappers 6698/670A. Essa identificação exige análise de vtable, xrefs e TypeLib.

## 7. Correção de interpretação e limites

O AUD-06 identificou corretamente as rotinas auxiliares, mas deixou a semântica de persistência em aberto. O readback deste marco resolve parte disso:

- Para este fluxo específico, a persistência observada é por arquivo INI/perfil, não por Registro.
- A chave de seção é `SQLOLEDB`.
- A leitura e a escrita passam por APIs de profile do Windows.
- A exportação usa arquivo temporário e substituição do arquivo-alvo.
- O tratamento ANSI/Unicode é controlado por uma variável global de modo.

Ainda não foi provado:
- qual arquivo de configuração o aplicativo cliente fornece;
- se o arquivo é DSN, arquivo privado, arquivo temporário de UI ou outro formato;
- quais métodos COM públicos expõem esses caminhos;
- a precedência completa entre connection string, descritores, defaults, arquivo e propriedades setadas pelo consumidor;
- se o Sorteio.exe/Gerencial.exe invocam esse caminho.

## 8. Próximo marco — REV32-BQ-R3

1. Examinar `FUN_753cf998`, `FUN_753b04d7`, `FUN_753b0106` e os descritores/tabelas em `DAT_753d7c04`, `DAT_753d7c78`.
2. Mapear todos os dez índices de `FUN_753b0106` para os IDs e nomes das propriedades OLE DB.
3. Rastrear os campos `+0x18`, `+0x20`, `+0x04` dos descritores e `+0x00`, `+0x02`, `+0x1c` dos registros para distinguir tipo, valor, presença e política.
4. Localizar interfaces/vtables e xrefs que chamam os wrappers 6698/670A.
5. Comparar o formato INI com os artefatos de configuração do Sorteio/Gerencial, sem assumir equivalência pelo nome `SQLOLEDB`.

## 9. Estado

| Item | Estado |
|---|---|
| Parser de connection string | Recuperado estaticamente |
| Tabela de 21 nomes e aliases | Recuperada |
| Leitura de propriedades INI | Confirmada |
| Escrita de propriedades INI | Confirmada |
| Substituição por arquivo temporário | Confirmada |
| Gravação no Registro por este fluxo | Não observada |
| Mapeamento dos dez registros | Parcial |
| Semântica global das flags | Parcial |
| Interface COM pública dos wrappers | Pendente |
| Uso efetivo por Sorteio/Gerencial | Pendente |
| Runtime/COM/SQL | Não executados |

Análise estática somente. Nenhum binário foi executado, nenhuma DLL foi carregada, nenhum Registro ou banco foi alterado.
