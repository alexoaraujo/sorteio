# REV32-H — Rastreamento cruzado de 0040B5D0 e slot +0x704

Branch: `decompiler`  
Fonte primária: `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmConfigura.frm`  
Base: listing estático de `frmConfigura`.

## 1. Conclusão

A revisão ampliou o conjunto de referências do slot `+0x704` e confirmou que `0040B5D0` é um alvo compartilhado por vários procedimentos. Entretanto, o corpo de `0040B5D0` não está presente no arquivo de referência examinado. Não é possível concluir, com este artefato isolado, o significado funcional dos retornos 3, 4 e 5.

## 2. Referências ao slot +0x704

| VA | Procedimento/trecho | Instrução | Estado |
|---|---|---|---|
| `0040ABAB` | evento `optLoto_Click` | `call [eax+0x704]` | Confirmado |
| `004088F2` | `Form_Load` | `call [edx+0x704]` | Confirmado |
| `0040AEAB` | evento `optLotoMania_Click` | `call [eax+0x704]` | Confirmado |

Nos três casos, o objeto do formulário é passado como argumento. O padrão é compatível com despacho por interface/vtable no contexto de eventos do formulário. Isso não identifica a interface, o nome do método ou o efeito do método.

### O que falta para resolver o slot

1. Identificar a interface e a coclasse associadas ao objeto cujo ponteiro está em `arg_8`.
2. Recuperar a tabela de métodos/vtable ou metadados COM correspondentes.
3. Comparar o slot com chamadas em outros objetos e módulos.
4. Confirmar a assinatura, convenção de chamada e parâmetros do método.

Até esses passos, a classificação correta é **despacho virtual confirmado; semântica pendente**.

## 3. Referências à rotina 0040B5D0

O listing mostra chamadas com dois argumentos String que identificam procedimento e formulário. Exemplos:

| VA da chamada | Identificador do procedimento | Contexto |
|---|---|---|
| `0040ABE1` | `optLoto_Click` | evento de opção |
| `0040AEE1` | `optLotoMania_Click` | evento de opção |
| `00408928` | `Form_Load` | inicialização |
| `004081CA` | `cmdOk_Click` | confirmação/gravação |
| `0040A34A` | `RecuperaRegistro` | recuperação do Registro |
| `0040A8A4` | `CRIPTO` | processamento de credencial |

O padrão de dois nomes de contexto, seguido da leitura do valor EAX e comparação com 3, 4 e 5 em diversos chamadores, é compatível com uma rotina auxiliar de tratamento/controle de execução. Isso é **inferência estrutural**, não identificação comprovada da função.

O corpo de `0040B5D0` não consta no listing decompilado do formulário consultado. A busca no repositório pelo endereço literal também não retornou outro arquivo que contenha seu corpo. Pode ser código de módulo não incluído no recorte, rotina auxiliar compartilhada ou endereço externo à unidade analisada. Não há base suficiente para escolher uma dessas hipóteses.

## 4. Contrato de retorno 3/4/5

Os chamadores armazenam EAX e comparam o resultado com os valores 3, 4 e 5. Os destinos são diferentes:
- retorno 3: desvia para bloco de tratamento de erro, que consulta `rtcErrObj` e prepara mensagem/limpeza;
- retorno 4: desvia para um caminho alternativo de retomada/saída;
- retorno 5: desvia para outro caminho alternativo de retomada/saída;
- demais valores: seguem o fluxo normal do procedimento.

Isso descreve o comportamento dos chamadores, não o significado atribuído pelo callee. Não renomear os códigos como sucesso, cancelamento, falha ou exceção sem recuperar a implementação de `0040B5D0`.

## 5. Impacto em RecuperaRegistro

Em `0040A2E3`–`0040A31A`, o formulário consulta `Cd_Cliente` via `rtcGetSetting` e grava o resultado convertido para I2 no campo `arg_8+0x58`. Em seguida, prepara os identificadores `RecuperaRegistro` e `frmConfigura`, chama `0040B5D0` em `0040A34A` e testa o retorno em `0040A368`–`0040A391`.

O código confirma a sequência de contexto e o despacho de controle. Não revela, por si só, quais valores adicionais são recuperados, nem a implementação interna do procedimento cujo nome é passado como contexto.

## 6. Classificação de evidências

| Afirmação | Classificação |
|---|---|
| Há três chamadas conhecidas ao slot +0x704 em eventos/inicialização | Confirmado |
| O objeto do formulário é argumento nas três chamadas | Confirmado |
| O slot representa um método de interface COM | Confirmado em nível de despacho virtual; interface concreta pendente |
| O slot é um método de inicialização/evento específico | Inferência; não nomear ainda |
| 0040B5D0 recebe dois identificadores String | Confirmado |
| 0040B5D0 é auxiliar compartilhado | Inferência forte pelo padrão dos chamadores |
| 0040B5D0 é especificamente um logger | Não comprovado |
| 3/4/5 representam estados específicos | Pendente |
| O corpo de 0040B5D0 está no frmConfigura.frm | Não; não aparece como procedimento definido no artefato consultado |

## 7. Próximo marco — REV32-I

1. Identificar o módulo de código/segmento que contém `0040B5D0`, ampliando a busca para os listings completos de AlteraConfig e dependências.
2. Recuperar a definição do objeto de formulário e a interface que contém o slot `+0x704`.
3. Reconstruir integralmente o corpo de `RecuperaRegistro` (não confundir a chamada de contexto a `0040B5D0` com o corpo do procedimento nomeado).
4. Associar cada `rtcSaveSetting` de `cmdOk_Click` aos argumentos concretos, mantendo defaults sensíveis fora dos relatórios.
5. Atualizar `modPersistencia.bas` somente depois da comparação completa de ordem, tipos, conversões e ramos.

## 8. Limites

Análise estática. Não houve execução do binário, ativação COM, alteração do Registro ou conexão SQL. Endereços e comportamento foram extraídos do listing versionado; sem o módulo/segmento que define `0040B5D0` e sem metadados completos de interfaces, a resolução permanece parcial.
