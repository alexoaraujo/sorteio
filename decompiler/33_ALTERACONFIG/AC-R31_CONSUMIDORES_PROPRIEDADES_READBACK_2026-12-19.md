# AC-R31 — escopo dos consumidores das propriedades adicionais

Data: 2026-12-19  
Branch: `decompiler`  
Pré-requisito: AC-R30/AC-R30.1 — tabela corrigida para 20 elementos (0–19), dez pares nome/endereço.  
Alvo: `AlteraConfig.exe` e projeto-fonte VB6 recuperado.

## 1. Pergunta investigada

Verificar se os quatro campos internos `+0x48`, `+0x4C`, `+0x50` e `+0x54`, descritos como `AbreDialogoImpressao`, `ImprimeNotaAbaixoColorida`, `PathFotos` e `LayOutPlano`, possuem consumidores adicionais nos fontes de AlteraConfig ou nas reconstruções já preservadas.

## 2. Resultado por arquivo

| Arquivo | Resultado da busca pelos quatro nomes |
|---|---|
| `frmConfigura.frm` | Cada nome aparece uma vez, apenas na construção da tabela de propriedades em `Proc_0_6_40B130` |
| `frmVBGuard.frm` | Nenhuma ocorrência |
| `modVBGuard.bas` | Nenhuma ocorrência |
| `AlteraConfig_ComCripto.bas` | Nenhuma ocorrência |
| `AlteraConfig_SemCripto.bas` | Nenhuma ocorrência |
| `modPersistencia.bas` | Nenhuma ocorrência |
| `modCRIPTO.bas` | Nenhuma ocorrência |
| `Project.vbp` | Confirma somente os formulários `frmConfigura`, `frmVBGuard` e módulo `modVBGuard`; não declara outro módulo VB6 consumidor |

A referência ao global `0040E038` em `frmConfigura.frm` ocorre uma única vez, na publicação do Variant produzido por `Proc_0_6_40B130` (`0040B589–0040B58E`). Não foi localizado consumidor textual desse global nos fontes listados.

## 3. Identidade dos offsets: evitar colisão com vtable

O uso em `0040885E` é uma chamada indireta pelo slot `+0x54` da vtable do objeto de controle recebido como argumento. Esse endereço-base é o objeto COM do controle e não o objeto do formulário apontado por EBX na tabela de propriedades.

Portanto:
- `[eax+0x54]` em `0040885E`: slot de método COM do controle;
- `EBX+0x54` em `0040B4DF`: endereço do campo `LayOutPlano` no objeto descrito pela tabela.

A coincidência numérica não estabelece relação semântica entre eles.

## 4. Escopo e limite da conclusão

**Confirmado:** nos fontes VB6 recuperados e nos módulos de reconstrução examinados, os quatro nomes não possuem outro consumidor identificado além da entrada na tabela de descritores.

**Não demonstrado:** ausência de referências no executável completo, consumo pelo runtime VB6, consumo por outro executável/DLL ou uso por código-fonte externo não incluído no projeto. A busca textual do repositório não substitui uma varredura xref completa do PE e dos componentes externos.

O global `0040E038` pode ser uma estrutura publicada para um consumidor indireto/runtime, mas essa interpretação permanece hipótese até que seja recuperada a rotina que consulta o Variant ou uma referência binária independente.

## 5. Estado

| Questão | Estado |
|---|---|
| Quatro nomes presentes na tabela de descritores | Confirmado |
| Consumidores adicionais nos fontes VB6 disponíveis | Não encontrados |
| Consumidores adicionais nas reconstruções examinadas | Não encontrados |
| Consumidor de `0040E038` | Pendente |
| Xrefs completos no PE para `+0x48` a `+0x54` | Pendente |
| Uso por VideoBingo.dll ou Sorteio | Não demonstrado |
| Interpretação de `+0x54` vtable como campo `LayOutPlano` | Rejeitada; bases distintas |

## 6. Próxima etapa

AC-R32 deve concentrar-se em uma varredura binária de referências absolutas e acessos baseados em registradores aos endereços do objeto, além de identificar qualquer rotina que leia o Variant global `0040E038`. Se o artefato Ghidra/objdump completo não estiver disponível na branch, registrar a limitação e não converter a ausência de xrefs recuperáveis em prova de não utilização.

**Preservação:** nenhum binário, fonte reconstruído, arquivo de configuração ou Registro foi alterado; nenhum executável foi executado e nenhuma compilação VB6 foi realizada.
