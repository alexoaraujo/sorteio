# REV32-W — stride da tabela de controles e índices nominais

**Branch:** `decompiler`  
**Base:** `2ca7981eae963ece058964211b23daef3bdf3a4f` (REV32-V)  
**Binário:** `AlteraConfig.exe`, blob `4d85f6841e39be69c224c310b01ce9cf9d3063e3`, PE32 x86, ImageBase `0x00400000`.  
**Preservação:** nenhum artefato original ou `modPersistencia.bas` foi alterado.

## 1. Correção e decodificação estrutural

REV32-V identificou os ponteiros de nome e o descritor comum dos OptionButtons, mas ainda não havia fechado o stride. A releitura sequencial da região `00402DF8–004031E8` mostra:

- `ObjectInfo(frmConfigura) +0x34 = 00402DF8`;
- `00402DF8` contém um pequeno cabeçalho/ponteiro inicial;
- primeira entrada de controle em `00402E08`;
- cada entrada ocupa `0x28` bytes (10 dwords);
- `ObjectInfo +0x58 = 0x19`, compatível com 25 entradas;
- 25 entradas de `00402E08` até `004031B8`, inclusive.

A fórmula dos endereços é:

```text
entry(i) = 00402E08 + i * 0x28
entry(24) = 004031B8
```

A correspondência entre o número de entradas e o campo `0x19` é estruturalmente forte. O significado nominal do campo `+0x58` como contador deve continuar classificado como inferência ABI, até haver documentação do layout ou confirmação de outra classe.

## 2. Layout de entrada observado

Cada entrada de 0x28 bytes apresenta dez dwords:

| Deslocamento | Conteúdo observado | Interpretação segura |
|---:|---|---|
| `+0x00` | ponteiro para descritor/tipo | ponteiro de metadados |
| `+0x04` | valores compostos como `0x00030002` | campo codificado, sem decomposição semântica conclusiva |
| `+0x08` | zero ou valor composto | campo auxiliar |
| `+0x0C` | zero ou pequeno valor | campo auxiliar |
| `+0x10` | ponteiro para estrutura auxiliar | ponteiro |
| `+0x14` | valores como `0x001F12E0` | ponteiro/identificador de metadados, sem contrato fechado |
| `+0x18` | ponteiro para nome ANSI | confirmado por dereferência |
| `+0x1C` | valor composto relacionado ao registro | campo codificado |
| `+0x20` | valor/ponteiro auxiliar | não resolvido |
| `+0x24` | valor pequeno ou ponteiro | não resolvido |

Não atribuir semântica de índice de accessor aos valores codificados apenas por coincidência numérica. Os nomes são recuperáveis por dereferência do campo `+0x18`.

## 3. Entradas dos OptionButtons

A aritmética da tabela produz:

| Controle | VA da entrada | Índice zero-based | Campo +0x00 | Campo +0x04 | Nome |
|---|---:|---:|---:|---:|---|
| `optLoto` | `00402F98` | 10 | `00403F88` | `0x00030002` | ponteiro `00403F98` |
| `optLotoMania` | `00403038` | 14 | `00403F88` | `0x00030001` | ponteiro `00403FD0` |

Ambos apontam ao descritor em `00403F88`, previamente identificado como tipo comum de OptionButton. A dereferência das strings retorna os nomes `optLoto` e `optLotoMania`.

A distância entre as entradas é `0xA0`, correspondente a quatro strides de `0x28`. Isso confirma a posição relativa dentro da tabela.

## 4. Relação com os accessors +0x300/+0x304

Não existe uma equivalência demonstrada entre:
- índice de entrada na tabela de controles;
- identificador codificado em `+0x04`;
- posição de accessor na interface COM do formulário.

Os valores `0x00030002` e `0x00030001` não são, por si só, prova de que os slots `+0x300` e `+0x304` correspondam a esses controles. A numeração parece relacionada a metadados internos, mas sua codificação ainda não foi resolvida.

Estado mantido:
- `+0x300 → optLotoMania`: inferência de alta confiança pelo fluxo que consulta `Value` e escolhe o perfil, mas sem ligação nominal de slot provada;
- `+0x304 → optLoto`: inferência, sem call-site nominal;
- índices 10 e 14 na tabela: confirmados pela fórmula do stride e pelos nomes dereferenciados.

## 5. Revisão da inicialização COM

O fluxo de `Form_Load` documentado em REV32-T/V permanece:
1. testar o global `0040E3CC`;
2. se nulo, instanciar via runtime com descriptor `00404534`;
3. obter objeto auxiliar por slot `+0x14`;
4. consultar slots `+0xB8`, `+0xC0`, `+0xC8` e compor Caption.

A decodificação da tabela de controles não resolve o descriptor de classe nem os contratos desses slots. Nenhum nome de coclasse deve ser atribuído por proximidade de GUID/string.

## 6. Matriz de evidência

| Achado | Estado |
|---|---|
| Cabeçalho da tabela em `00402DF8` | Confirmado |
| Primeira entrada em `00402E08` | Confirmado |
| Stride `0x28` | Confirmado pela repetição de campos e nomes |
| 25 entradas até `004031B8` | Confirmado pela enumeração; relação com `0x19` é inferência forte |
| `optLoto` na entrada 10 | Confirmado |
| `optLotoMania` na entrada 14 | Confirmado |
| Ambos compartilham descritor em `00403F88` | Confirmado |
| Semântica integral dos dez campos | Pendente |
| Associação nominal de `+0x300/+0x304` | Pendente |
| Coclass e contratos COM de `0040E3CC` | Pendente |

## 7. Próximo marco — REV32-X

1. Mapear os campos `+0x04`, `+0x08`, `+0x0C`, `+0x10`, `+0x14`, `+0x1C`, `+0x20` e `+0x24` comparando entradas de mesma classe (OptionButton, TextBox, Label, Frame e CommandButton).
2. Correlacionar os identificadores codificados e ponteiros auxiliares com os call-sites de accessor, sem assumir que os índices da tabela sejam slots COM.
3. Reabrir o descriptor `00404534` e as instruções COM de `Form_Load`, distinguindo ponteiro de interface, HRESULT, parâmetro de saída e método chamado.
4. Continuar a reconstrução dos procedimentos/eventos restantes, preservando `modPersistencia.bas`.
