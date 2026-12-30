# AUD-472 — RASTREAMENTO DOS CALLSITES __vbaLateIdSt EM cmdAtualizar

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
Base verificada antes da escrita: 14c4fc504d20d77093a91d3f1c8830742d13ede9  
Escopo: análise estática do executável PE32 x86; nenhuma execução do programa ou carga de DLL/OCX/ActiveX.

## 1. Objetivo

Aprofundar os dois callsites de `__vbaLateIdSt` já identificados em AUD-471, distinguindo sua preparação de argumentos daquela observada nos callsites `__vbaLateIdCallLd` do mesmo procedimento.

## 2. Evidência consultada

- Executável de referência: SHA-256 `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`.
- Procedimento: `FUN_0047bcb0` / handler `cmdAtualizar`.
- Extração estática: `PEOS_SORTEIO/AUD_471_call_context.txt`, 228 linhas.
- Ferramenta de disassembly: radare2 6.2.6.
- Callsites examinados: `0047BD85` e `0047BDFE`.

## 3. Callsite 0047BD85

Sequência observada no contexto extraído:

- `0047BD7E`: chamada a `__vbaObjSet`.
- `0047BD84`: `push eax`.
- `0047BD85`: chamada indireta a `MSVBVM60.DLL___vbaLateIdSt`.
- `0047BD8B`: endereço de objeto local `[EBP-0x34]` preparado para `__vbaFreeObj`.

A sequência demonstra que o valor retornado por `__vbaObjSet` é passado ao helper `__vbaLateIdSt`, seguido pela liberação do objeto temporário local. O contexto disponível não identifica o membro COM, seu DISPID, o nome da propriedade ou o objeto de interface concreto.

## 4. Callsite 0047BDFE

Sequência observada:

- `0047BD9B`: inicialização de local `[EBP-0x104]` com zero.
- `0047BDA5`: gravação de `0x0B` em `[EBP-0x10C]`.
- `0047BDAF`: carregamento imediato `0x10` em EAX.
- `0047BDB4`: chamada interna `0040C690`.
- `0047BDF7`: chamada a `__vbaObjSet`.
- `0047BDFD`: `push eax`.
- `0047BDFE`: chamada a `__vbaLateIdSt`.
- `0047BE04`: liberação do objeto temporário em `[EBP-0x34]`.

Os valores e a chamada auxiliar anteriores são registrados apenas como preparação observada. Sem a recuperação independente do contrato da rotina auxiliar e dos argumentos completos do helper, não se atribui significado funcional a `0x10`, `0x0B` ou aos locais da pilha.

## 5. Comparação com __vbaLateIdCallLd

Nos callsites de leitura já documentados em AUD-471, a preparação inclui explicitamente o endereço de uma variável local, por exemplo:

- `0047BE58–0047BE5D`: após `__vbaObjSet`, o endereço `[EBP-0x4C]` é passado antes da chamada `__vbaLateIdCallLd`.
- `0047C638–0047C63D`: o endereço `[EBP-0x4C]` é passado antes de `__vbaLateIdCallLd`; o resultado segue para concatenação e tratamento de VARIANT.
- `0047C7CC–0047C7D1`: padrão equivalente, usando o endereço `[EBP-0x5C]`.

A diferença de preparação é compatível com a distinção entre helper de atribuição tardia (`__vbaLateIdSt`) e helper de chamada/leitura que deposita um valor em VARIANT (`__vbaLateIdCallLd`). Essa classificação é limitada ao papel dos helpers e aos argumentos visíveis nos callsites; não resolve os membros COM envolvidos.

## 6. Conclusões

1. Os callsites `0047BD85` e `0047BDFE` são usos distintos de `__vbaLateIdSt` no handler `cmdAtualizar`.
2. Em ambos, o EAX produzido por `__vbaObjSet` é passado diretamente ao helper de atribuição tardia.
3. Nos exemplos de `__vbaLateIdCallLd`, há passagem explícita de endereço de armazenamento VARIANT, coerente com a classificação como leitura/retorno de valor.
4. Não há evidência suficiente para nomear propriedades, eventos, controles, DISPID ou slots COM associados aos dois setters.
5. Este relatório não associa nenhum dos setters a `Fl_ValorPremioFixo`; não altera a conclusão de que a proveniência semântica desse campo continua em aberto.

## 7. Impacto nos projetos reconstruídos

Nenhuma alteração funcional em VB6, C# ou Python. Não há contrato COM suficientemente identificado para implementar setters equivalentes sem especulação. Manter as lacunas documentadas.

## 8. Segurança e validação

- Análise estática apenas; o executável não foi iniciado.
- Nenhuma DLL, OCX ou ActiveX foi carregada.
- Nenhuma alteração de Registry ou acesso a banco de produção.
- Nenhum build ou teste foi executado nesta etapa.
- `main` não foi modificada; nenhuma promoção, merge, reset ou force-push foi realizado.

## 9. Próxima etapa sugerida

Investigar, por análise estática, a rotina auxiliar `0040C690` e os metadados de classe/interface que possam resolver o contrato dos objetos entregues a `__vbaObjSet`. Só atribuir nomes ou semântica após correlação independente com metadados ou referências inequívocas.
