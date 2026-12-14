# Marco 05 — revisão 9: quatro etapas residuais
CI histórica 49387914336/49387914173 PASS; ZIP 16807240470 revalidado. Recortes locais: 144 instruções/344 bytes contíguos, 144 concordantes Capstone/objdump. Sete regiões e hashes no JSON. Novo verificador compara diretamente os bytes PE originais em CI; ainda não executado.

## 2 — seletor
660E408D: count assinado, pesquisa do primeiro label em registros de 8 bytes; destino inicial 0 permanece se não houver correspondência. Atualiza contexto +18 e flag 2 em +10; chama 66103DAC com destino, EBP calculado, ESP e callback 660E3FD3. Chamador 660E3DD6 separa -2, -1, 0. Não comprova alcançabilidade de destino nulo em execução real; faltam invariantes do chamador.

## 4 — unwind
660E3F47: cinco argumentos/RET 14h, 3 chamadores diretos. Predicados locais: primeiro callback se (a5 != 0 e flag 8) ou (a4 != 0 e flag 4); segundo se a3 != 0 e flag 2. Frame pequeno se -12 <= word assinado +2 <= 4. Frame grande salva estado e o restaura na saída se condição final mantida; callback pode alterar estado. 66103D95 restaura EBP para callback, preserva registradores e retorna RET 8. Sem prova de efeitos/validade dos callbacks ou unwind excepcional integral.

## 10 — matriz
Busca de operandos absolutos no código linear 4071E0–40D7A0, intervalo global 40E000–40E098 exclusivo: 17 ocorrências, 1 em 40E038 (B589, atribuição já conhecida), 12 em 40E054, 4 em 40E024. Não exclui referências relativas, calculadas ou indiretas. Consumidores comprovados=0.

## 11 — fronteira SQL
116 entradas da tabela de importação PE, todas MSVBVM60.DLL, nenhuma importação SQL direta. Isso não exclui acesso indireto por COM ou DLL carregada em runtime. Export dbBingo.sql 3148 linhas: zero ocorrências dos sete nomes testados e zero CREATE PROC/VIEW/FUNCTION/TRIGGER pelo filtro ancorado. PARAMEMPRESA.CD_CLIENTE e CadFranquia.Cd_Franquia candidatos nominais, sem ligação por dados. Nenhum banco ativo consultado.

Quatro etapas continuam parciais; 7/11 estáticas permanecem resolvidas. Nenhuma execução original, alteração SQL ou equivalência certificada.
