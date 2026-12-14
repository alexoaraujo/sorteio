# Revisão de transferência tipada — recortes originais

Base 95add5175c2874cffd098dfdbdbcb3066963593f; blob runtime 794c35890febf980e4d86402a72bb58d83139110. PE ImageBase 66000000h; .text RVA/raw 1000h. Recortes extraídos diretamente do blob base64, sem execução. Não houve decoder completo ou CFG; os recortes incluem funções vizinhas.

## 66050E7C
PUSH ESI; CALL 66050E39 em 66050E7D; MOV ESI,EAX; PUSH 38h; PUSH 8; PUSH ESI; CALL [660010D0]. Se alocação não nula grava heap na base e avança quatro bytes. Em 66050EB4 CALL 660510F8; RET 8 em 66050EBA. Caminho de falha retorna zero. Não inferir ownership integral dos argumentos.

## 6606CAFB e 6606C74D
Prólogos e recortes confirmam acesso ao DWORD descriptor+4, máscara 3Fh e tratamento especial de 660100A0h; retorno 800A017Ch no ramo especial. 6606CAFB tem RET 10h no epílogo inicial compartilhado. 6606C74D RET 14h. Não atribuir nomes aos tipos apenas pelo valor. Não considerar varredura E8 bruta como chamadas alinhadas. Corpos integrais ainda pendentes.

## Próximo
Decoder x86 alinhado e CFG dos dois corpos; 660510F8 e argumentos do snapshot; consumidor +14h, vtable 6606D4F3, GUID host, IStream/0040D8FC, DSX e MethodLinks. 23 DSX, 2 bases pendentes; 1470 previstas/0 executadas. Nenhuma alteração VB6 funcional.
