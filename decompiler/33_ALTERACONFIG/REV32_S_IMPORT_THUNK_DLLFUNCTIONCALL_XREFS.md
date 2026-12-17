# REV32-S — import thunk DllFunctionCall e referências no PE

**Branch:** `decompiler`  
**Base:** `7b8961ea5af8386f55933a67b8cd3a157881af75` (REV32-R)  
**Binário:** `AlteraConfig.exe`, 65.536 bytes, PE32 x86, ImageBase `0x00400000`.  
**Preservação:** nenhuma alteração ao executável, aos fontes recuperados ou a `modPersistencia.bas`.

## 1. Resolução definitiva de VA 00401B40

Bytes no início de VA `00401B40`:

```asm
00401B40  FF 25 D8 10 40 00    jmp dword ptr [004010D8]
00401B46  FF 25 68 10 40 00    jmp dword ptr [00401068]
00401B4C  FF 25 A4 10 40 00    jmp dword ptr [004010A4]
```

O primeiro salto referencia a IAT em VA `004010D8`. A tabela de importação PE associa essa entrada a:

- DLL: `MSVBVM60.DLL`;
- símbolo: `DllFunctionCall`.

**Conclusão confirmada:** `00401B40` é um thunk de importação para `MSVBVM60.DLL!DllFunctionCall`. Não é o início de um procedimento VB6 de negócio nem um helper de dispatch COM. A ausência de um corpo `loc_00401B40` nas listagens dos módulos é esperada: o endereço pertence à região de thunks/importação.

## 2. Xrefs diretos e stubs de Declare

A busca no PE por referências absolutas ao endereço `00401B40` encontrou 15 operandos. Cada stub carrega o endereço do thunk, chama-o e transfere o fluxo conforme o wrapper de chamada externa do runtime.

| Stub / VA de referência | Declaração VB6 correspondente |
|---:|---|
| `00404499` | `GetComputerName` |
| `00404E49` | `GetPrivateProfileInt` |
| `00404E9D` | `MAPILogon` |
| `00404EE1` | `MAPILogoff` |
| `00404F29` | `BMAPIReadMail` |
| `00404F75` | `BMAPIGetReadMail` |
| `00404FBD` | `MAPIFindNext` |
| `00405009` | `MAPISendDocuments` |
| `00405051` | `MAPIDeleteMail` |
| `00405099` | `MAPISendMail` |
| `004050E1` | `MAPISaveMail` |
| `00405129` | `BMAPIAddress` |
| `00405171` | `BMAPIGetAddress` |
| `004051BD` | `MAPIDetails` |
| `00405209` | `MAPIResolveName` |

A correspondência segue a sequência das declarações externas em `frmConfigura.frm` (endereços declarativos de `00404488` e `00404E38` até `004051F8`) e os stubs de chamada no PE. Os 15 xrefs são coerentes com 15 declarações externas: 13 funções MAPI e duas funções Kernel32.

## 3. Limites do achado

- A identificação do thunk e do símbolo importado é confirmada pela instrução de salto e pela IAT.
- A associação dos 15 stubs às declarações é confirmada pela proximidade/ordem das declarações e pelos pontos de referência no código.
- Este achado não prova que todas as APIs sejam efetivamente alcançadas em execução; demonstra os wrappers estáticos presentes no binário.
- Não se deve usar `00401B40` como endereço de rotina auxiliar ao reconstruir a lógica de persistência ou os eventos do formulário.

## 4. Atualização das pendências de REV32-R

| Item | Estado após REV32-S |
|---|---|
| `+0x300` / seleção LOTO–LOTOMANIA | Mapeado com alta confiança em REV32-R; falta tabela integral independente de accessors para fechar a identidade sem depender da ordem de controles |
| Condição META | Fechada estaticamente em REV32-R: origem `txtNm_Server.Text`, normalização para maiúsculas, comparação com constante interna e ramos 1/0 |
| Produtor do array em `0040E038` | Confirmado em `0040B130`; dez pares nome/referência |
| Consumidor de `0040E038` | Zero leitores confirmados no inventário PE; finalidade externa permanece pendente |
| `00401B40` | Resolvido: thunk `MSVBVM60.DLL!DllFunctionCall` |
| `modPersistencia.bas` | Preservado; equivalência ainda não demonstrada |

## 5. Próxima continuação

1. Extrair a tabela completa de membros/accessors de `frmConfigura` e fechar a correspondência +0x300/+0x304 com evidência direta.
2. Revalidar os operandos de `0040E038` no binário e procurar leituras indiretas através de estruturas globais, sem tratar a ausência de xref absoluto como prova de ausência de consumidor externo.
3. Continuar a reconstrução dos procedimentos restantes e os contratos de inicialização/persistência, mantendo separadas evidência confirmada, inferência ABI e hipótese.
4. Manter `modPersistencia.bas` sem alterações até equivalência comportamental completa.
