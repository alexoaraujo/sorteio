# AUD-407 — Recuperação do contrato observável de Proc_16_0_4D89D0

Data: 2026-12-29  
Branch de auditoria: `docs/aud-242-form-descriptor-20261228`  
Fonte primária: `D:\\PROJETO-AUDITORIA\\original\\Loto\\Decompiler\\Sorteio\\modVBGuard.bas`, leitura estática remota do dispositivo DESKTOP-C84FVAL. Procedimento `Proc_16_0_4D89D0`, VA `004D89D0`. Não houve execução.

## 1. Evidência de acesso ao objeto Err

No início do procedimento:
- `004D8A1C` chama `rtcErrObj`; o objeto é atribuído a `var_8C`.
- `004D8A3F–004D8A4C` invoca o slot `+0x1C` do objeto e grava o resultado em `var_12C`.
- Uma segunda obtenção de `rtcErrObj) ocorre em `004D8A8D`; chamada indireta em `+0x2C) grava resultado em `var_3C).
- `004D8BEF–004D8C06) constrói o rótulo textual `"Número do Erro      : "` concatenado com `var_12C`.
- `004D8C35–004D8C51) constrói `"Descrição           : "` concatenado com `var_3C`.

A associação de `var_12C` a `Err.Number` é coerente com o contrato VB6 e com o uso explícito de `Err.Number` no chamador. O segundo valor é obtido de outro membro do objeto Err e usado sob o rótulo “Descrição”; a identificação do slot COM é sustentada pelo contexto do objeto Err, mas não se generaliza essa numeração para interfaces COM arbitrárias.

## 2. Conteúdo do relatório de erro

O procedimento concatena campos identificáveis por strings literais:
- `Número do Erro`;
- `Descrição`;
- `Controle interno`;
- `Aplicação/Rotina`, concatenada com o argumento recebido em `arg_C` (`004D8D49–004D8D5A`);
- `Numero da Linha`, usando `rtcGetErl` (`004D8D8F–004D8DA1`);
- `Data e hora`, por `rtcGetPresentDate` (`004D8DD7–004D8E21));
- `Usuário do sistema`, concatenado com o global em `004DC0C0` (`004D8F09–004D8F33`);
- `Nome do Computador`, com chamada a `004D9580` (`004D8F7D–004D8FA5`);
- `MODULO` e `Código do Módulo`, com chamada a `004D96F0` (`004D8FD4–004D9029`).

O código monta uma mensagem composta com esses campos. Este recorte não identifica de forma conclusiva o destino final/apresentação da mensagem; não afirmar que ela foi exibida, gravada ou enviada.

## 3. Relação com AUD-406 e limites de interpretação

AUD-406 registrou que `IniciaRodada` chama `Proc_16_0_4D89D0("frmSorteioRandomico")` e compara o resultado com 3, e depois usa `var_228` para selecionar os desvios 4/5. AUD-407 acrescenta evidência de que a rotina de guard é um construtor de relatório contextual de erro que consulta o objeto Err e inclui nome da rotina, linha, data/hora e metadados de ambiente.

Ainda não se demonstrou, neste trecho, como o valor de retorno 3 é produzido, se ele representa sucesso de exibição/registro, nem a origem de `var_228`. Os slots COM internos do objeto Err não são reinterpretados fora desse contexto. A investigação deve seguir o restante do procedimento e os seus destinos/callers antes de nomear estados ou efeitos.

## 4. Segurança e escopo

Análise estática de desmontagem previamente extraída. Nenhum executável, DLL ou OCX foi carregado/executado. Nenhuma conexão com banco foi aberta; nenhuma procedure SQL ou DML foi executada. Nenhuma alteração em `main`, merge ou promoção de branch foi realizada. Nenhum código C# ou Python foi alterado.
