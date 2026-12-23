# RECOVERY R63 — mapa estrutural integral de basSenhaMes e frmSenhaMes

Data: 2026-12-22  
Branch de trabalho: `integration/p0-descriptor-clean-20261222`  
Base analisada: `5a720968f1d119cd881bc3cc9d3ab43bce084a54`  
Método: comparação estática dos exports VB-Decompiler, pseudocódigo reconstruído, inventário PE e formulário VB6. Nenhum executável foi iniciado; nenhuma autorização foi solicitada ou produzida; nenhuma escrita foi feita no banco.

## 1. Objetivo e limite de segurança

Esta revisão fecha o inventário estrutural do módulo mensal e de sua interface, separando:
- a recuperação do contrato de cada procedimento;
- a proveniência das entradas e saídas;
- a lógica de persistência de estado;
- as lacunas que impedem declarar equivalência VB6.

O trabalho **não implementa nem expõe um gerador operacional de senha/credencial mensal**, não calcula valores de autorização, não automatiza tentativas e não contorna a tela de validação. A reconstrução aqui é documental e não operacional.

## 2. Fontes primárias e integridade

Arquivos comparados na base:
- `decompiler/02_CODIGO_RECUPERADO/basSenhaMes.bas` — export desassemblado com instruções x86 e endereços VA.
- `sorteio/basSenhaMes.bas` — pseudocódigo estruturado derivado do mesmo módulo.
- `decompiler/02_CODIGO_RECUPERADO/frmSenhaMes.frm` — export do formulário com instruções x86.
- `sorteio/frmSenhaMes.frm` — pseudocódigo do formulário.
- `decompiler/15_SORTEIO_EXE/00_INVENTARIO/INVENTARIO_ESTRUTURAL_SENHA.csv` — limites de procedimentos, endereços, limpeza de pilha e contagem de chamadas.
- Revisões R35, R45, R46, R47, R58 e R59 — evidências locais anteriores sobre dependências, proveniência e limites.

O export desassemblado e o pseudocódigo não são fontes VB6 originais. Nomes de temporários e comentários explicativos são auxiliares; quando houver divergência, prevalecem as instruções x86 e seus call sites.

## 3. Inventário de procedimentos do módulo

| Procedimento | VA inicial | VA de retorno | Contrato estrutural observado |
|---|---:|---:|---|
| `Proc_8_0_489B40` | `00489B40` | `0048D1D4` | Coordenador: abre/consulta o registro de configuração, trata o campo persistido `ULTIMO`, usa os helpers do módulo e executa atualização ADO. |
| `Proc_8_1_48D1E0` | `0048D1E0` | `0048D720` | Transformação textual auxiliar usada pelo coordenador; possui argumento opcional e caminho padrão. |
| `Proc_8_2_48D730` | `0048D730` | `0048DDC3` | Helper de comparação/validação temporal e fluxo de estado associado ao registro. |
| `Proc_8_3_48DDD0` | `0048DDD0` | `0048F495` | Rotina aritmética principal, recebe cadeia e argumentos Variant; retorno é BSTR/Variant. Mantida não operacional nesta revisão. |
| `Proc_8_4_48F4B0` | `0048F4B0` | `0048F840` | Formatação textual com largura explícita; usada na normalização de componentes temporais. |
| `Proc_8_5_48F850` | `0048F850` | `0048FE8E` | Helper numérico denominado Modulo11 no histórico de análise; conversões Variant e tratamento de erro precisam preservar semântica VB6. |
| `Proc_8_6_48FEA0` | `0048FEA0` | `004902B5` | Helper de identificação/configuração consumido pelo coordenador. |

O inventário registra tratamento de erro nos sete procedimentos. Os números de argumentos e os tamanhos de limpeza de pilha constam do CSV citado; não devem ser reinterpretados como tipos de alto nível sem validar cada call site.

## 4. Interface `frmSenhaMes`

### 4.1 Designer recuperado

- Formulário modal pequeno, título `Senha do Mês`.
- Campo de texto `txtSenha`.
- Botão padrão `cmdOK`.
- Campo público `Tentativa As Integer`.
- O título inclui o número da tentativa quando o valor público excede 1.

### 4.2 Eventos

**`Form_Load`**
- Lê o contador público de tentativas.
- Atualiza o título quando necessário.
- Não contém, no trecho analisado, a comparação da senha digitada com o valor esperado.

**`cmdOK_Click`**
- Lê `frmSenhaMes.txtSenha.Text`.
- Copia o conteúdo para o global de passagem `004DC180`.
- Descarrega o formulário.
- A aceitação/rejeição não ocorre nesse evento: a decisão pertence ao chamador/fluxo externo.

**`Proc_9_2_490AB0`**
- Manipula a representação interna da tentativa e um array auxiliar no export recuperado.
- O nome e os temporários não são contrato público; não há evidência suficiente para transformá-lo em API.

Conclusão: o formulário é um coletor de texto e devolve o valor ao chamador. Ele não é, por si só, o verificador.

## 5. Dependências e fluxo entre camadas

A cadeia estrutural recuperada separa quatro responsabilidades:

1. **Coordenador/persistência:** `Proc_8_0` usa ADO/Recordset e o campo `ULTIMO`; as revisões R44/R45/R58 registram a proveniência dos campos e a atualização por `Recordset.Collect` seguida de `Update`.
2. **Helpers de transformação e formatação:** `Proc_8_1` e `Proc_8_4` são chamados pelo coordenador. Seus contratos de coerção dependem de BSTR/Variant e da runtime VB6.
3. **Validação temporal e aritmética:** `Proc_8_2`, `Proc_8_3` e `Proc_8_5` aparecem na trilha de decisão e cálculo. A existência dos call sites não equivale a uma reprodução funcional validada.
4. **Interface:** `frmSenhaMes` recolhe a entrada e devolve o texto ao chamador; não substitui a lógica de validação.

A separação acima evita confundir o formulário com o algoritmo, ou o armazenamento do estado com a validação da entrada.

## 6. Evidência consolidada e pendências

| Tema | Estado | Observação |
|---|---|---|
| Inventário de sete procedimentos | Confirmado estaticamente | Endereços e limites constam do inventário PE. |
| Designer e eventos do formulário | Confirmado estaticamente | Export do formulário e pseudocódigo concordam no campo e no botão. |
| Leitura do texto digitado | Confirmado estaticamente | O evento do botão copia o texto para um global e descarrega o form. |
| Persistência ADO do estado | Confirmado estruturalmente | Os call sites de Recordset foram mapeados; comportamento runtime não foi executado. |
| Tipos Variant/BSTR em todos os caminhos | Parcial | Requer validar coerções, Null/Empty, ByRef e erros da runtime. |
| Equivalência do módulo em Python | Não demonstrada | Não há execução diferencial válida contra o VB6 original. |
| Equivalência do formulário em Qt | Não demonstrada | O designer foi recuperado, mas não há teste de interação VB6/Qt. |
| Validação de autorização | Fora do escopo operacional | Não implementar gerador, verificador ou automação de tentativas. |

## 7. Critérios seguros para a migração

A migração pode avançar independentemente da rotina de autorização, desde que:
- a interface receba uma resposta de autorização por um provedor legítimo, sem derivar ou fabricar credenciais;
- o formulário seja representado como entrada de texto e resultado explícito, com cancelamento separado;
- tentativas sejam limitadas e auditadas no serviço autorizado, sem expor conteúdo sensível em logs;
- a camada de persistência use parâmetros tipados e transações;
- os testes cubram estados de UI, cancelamento, falha de rede, Null/Empty e erros de conversão usando valores sintéticos que não constituam credenciais;
- os binários originais permaneçam imutáveis.

## 8. Próxima sequência técnica

1. Fazer uma matriz de call sites para cada helper, registrando endereço, ordem de argumentos, Variant subtype visível e retorno — sem executar a transformação de autorização.
2. Confirmar a assinatura de cada helper contra a convenção x86 e as funções de runtime chamadas.
3. Separar o código de interface e persistência migrável para Python/Qt do componente de autorização, que deve permanecer atrás de um provedor legítimo.
4. Executar testes automatizados somente para os contratos não sensíveis: formulário, cancelamento, persistência simulada e estados de erro.
5. Registrar a proveniência dos dumps/artefatos e manter o hash dos binários de referência.

## 9. Resultado R63

**Inventário estrutural integral concluído; equivalência funcional não declarada.** Os sete procedimentos e os três procedimentos/eventos do formulário foram catalogados, a divisão de responsabilidades foi documentada e os limites de reconstrução foram explicitados. Nenhum valor de autorização foi calculado ou publicado.

## Continuidade dos inventários

- [R64 — grafo de chamadas diretas](RECOVERY_R64_GRAFO_CHAMADAS_E_LIMITES.md)
- [R65 — call frames e cleanup](RECOVERY_R65_CALLFRAME_INVENTORY.md)
- [R67 — partição das 715 instruções CALL](RECOVERY_R67_CLASSIFICACAO_CALLS.md)

Essas revisões ampliam o mapa estrutural sem inferir assinaturas VB6 nem implementar lógica de autorização.
