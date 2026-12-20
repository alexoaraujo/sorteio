# Contrato COM pendente — frmSenhaMes

## Escopo

Este documento registra somente a fronteira estrutural observável no assembly recuperado. Não implementa nem descreve a lógica de autenticação, geração, derivação ou validação de credenciais.

## Sequência estática observada em `cmdOK_Click`

Arquivo-fonte de referência: `decompiler/02_CODIGO_RECUPERADO/frmSenhaMes.frm`, procedimento `cmdOK_Click`, entrada VA `004902C0`.

1. O formulário obtém um objeto associado ao controle de senha por chamada indireta no objeto do formulário (slot `+0300h`).
2. A propriedade do controle é lida por chamada virtual no objeto de controle (slot `+00A0h`).
3. O BSTR retornado é transferido para a variável global em `004DC180` por `__vbaStrMove`.
4. O código verifica a global `004DCB20`; se nula, chama `__vbaNew2` com metadado/classe em `00419C8C`.
5. O objeto em `004DCB20` é usado como receptor de uma chamada virtual no slot `+0010h`. O fluxo prepara o objeto do formulário como argumento.
6. O procedimento segue para o bloco comum de saída/limpeza.

## O que está confirmado

| Item | Estado | Evidência |
|---|---|---|
| Leitura da propriedade do controle | Confirmado | chamada virtual `+00A0h` no objeto do controle |
| Transferência para `004DC180` | Confirmado | `__vbaStrMove` com destino `004DC180` |
| Singleton/objeto global `004DCB20` | Confirmado | teste de nulo e inicialização via `__vbaNew2` |
| Chamada virtual no slot `+0010h` | Confirmado | chamada indireta no vtable do objeto global |
| Objeto do formulário passado à chamada | Confirmado estruturalmente | preparação de `arg_8` e `__vbaObjSetAddref` antes do CALL |
| Nome da classe COM | Não identificado | exige TypeInfo, class factory, registro COM ou mapeamento de referências |
| Nome/semântica do método | Não identificado | slot isolado não identifica nome nem contrato |
| Uso direto de `004DC180` pelo método | Não demonstrado | a chamada recebe o formulário; não foi provado que o método leia a global |
| Resultado funcional da chamada | Não certificado | sem execução instrumentada autorizada nem contrato de interface |

## Próximas verificações estáticas seguras

- Resolver o endereço `00419C8C` no mapa de dados/strings/RTTI do mesmo executável, sem inferir nomes a partir de um slot isolado.
- Procurar referências cruzadas a `004DCB20` e `004DC180` em todos os módulos recuperados e inventariar os locais de leitura/escrita.
- Inspecionar TypeInfo e interfaces COM registradas no pacote de evidências, se disponíveis; registrar CLSID/IID e DISPIDs somente quando houver correspondência verificável.
- Separar chamadas de inicialização, propriedades e métodos do objeto; não classificar automaticamente o slot `+0010h` como autenticação.
- Se não houver TypeInfo nem símbolo, manter o contrato como `IUnknown/vtable slot +0x10 (nome desconhecido)`.

## Limites de segurança e reprodutibilidade

Não reconstruir a rotina de senha, não reproduzir constantes ou transformações de credenciais, não ler valores sensíveis do banco e não contornar controles de acesso. O scaffold independente permanece mock e deve continuar sem ADO, rede ou persistência. A validação estática do scaffold não equivale a compilação VB6 nem a equivalência funcional com o executável histórico.
