# Retomada — auditoria estática DSX e receptores

Data: 2026-12-18  
Branch: decompiler

## Estado recuperado antes da nova execução

O artefato mais recente de inventário, workflow run 50206105175 / artifact 17186229203, foi baixado e verificado localmente:
- SHA-256 do ZIP: b20da4628013074b56a9b9c36458a63dfbcc4c8edd80906e4d02da7893751693
- SQLite: PRAGMA integrity_check = ok
- 142 procedimentos / componentes lógicos
- 34 comandos DSX e 79 parâmetros
- 11 comandos DSX com chamadas estáticas corroboradas; 23 ainda inconclusivos
- 1.416 assertion sites indexados
- 0 execução de binários, 0 compilação, 0 equivalência certificada
- SHA-256 de Sorteio.exe no inventário: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3

A cobertura foi atualizada em relação ao relatório documental anterior: o catálogo V2 tem 32 call sites distribuídos por 11 DISPIDs (não apenas os 9 DISPIDs da revisão inicial). As chamadas adicionais são de qryBuscaJogoRodada (DISPID 04D6) e qryBuscaCadJogada (04DC), ambas em AchaJogoRodadaAtual.

## Hipóteses que permanecem não comprovadas

- 23 comandos sem call site/receptor designer corroborado.
- Os binders independentes 004A11E0, 004A9530, 004A7BA0 e 004A4860 não são automaticamente chamadas dos objetos DSX.
- Ocorrências textuais de nomes e proximidade de PUSH/CALL não bastam para confirmar receptor, identidade de objeto, fluxo de dados ou execução.
- O runtime MSDERUN/MSVBVM60, os MethodLinks e o descritor de stream exigem def-use e identidade do receptor; não promover candidatos apenas por proximidade.

## Execução focada autorizada por esta alteração

O push deste arquivo aciona o workflow existente `.github/workflows/11-dsx-resolution.yml`. Esse workflow verifica bytes e identidades de Sorteio.exe, MSVBVM60.DLL e MSDERUN.DLL, cadeia rel32, vtable IStream, candidatos por operandos e fila dos 23 pendentes. O próprio script declara que não promove candidatos a chamadas sem prova semântica.

## Critérios de aceitação

1. Testes unitários PASS.
2. Identidade/hash dos binários e do artefato-fonte PASS.
3. Integridade SQLite PASS.
4. Toda nova referência classificada como candidata, salvo evidência independente de receptor/def-use.
5. Contagem de novos call sites confirmados permanece zero se não houver prova de receptor.
6. Binários originais e históricos permanecem imutáveis.
