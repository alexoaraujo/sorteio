# AUD-435 — Relação estática entre GeraSenhaMetaNEW e rotina auxiliar 48F850

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`  
Método: readback do BAS decompilado no GitHub; análise estática, sem execução.

## Evidência examinada

Fonte: `Sorteio/decompile/Sorteio_reconstruido_REV32_AQ.bas`.

- `Proc_8_3_48DDD0` (GeraSenhaMetaNEW) contém duas referências explícitas a `Proc_0048F850`, nos blocos iniciados em `0048E278` e `0048E56E`.
- A rotina `Proc_8_5_48F850` está delimitada no BAS como procedimento próprio, com início em `0048F850` e epílogo na região `0048FE60`.
- Dentro do corpo reconstruído aparecem operações VB6 de comprimento e extração textual, conversões numéricas e formatação, além de blocos de tratamento de erro e resolução dinâmica de símbolo.
- O corpo de `GeraSenhaMetaNEW` também apresenta descritores Variant e temporários que o decompilador representa com nomes/expressões inconsistentes. O BAS não é suficiente para fixar uma assinatura C/COM nem uma semântica de retorno confiável da auxiliar.

## Conclusões permitidas

1. A relação entre as duas rotinas é direta no pseudocódigo: `GeraSenhaMetaNEW` invoca `Proc_8_5_48F850` em dois pontos.
2. `Proc_8_5_48F850` participa do processamento interno da entrada de `GeraSenhaMetaNEW`; não é apenas uma rotina de interface ou de consulta ao banco.
3. A rotina auxiliar contém operações textuais e numéricas, mas os temporários/operandos decompilados não permitem reconstruir com segurança o contrato completo.
4. A identificação contextual do símbolo `Modulo11` em um bloco de resolução dinâmica não prova, por si só, uma implementação específica de módulo 11, nem permite atribuir fórmula ou resultado à função.
5. A análise não demonstra qual valor efetivo é retornado em cada chamada, nem permite afirmar equivalência com qualquer implementação Python/C# existente.

## Correção de precisão para AUD-434

AUD-434 descreveu a rotina 48F850 como pseudocódigo degradado e recomendou não portar sua lógica diretamente. Essa cautela permanece correta. A formulação mais precisa é: **o vínculo de chamada com GeraSenhaMetaNEW está comprovado no BAS; o contrato e a semântica interna ainda não estão reconstruídos em nível suficiente para equivalência**. Não se deve confundir essa pendência com ausência de callsites.

## Pendências técnicas

- Obter disassembly nativo da região e validar limites de função/instruções antes de atribuir convenção de chamada.
- Identificar os argumentos por leitura da pilha e dos descritores Variant nos dois callsites.
- Validar o retorno ByRef/Variant e a limpeza de temporários com evidência independente.
- Conservar o limite de segurança: esta auditoria não calcula, recupera, testa ou divulga credenciais nem produz um substituto funcional para o mecanismo de autenticação.

## Segurança e integridade

Somente leitura do repositório. Nenhum executável ou DLL foi carregado; nenhum banco foi acessado; nenhuma credencial foi calculada ou validada; nenhum arquivo de `main` foi alterado.
