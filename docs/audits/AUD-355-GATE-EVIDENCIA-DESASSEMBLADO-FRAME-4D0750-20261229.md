# AUD-355 — Gate de evidência para o desassemblado do frame 004D0750

**Data:** 2026-12-29  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário de referência:** `main:Sorteio/Sorteio.exe`  
**Blob Git do binário:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Escopo:** verificação de suficiência das fontes versionadas para continuar o rastreamento de temporários COM, sem executar o binário.

## 1. Resultado

A etapa de rastreamento fino dos locais `[EBP-F8]`, `[EBP-100]`, `[EBP-110]`, `[EBP-CC]` e `[EBP-C0]` fica **bloqueada por ausência de desassemblado reproduzível no material textual disponível**. O bloqueio é de evidência, não uma conclusão sobre o comportamento do programa.

O arquivo `Sorteio/decompile/Sorteio.txt` foi relido diretamente na branch de auditoria (blob `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c`). Tem 7.429 caracteres e 182 linhas e declara que o executável foi compilado para código nativo. Para o frame em questão, oferece apenas o inventário:

```
Public Sub Proc_15_38_4D0750 Address: 4D0750
Public Sub Proc_15_39_4D1A90 Address: 4D1A90
```

Não contém instruções, bytes, operandos, referências cruzadas, blocos básicos nem arestas de fluxo. Logo, não é fonte suficiente para derivar novos produtores/consumidores dos temporários.

## 2. Evidência que permanece válida

Os relatórios AUD-351 e AUD-352 já registram observações pontuais extraídas de instruções nativas e devem continuar sendo tratados como evidência localizada, não como desassemblado integral do procedimento:

- `[EBP-40]` aparece como origem de cópias para temporários em `004D0C9B` e `004D0E12`; isso não determina o contrato do objeto.
- `004D0A44–004D0A68` prepara um argumento por referência, carrega `[obj+0xA0]` e chama um slot `+0x40`; o slot continua sem nome semântico.
- `004D0C9B` precede uma chamada no slot `+0x54`; o retorno é testado em `[EBP-FC]`, sem atribuição demonstrada diretamente a `[EBP-40]`.
- `004D0E10–004D0E2F` prepara uma chamada no slot `+0x50`; não deve ser confundida com a chamada `+0x54` subsequente.
- A limpeza de locais por `__vbaFreeObjList` não comprova que todos tenham sido inicializados no mesmo caminho nem revela sua semântica.

Nenhuma dessas observações autoriza nomear os slots `+0x40`, `+0x50`, `+0x54`, `+0x5C` ou o campo `+0xA0`.

## 3. Verificação de fontes do repositório

A busca de código no repositório por `004D0A44`, `004D0750`, `EBP-0xF8` e `Proc_15_38_4D0750` não localizou um dump de instruções adicional versionado. A ocorrência encontrada de `Proc_15_38_4D0750` remete ao mesmo inventário `Sorteio/decompile/Sorteio.txt`.

A busca por referências genéricas a desassemblagem localizou scripts Ghidra e documentação de outras frentes do decompiler, mas não um artefato de saída que cubra este frame. Não se reutilizam resultados de procedimentos/endereço distintos como substituto.

## 4. Condições para desbloquear

Para retomar a análise de fluxo com rastreabilidade, é necessário produzir ou disponibilizar um artefato estático que contenha, no mínimo:

1. Bytes originais e instruções decodificadas desde o prólogo de `004D0750` até o epílogo de `004D1A90`, preservando endereços virtuais.
2. Instruções de todos os blocos que escrevem ou leem os deslocamentos de EBP listados, inclusive caminhos de erro e limpeza.
3. Destinos de saltos e chamadas, além de bytes suficientes para conferir os limites das instruções.
4. Identificação da ferramenta/versão e parâmetros usados, para que a decodificação possa ser repetida e comparada ao PE de referência.

O artefato deve ser obtido por análise estática do arquivo versionado. Até lá, não se preenchem lacunas com pseudocódigo inventado, padrões presumidos do VB6 ou interpretação de slots COM.

## 5. Segurança e integridade

- `Sorteio.exe` não foi executado.
- Nenhuma OCX/ActiveX foi carregada ou registrada.
- Nenhuma chave do registry foi consultada ou modificada.
- Nenhuma conexão ou operação de banco de dados foi realizada.
- Nenhum build, deploy, merge ou promoção para `main` foi executado.
- A branch `docs/aud-242-form-descriptor-20261228` é o único destino de documentação desta auditoria.

## 6. Próxima sequência

A próxima etapa tecnicamente válida é obter o desassemblado estático completo do frame, validar seus bytes contra o blob do executável e então construir o rastreamento de definição/uso por bloco. Se esse artefato não estiver disponível no ambiente atual, a auditoria deve avançar para outra região com bytes verificáveis, mantendo este frame explicitamente bloqueado.

---
**Conclusão:** o inventário de procedures não é desassemblado. O rastreamento adicional dos cinco temporários não pode ser afirmado com base no arquivo textual disponível; AUD-351/AUD-352 permanecem limitados às instruções pontuais que documentaram.