# Marco 05 — revisão 3: matriz de descritores de configuração
CI 24 49377621530 PASS; ZIP 16803495325 conferido independentemente (SHA-256 6491218dd0a1e10eb279494a90ab48cd4290c5381467f4a80e083b4d32888eb1). 14 thunks, oito links, seis nomes candidatos, quatro sites +704, quatro exports, zero destinos de slot confirmados.
## 0040B130
Thunk 00403C86; nome original ainda desconhecido. Redim (B1DE), dez pares alternados de nome e campo (índices 0..19, VT_BYREF|VT_BSTR para nove e VT_BYREF|VT_I2 para Cd_Cliente). EDI carregado com IAT 0040119C (__vbaVarCopy); chamadas alternadas ao IAT 004010AC (__vbaVarZero). rtcArray ordinal 601 em B575, Erase em B580, VarMove com global 0040E038 em B58E, ret 4 em B5C4. A matriz é descriptor de configuração, não prova leitura/gravação do Registro. A relação entre os pares e consumidores posteriores permanece pendente.
- Nm_Server: campo +34h, tipo 4008
- Nm_Database: campo +38h, tipo 4008
- User: campo +3Ch, tipo 4008
- Password: campo +40h, tipo 4008
- StrConexao: campo +44h, tipo 4008
- AbreDialogoImpressao: campo +48h, tipo 4008
- ImprimeNotaAbaixoColorida: campo +4Ch, tipo 4008
- PathFotos: campo +50h, tipo 4008
- LayOutPlano: campo +54h, tipo 4008
- Cd_Cliente: campo +58h, tipo 4002
Quatro novas chaves no inventário de descritores (não no inventário de 14 chaves Get/Save): AbreDialogoImpressao, ImprimeNotaAbaixoColorida, PathFotos, LayOutPlano. O cruzamento dbBingo permanece sem comprovação de SQL direto.
## Descritores e CRIPTO
Seis ponteiros originais verificados: 402D8C/406ED4 -> 406F94; 406F98 -> 402D80; 4026EC/406EDC -> 406FD4; 406FD8 -> 4026E0. Isso demonstra ligações de descritores, não a instalação da vtable ou os destinos +704/+6F8/+6FC. A instrução XOR de CRIPTO em 40A772 é confirmada; transformação completa e argumentos opcionais não certificados. Não divulgar valores históricos de credenciais.
## Validação
62 instruções selecionadas (50 nos pares, 12 adicionais), dez nomes UTF-16 e seis ponteiros confrontados em leitura do blob Git original; export rtcArray corroborado pelo contrato MSVBVM60. Novo script Python e workflow 25 publicados para reprodução; CI pendente. Nenhum binário executado, nenhum banco modificado. Marco 05 continua PARTIAL.
