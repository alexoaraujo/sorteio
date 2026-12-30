# AUD-471 — Diferenciação entre acessos late-bound de leitura e escrita em cmdAtualizar

**Data:** 2026-12-30  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**HEAD antes da auditoria:** `56981562b55319f9dd558f2abe3a4af1f1e210ff`

## 1. Objetivo

Aprofundar o inventário da AUD-470 distinguindo chamadas late-bound que entregam um valor VARIANT (`__vbaLateIdCallLd`) de chamadas late-bound de atribuição (`__vbaLateIdSt`), e comparar a preparação dos argumentos com os literais SQL-like que são concatenados em seguida.

## 2. Evidência e integridade

- Binário analisado somente estaticamente: `C:\Loto\Sorteio.exe`.
- SHA-256: `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`.
- Inventário Ghidra de referências: `ghidra_call_xrefs.csv`.
- Extração de contexto por radare2: `AUD_471_call_context.txt`, 228 linhas, SHA-256 `A2CE8434D9817B91B93514E6C5AE489A722F761616F3527C9D84D5C473050FD3`.
- Radare2 avisou que relocations não foram aplicadas; a análise fica restrita às instruções e endereços apresentados.

## 3. Duas famílias de operação

O contexto nativo confirma que o handler usa ao menos duas rotinas distintas de late binding:

### 3.1 Chamadas de leitura

As chamadas `__vbaLateIdCallLd` inventariadas na AUD-470 são seguidas por limpeza de pilha e uso do resultado como valor, frequentemente encaminhado para concatenação de VARIANT ou conversão. Exemplos:
- `0047BE5D`: resultado associado ao literal SQL-like iniciado em `00419374` (`Vl_Cartela`, conforme o mapeamento literal documentado em AUD-464).
- `0047BF19`: resultado associado ao literal `004193E4` (`Vl_Serie`).
- `0047C63D`: resultado associado ao literal `00419524` (`Fl_ValorPremioFixo`).
- `0047C7D1`: bloco subsequente associado ao literal `00419554` (`TipoRodada`).
- `0047C877`: o resultado passa por `__vbaI4Var` e `__vbaStrI4` antes de ser encaminhado à concatenação. A transformação numérica é observável; seu significado de negócio não é deduzido.

### 3.2 Chamadas de escrita

Nos endereços `0047BD85` e `0047BDFE`, o código chama `__vbaLateIdSt`, não `__vbaLateIdCallLd`. Antes disso, o código prepara uma chamada indireta pelo receptor do objeto e passa uma estrutura local; após a chamada, libera o objeto temporário.

Isso demonstra que a rotina contém também atribuições late-bound. Não é correto classificar todas as ocorrências de late binding como leitura de propriedade nem tratar `__vbaLateIdSt` como se fosse o mesmo caminho de retorno VARIANT usado nas leituras.

## 4. O que a correlação permite

- Os blocos de leitura estão intercalados com concatenação de literais SQL-like em um acumulador global.
- Há blocos em que o retorno é convertido para inteiro/string antes da concatenação.
- Há operações de escrita late-bound separadas, que podem preparar estado antes de construir fragmentos posteriores.
- Os nomes dos literais identificam o campo textual que está sendo montado; não identificam por si só a propriedade/control que forneceu o valor.
- Os exemplos de endereços são evidência de proximidade e fluxo local, não prova de que o texto SQL seja a origem semântica do valor nem de que cada accessor seja um controle visual específico.

## 5. Limites mantidos

Não foi identificado:
- nome do membro COM chamado através de `[vtable + 0x37C]`;
- contrato da interface ou tipo de objeto retornado;
- semântica dos imediatos `0` e `0x2E`;
- vínculo definitivo entre as atribuições `__vbaLateIdSt` e controles/campos específicos;
- origem funcional de `Fl_ValorPremioFixo`.

A repetição de `0x2E` entre blocos distintos continua impedindo tratá-lo como identificador exclusivo de um campo. O deslocamento `+0x37C` permanece sem resolução nominal.

## 6. Próxima etapa técnica

Priorizar a análise dos blocos que precedem `0047BD85` e `0047BDFE`: reconstruir os argumentos completos de `__vbaLateIdSt`, identificar de onde vem o valor atribuído e correlacionar o objeto temporário com metadados de classe/controles. Em paralelo, examinar a origem do VARIANT lido em `0047C63D`, sem presumir que seja um controle nomeado `Fl_ValorPremioFixo`.

## 7. Impacto nos projetos

Nenhuma alteração funcional nos projetos VB6, C# ou Python. Não se adicionou controle, propriedade, default, regra de negócio ou mapeamento de persistência. A auditoria permanece documental enquanto o contrato COM e a origem do valor não forem provados.

## 8. Limites operacionais

- Nenhuma execução de `Sorteio.exe`.
- Nenhum carregamento de MSVBVM60.DLL, OCX ou ActiveX.
- Nenhuma alteração do Registry.
- Nenhum acesso ao banco/Neon e nenhuma execução de SQL/DML.
- Nenhuma build ou teste executado.
- Nenhuma alteração em `main`.
- Nenhum código-fonte VB6/C#/Python alterado.

## 9. Readback

Readback inicial confirmado. Blob SHA inicial: `c4ad2394f6bed0af27f0bfa969d70b325abd3806`. Commit SHA inicial: `2a42b976205e74547f3a81ddcf1926839e23e450`. Contagem inicial: 79 linhas.
