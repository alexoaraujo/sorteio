# AchaJogoRodadaAtual — efeitos visuais e projeção dos quatro caminhos normais

Base 946776ffe017685add2fbcc6e3ab25c11c1ebcb6. PE 5019e05de395fb5f3878bb2cc6ec959b7fc03f49; DLL 794c35890febf980e4d86402a72bb58d83139110. 47 instruções verificadas diretamente no PE; 10 entradas IAT extraídas dos descritores de importação, ordinais resolvidos pelo export do DLL distribuído. 4 setters _Label +54, IID 33AD4ED9-6699-11CF-B70C-00AA0060D393 em 00419F6C, accessors ObjectInfo +334 lblStatus/+310 lblQtArmado. Nenhuma ativação COM.

## Caminhos e sequência parcial

- 004CE6AD: Beep 004CE6B4, Beep 004CE6C1, MsgBox 004CE748 (style 64, título INICIAR RODADA, texto "Não existem Jogos Cadastrados ou Jogos já realizados para a Rodada !"), salto 004CE76C -> False. Sem setter de Caption nesse bloco.
- 004CEDDE: Beep 004CEDE5/004CEDF2; getter 0583 em 004CEE16; Fields.Item("Descricao"); monta VT_DISPATCH 9 com objeto Field em 004CEF64, rtcLeftCharVar 004CEF75 com 10; __vbaStrVarVal 004CEF83; Caption lblStatus 004CEF99; DoEvents 004CF018; False. Não limpa lblQtArmado.
- 004CF6F2: getter 04E1 em 004CF710; Fields.Item("Descricao"); monta VT_DISPATCH 9 em 004CF85E, rtcLeftCharVar 004CF86F com 10; __vbaStrVarVal 004CF87D; Caption lblStatus 004CF893; depois lblQtArmado.Caption = "" em 004CF946; True.
- 004CF995: lblStatus.Caption = "Sem Jogo" em 004CF9D0; True; não limpa lblQtArmado.
- Os dois caminhos com Left usam objeto Field no Variant, não chamada explícita +34 Field.Value nesse recorte. Coerção de propriedade padrão fortemente candidata, não certificada para Null/objeto sem default. A descrição não é a mesma fonte nos dois caminhos. A projeção recebe String já resolvida, usa Left$ apenas para domínio normal; não substitui a coerção nativa.
- 004CF553 grava Long +7C antes do gate do cadastro (004CF6EC). Ordem anterior preservada: consulta de rodada, binder 004A9530, DSX 04F1, teste 255, consulta de cadastro, atualização de estado, gate e efeitos visuais. Não foi conectado a banco nem formulário original.

## Implementação isolada

JogoProjecaoVisual recebe VA da entrada de um dos quatro blocos, descrição sintética, legendas ByRef e trilha textual de efeitos. Retorna Variant Boolean; fora do domínio Err.Raise 5 (convenção do adaptador). A trilha registra ordem relativa dos efeitos, não simula Beep/MsgBox/DoEvents, falhas COM ou reentrância. JogoDescricaoRecordset distingue origens 0583/04E1. 18 novas asserções declarativas na suíte existente, inclusive preservação das legendas e rejeição de VA desconhecida. 14 verificações estáticas aprovadas. Sem compilação VB6, execução SQL, PE ou runtime. Nenhuma nova chamada DSX, 23 pendentes. Código 255 continua sem significado de negócio independente. Cobertura dos 142 procedimentos inalterada; originais preservados.
