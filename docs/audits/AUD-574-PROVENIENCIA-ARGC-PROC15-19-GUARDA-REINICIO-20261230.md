# AUD-574 — Proveniência do arg_C em Proc_15_19 e limites da guarda de reinício

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: caffc1ccee9600765e344f12c599dad4492a4435

## Objetivo

Revisar a proveniência do argumento arg_C lido em 0x004BBF23 antes da chamada de sp_RestartaVendaRodada, distinguindo-o de argumentos homônimos em outras rotinas. Usar somente os relatórios e mapas estáticos preservados na branch; não executar o binário nem buscar novamente o dump remoto.

## Fontes documentais examinadas

- AUD-322 — fluxos de interrupção e reinício;
- AUD-323 — Proc_15_19_4BA3C0;
- AUD-388 — callsites de procedures de ciclo de vida;
- AUD-389 — distinção entre confirmação de interrupção e guarda de reinício;
- AUD-392 — leitura signed 16-bit em 0x004BBF23;
- AUD-395/396 — arg_C de IniciaRodada, rotina distinta;
- reconstruction/frmSorteioRandomico-state-map.md.

## Achado 1 — Guarda local em Proc_15_19

A rotina Proc_15_19_4BA3C0 contém:
- leitura do conteúdo apontado por arg_C como WORD com extensão de sinal;
- teste zero/não-zero;
- salto quando zero, suprimindo a chamada SQL;
- chamada ao binder 0x004AAF50 quando não-zero;
- ID_Rodada fornecido separadamente pelo membro Me+0x70.

Conclusão estrita: o argumento é um endereço para valor de 16 bits signed usado como guarda. Não é o ID da rodada.

## Achado 2 — Identidade de arg_C não estabelecida

Os relatórios AUD-322/323 identificam a rotina e seu comportamento, mas não preservam:
- cadeia completa de chamadores de Proc_15_19;
- preparação do segundo argumento por referência;
- atribuições anteriores ao valor apontado;
- descriptor/evento que nomeie a origem;
- mapeamento independente do slot COM imediatamente anterior/posterior.

A árvore Git da branch autorizada não contém o dump integral original frmSorteioRandomico.frm nem a tabela bruta de chamadas/eventos que permita repetir o rastreamento. AUD-392 já registrava que a origem do argumento permanecia pendente.

## Achado 3 — Não confundir com arg_C de IniciaRodada

AUD-395/396 descrevem outro procedimento, IniciaRodada, com um argumento arg_C também passado por referência. Nesse contexto, o argumento participa do predicado (Not arg_C) AND (ID retornado pela consulta = Me.ID_Rodada).

O rótulo arg_C é local à assinatura/frame e pode ser reutilizado pelo decompilador em várias rotinas. Não há evidência de que o arg_C de IniciaRodada seja o mesmo valor, ponteiro, contrato ou semântica do arg_C de Proc_15_19. Não transferir a interpretação de AUD-396 para a guarda em 0x004BBF23.

## Achado 4 — Relação com confirmação de interrupção

AUD-389 documenta uma confirmação explícita de interrupção em Proc_15_18_4B0730, com mensagem e teste de resposta. Essa evidência é independente da guarda de reinício em Proc_15_19.

Portanto, não chamar arg_C de Proc_15_19 de confirmação do usuário, autorização ou flag de interrupção. A confirmação explícita está comprovada em outra rotina.

## Consequência para C# e Python

RoundLifecycleRepository permanece como adaptador fino com método RestartSale. Ele não deve:
- inventar valor default para arg_C;
- assumir que não-zero significa confirmação;
- disparar automaticamente a procedure a partir de um evento não rastreado;
- copiar a guarda para outros métodos sem evidência;
- usar o resultado de rowcount como confirmação de reinício.

Até recuperar a proveniência, qualquer chamador de RestartSale deve permanecer fora da interface operacional. O repositório isolado não define a política de chamada.

## Decisão

A semântica de controle local está comprovada (signed WORD não-zero), mas a proveniência do valor continua desconhecida. A árvore Git não contém a fonte bruta necessária para avançar esta cadeia. Não repetir varreduras; aguardar novo artefato estático autorizado ou fonte decompilada completa.

Nenhum arquivo de código foi alterado.

## Segurança e integridade

Nenhum executável foi iniciado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhuma conexão SQL foi aberta. Nenhuma procedure foi executada. Nenhum banco de produção/Neon foi acessado. Nenhum SQL/DML foi executado. Nenhum build/teste foi executado. Nenhum código VB6/C#/Python foi alterado.

## Próxima etapa — AUD-575

Fazer revisão cruzada do estado dos projetos VB6/C#/Python e de seus contratos de reconstrução para identificar tarefas de documentação ou testes que possam avançar sem o dump ausente, sem acesso a produção e sem execução do runtime. Não alterar comportamento de negócio sem evidência direta. Manter HOLD para a origem de arg_C.
