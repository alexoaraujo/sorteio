# REV32-Y — estruturas auxiliares e associação comprovada dos eventos OptionButton

**Branch:** `decompiler`  
**Base:** `eb7fc41f30edde3c6ce8a340e250231ef5688f1c` (REV32-X)  
**Binário:** `AlteraConfig.exe`, blob `4d85f6841e39be69c224c310b01ce9cf9d3063e3`.  
**Preservação:** nenhum artefato original e nenhum fonte reconstruído de persistência foi alterado.

## 1. Estruturas auxiliares apontadas pelo campo +0x10

O campo `+0x10` das entradas de controle aponta para estruturas individualizadas. Foram examinadas, entre outras:
- `optLoto` → `004035A0`;
- `optLotoMania` → `00403788`;
- `txtUsuario` → `00403604`;
- `txtSenha` → `0040367C`;
- `cmdOk` → `00403864`.

As estruturas examinadas compartilham um cabeçalho:
| Deslocamento | Valor observado | Interpretação segura |
|---:|---|---|
| `+0x00` | zero | campo inicial |
| `+0x04` | ponteiro para registro de controle | back-reference |
| `+0x08` | `00402D80` | ObjectInfo de frmConfigura |
| `+0x0C` | `00401D50` | ponteiro comum de rotina |
| `+0x10` | `00401D56` | ponteiro comum de rotina |
| `+0x14` | `00401D5C` | ponteiro comum de rotina |
| `+0x18` | ponteiro específico ou zero | campo candidato a callback/evento |
| `+0x1C` em diante | predominantemente zero | campos auxiliares |

A estrutura de `optLoto` tem `+0x04 = 00402F90`, que aponta para a região do registro de controle correspondente. A estrutura de `optLotoMania` tem `+0x04 = 00403030`. Ambas referenciam o mesmo ObjectInfo `00402D80`.

## 2. Prova do thunk de evento de optLoto

O campo `004035A0 + 0x18` contém `00403C6C`.

Bytes no endereço `00403C6C`:

```asm
81 6C 24 04 83 00 00 00    sub dword ptr [esp+4], 83h
E9 B7 6E 00 00             jmp 0040AB30
```

O destino do salto relativo é `0040AB30`, que corresponde ao procedimento `optLoto_Click` na listagem desassemblada. O thunk ajusta o argumento de pilha e encaminha a execução ao evento.

## 3. Prova do thunk de evento de optLotoMania

O campo `00403788 + 0x18` contém `00403C79`.

Bytes a partir de `00403C79`:

```asm
81 6C 24 04 93 00 00 00    sub dword ptr [esp+4], 93h
E9 AA 71 00 00             jmp 0040AE30
```

O destino do salto relativo é `0040AE30`, que corresponde ao procedimento `optLotoMania_Click` na listagem desassemblada.

A diferença entre os thunks inclui os ajustes de argumento (`0x83` e `0x93`), coerentes com dois contextos de controle distintos.

## 4. Conclusão sobre os controles

Agora está comprovado por cadeia de ponteiros e instruções:
- registro de controle `optLoto` → estrutura auxiliar `004035A0` → thunk `00403C6C` → `optLoto_Click` (`0040AB30`);
- registro de controle `optLotoMania` → estrutura auxiliar `00403788` → thunk `00403C79` → `optLotoMania_Click` (`0040AE30`).

Isso não depende da ordem do arquivo .frm. É associação nominal baseada em metadados PE e fluxo de execução.

## 5. Limite: accessors +0x300/+0x304

A prova dos thunks identifica os eventos Click, mas não identifica diretamente os objetos retornados pelos getters de slots `+0x300` e `+0x304`.

Mantém-se:
- `+0x300 → optLotoMania`: inferência de alta confiança, com associação dos eventos agora corroborada por evidência binária independente;
- `+0x304 → optLoto`: inferência;
- a identidade nominal dos eventos Click: confirmada.

Para fechar os getters, ainda é necessário rastrear o mecanismo de dispatch/lookup do accessor ou demonstrar a correspondência entre o índice/identificador do controle e a referência retornada pelo método.

## 6. Matriz de evidência

| Achado | Estado |
|---|---|
| `optLoto` → estrutura `004035A0` | Confirmado |
| `optLoto` callback `00403C6C` | Confirmado |
| `00403C6C` → `0040AB30` | Confirmado por bytes e salto relativo |
| `optLotoMania` → estrutura `00403788` | Confirmado |
| `optLotoMania` callback `00403C79` | Confirmado |
| `00403C79` → `0040AE30` | Confirmado por bytes e salto relativo |
| Getters `+0x300/+0x304` nominalmente resolvidos | Pendente |

## 7. Próximo marco — REV32-Z

1. Decodificar as rotinas comuns `00401D50`, `00401D56` e `00401D5C` referenciadas pelas estruturas auxiliares.
2. Examinar os demais ponteiros `+0x18` das estruturas de TextBox, CommandButton e OptionButton para identificar o padrão geral de callback e sua relação com eventos.
3. Rastrear o campo `+0x24` das entradas e os campos `+0x04/+0x1C` para entender a referência de armazenamento do controle.
4. Usar o padrão confirmado para investigar os accessors `+0x300/+0x304`, sem equiparar thunk de evento a getter de objeto.
5. Continuar a revisão da ABI COM de `Form_Load` e a reconstrução dos procedimentos restantes; preservar `modPersistencia.bas`.
