# RECOVERY R59 — auditoria estrutural de Proc_8_5_48F850 (Modulo11)

Data: 2026-12-21  
Branch: `decompiler`  
Escopo: análise estática do export VB-Decompiler; sem executar o aplicativo, sem consultar/alterar SQL e sem acionar a tela de autorização.

## 1. Fontes examinadas

- `Sorteio/decompile/Sorteio.txt`: inventário identifica `Proc_8_5_48F850` no objeto `basSenhaMes`.
- `Sorteio/decompile/Sorteio_reconstruido_REV32_AQ.bas`: corpo recuperado da rotina, aproximadamente VA `0x0048F850`.
- `Sorteio/decompile/ANALISE_GeraSenhaMetaNEW_REV33.md`: histórico das revisões de montagem da entrada e das limitações de validação do runtime.

O BAS é uma representação decompilada, não o fonte VB6 original. Nomes de temporários e pseudocódigo devem ser tratados como pistas; a confirmação final exige cotejo com instruções x86 e chamadas de runtime.

## 2. Achados estruturais

1. A rotina está associada ao objeto `basSenhaMes` e é identificada no inventário pelo endereço `0x0048F850`.
2. O prólogo estabelece tratamento de erro equivalente a `On Error Resume Next`; o epílogo contém caminhos de limpeza/saída e recuperação. Logo, a ausência de exceção visível no pseudocódigo não prova que todas as conversões tenham sido válidas.
3. O corpo recuperado consome um argumento Variant/variádico por helper da runtime e consulta o comprimento textual por operação equivalente a `Len`, com conversão intermediária para inteiro.
4. Há um laço que extrai trechos da entrada por operação equivalente a `Mid$` e converte valores textuais. O BAS também mostra acumuladores e temporários numéricos.
5. O fluxo contém operações aritméticas inteiras, incluindo divisão, e uma chamada de formatação com largura explícita. Isso confirma que a rotina não é apenas uma comparação de strings.
6. O literal `"Modulo11"` aparece como identificador/contexto associado a chamadas de diagnóstico/guard, não deve ser confundido com uma máscara numérica nem interpretado como resultado.
7. O fluxo de erro consulta `Err` e passa por rotinas de diagnóstico. A presença desses caminhos precisa ser considerada em qualquer futura reconstrução de exceções e coerções VB6.

## 3. Limites do que fica confirmado

- **Confirmado estaticamente:** existência, localização, uso de argumento Variant/variádico, leitura do comprimento, iteração sobre trechos textuais, conversões numéricas, operações aritméticas e tratamento de erro.
- **Não confirmado:** contrato completo dos argumentos no call site, subtipo Variant efetivo, comportamento para Null/Empty/strings inválidas, overflow, sinal, separadores regionais, e semântica exata de cada conversão sob MSVBVM60.
- **Não validado dinamicamente:** nenhum resultado foi comparado com a rotina original em execução.
- **Não certificado:** equivalência funcional da rotina, aceitação pelo aplicativo ou qualquer credencial.

## 4. Decisão de implementação

Não transformar este pseudocódigo em gerador de senha, não compor a saída desta rotina com os demais segmentos de `GeraSenhaMetaNEW` e não publicar valores operacionais. A reconstrução autorizada nesta revisão fica restrita ao contrato estrutural e à documentação de incertezas.

Para uma futura camada Python/Qt, manter um adaptador de compatibilidade isolado e inicialmente não operacional: validar tipos, comprimentos, erros e rastreabilidade com dados sintéticos sem produzir o valor de autorização. A equivalência numérica só poderá ser promovida após evidência independente e revisão de segurança do escopo.

## 5. Próximas verificações seguras

1. Recuperar os bytes/instruções x86 completos de `0x0048F850–0x0048FE60` e marcar cada chamada de runtime, sem inferir semântica a partir apenas dos nomes de temporários.
2. Localizar os dois call sites referidos no histórico de `Proc_8_3_48DDD0` e documentar somente posição dos argumentos, tipo de passagem (ByVal/ByRef) e retorno.
3. Criar testes de contrato não operacionais para comprimentos, valores ausentes, Null/Empty e erros de conversão, sem implementar o cálculo de autorização nem imprimir resultados que possam ser usados como senha.
4. Manter a validação nativa bloqueada até existir ambiente Windows x86 licenciado, isolado e autorizado; o usuário não dispõe da IDE VB6, e esta revisão não depende dela.

## 6. Resultado R59

**Auditoria estrutural concluída com ressalvas.** O corpo decompilado permite identificar o padrão de processamento textual/numérico e os caminhos de erro, mas não justifica declarar equivalência VB6 nem reconstruir uma saída de autorização. Nenhum executável foi rodado, nenhuma consulta SQL foi feita e nenhum dado foi alterado.
