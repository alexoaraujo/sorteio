# Revisão basRotinasBingo e constantes VBGuard

Base: 0c714a9fd0d1608da4b22845d85bc6c457230e2a. Listing decompiler/02_CODIGO_RECUPERADO/basRotinasBingo.bas blob 5ac2c72553da4c0ed3111c2d7a8dc7252e4cfb1d. PE main Sorteio/Sorteio.exe blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49, image base 00400000. Leitura direta da tabela e BSTR via mapeamento de seções PE. Demais instruções provenientes do listing, não nova desmontagem integral.

## 00485DD0 IniVarConexao
Nome no handler 00486C0A. Cria objeto global 004DC0D4 (00485E30/3C), compara Trim de 004DC0C4 com BSTR vazio e atribui LOTO (00485E68..00485EBF). GetSetting de FromName/FromAddress/RemoteHost seguido por SaveSetting (00485F20..00486075). Lê User e Password (004860D6/00486143); somente Len(User)=0 aciona ramo de fallback dos dois (00486164/6C). Server e Database usam Len (00486300/004863C1), assim como StrConexao (00486481). Montagem de connection string e substituições via InStr/UCase/Left/Mid e 004AE070 (00486496..00486B27); duas chamadas finais a 004AE070 em 00486B85/00486BEC. Recorte apenas cinco decisões booleanas; não replica valores de credenciais, não consulta registro, não monta string operacional, não chama COM nem transforma segredos. Sem certificação de ordem completa das gravações.

## 00486EA0 DescJogada
ByRef Word lido em 00486EFE, comparações com 10,11,254,1,255,0 respectivamente em 00486F1A/4F/84/B9/EB e 0048701A. BSTRs confirmados diretamente no PE: 0041BEA0 Quina; 0041BEB0 Loto; 0041BEC0 Cancel.; 0041B7E4 Em Venda; 0041BED4 Encerrada; 0041BEEC Proces. Pré-Venda. Sem ramo default explícito, retorno string vazia no modelo. Handler 00487044, Resume 00487223/34; não executado.

## 004872C0 DescTipoRodada
ByRef DWORD 0048731E, teste unsigned acima de 4 em 00487339, jump table 0048763A confirmada no PE: 0048734E, 00487365, 0048737C, 00487393, 004873AA. BSTRs 0041BF38 Teste, 0041BF48 Especial, 0041BF60 Padrão, 0041BF74 Prêmio Garantido, 0041BF9C Especial (Prêmio Garantido). Fora de 0..4 modelo retorna vazio. Handler 004873CB, Resume 004875AA/BB; não executado. ChrW preserva acentos em BAS ASCII.

## 00487650 RodadaEmPausa
004876B1 VT_BYREF|VT_I4 para chamada 004A25E0 em 004876C2; binder RsPausaCacheRecuperado retorna clone. Slot +50 (004876E9) candidato EOF, resultado Word não zero -> False (00487739), sem alterar saídas; zero -> True (0048774B), +54 Fields, +28 Item com UsuPausa e +34 Value; string para arg_C em 004878A6. Repete Fields/Item/Value para Dt_Pausa; __vbaDateVar em 00487A12 e escrita real8 em arg_10 em 00487A1B. Mock usa EOF e Fields.Item.Value sem reproduzir HRESULT, handler ou ABI; erro no segundo campo pode preservar a primeira escrita. Nome handler 00487A45; Resume 00487C24/35. Recorte recebe recordset já aberto, não faz chamada SQL.

## 004D96F0 — complemento
BSTRs PE 00418F58 = string vazia, 0041B904 = ponto e vírgula, 004230DC = igual. O novo wrapper VBGuardConsultaNativaRecorte usa os delimitadores confirmados e ramo vazio observado em 004D97D2/004D97FB. Mantém o helper anterior genérico para compatibilidade; getters +14/+E8 continuam sem identificação definitiva.

Quatro novos recortes parciais e um complemento de recorte anterior. 23 novas avaliações previstas, sem compilação VB6 ou execução do original. A validação de constantes não equivale à validação funcional. Não usar configurações ou credenciais de produção.
