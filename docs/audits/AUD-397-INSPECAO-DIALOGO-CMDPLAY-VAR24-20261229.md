# AUD-397 — Inspeção do bloco de diálogo de cmdPlay_Click e limite de proveniência de var_24

Data: 2026-12-29  
Branch: `docs/aud-242-form-descriptor-20261228`

## Fonte primária localizada

Foi localizada no histórico de decompilação a fonte:
`decompiler/02_CODIGO_RECUPERADO/frmSorteioRandomico.frm`
(commit de referência `fe6f4e152368ab93a9bb01476861ea7f2ee3cb1e`, blob `325dc3fa76db877deacc3b7f3f4dc51d362e2840`).

O arquivo foi recuperado em Base64 porque a API não conseguiu decodificá-lo como UTF-8. A inspeção binária/textual mostrou instruções de disassembly e bytes não textuais intercalados no conteúdo. Os endereços e parte dos mnemonics ASCII são recuperáveis, mas a extração textual por linhas não preserva com confiabilidade todos os operandos e comentários. Por isso, esta etapa não declara resolvida a atribuição de `var_24`.

## Evidência parcial do bloco 004B2610

A extração confirma referências no intervalo do handler `cmdPlay_Click`:

- `004B267B` contém uma comparação seguida por salto condicional para `004B2938`, coerente com a separação entre o ramo de rodada já em andamento e o fluxo de nova rodada descrito em AUD-395.
- `004B3178` associa `var_10C` ao literal de endereço `00420738`; a revisão de ciclo identifica o texto correspondente como “Continuar a venda da mesma rodada ?”.
- `004B3466` associa `var_10C` ao literal `0041F3D0`; a revisão de ciclo descreve o contexto do diálogo alternativo de início de rodada e o título “Sorteio Randômico”.
- `004B3505` chama `rtcMsgBox`.
- O fluxo comum documentado converge em `004B3598`; a chamada MethodLink de `IniciaRodada` ocorre em `004B35C3`.

Esses pontos corroboram a existência de caminhos de diálogo distintos antes da chamada de `IniciaRodada`, mas a leitura parcial não demonstra qual valor exato é gravado em `var_24` em cada caminho, nem qual retorno do diálogo é convertido para esse WORD.

## Conclusão

A proveniência semântica de `var_24` permanece aberta. Não se deve rotular o valor como confirmação, autorização, interrupção ou continuidade de venda. A documentação AUD-395 continua válida quanto ao contrato do callsite; AUD-396 continua válida quanto ao predicado interno `(Not arg_C) And (ID_Rodada_consultado = Me.ID_Rodada)`.

## Próxima ação técnica

Obter um listing textual limpo do intervalo `004B3100–004B35D0` a partir do projeto de análise Ghidra já existente, exportando apenas as instruções da função e os bytes/endereços relevantes. Em seguida, mapear:
1. inicialização de `var_24`;
2. cada gravação de `var_24`;
3. o retorno de `rtcMsgBox` e a conversão usada;
4. os destinos dos saltos até `004B3598`;
5. o valor efetivamente passado por referência em `004B35C3`.

Não executar o programa ou runtime para obter essa evidência.

## Segurança e limites

Nenhum executável, DLL ou OCX foi iniciado. Nenhum banco foi conectado ou SQL executado. Nenhuma alteração em `main`, merge ou promoção ocorreu.
