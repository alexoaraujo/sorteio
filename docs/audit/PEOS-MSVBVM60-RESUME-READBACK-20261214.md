# PEOS — readback inicial da retomada seletiva

Data: 2026-12-14. Branch decompiler. Commit de execução 31aa14b900578a8f14a5727ce35465a3de074f35. Run https://github.com/alexoaraujo/sorteio/actions/runs/49297463438.

## Verificações concluídas
Job baseline 151680586068: SUCCESS. Seis testes unitários aprovados. Reconciliados 19 ZIPs da execução 49293726999; preservados 4.791 pseudocódigos de 4.793 funções indexadas; pendências confirmadas fd05d e 103c99. Artefato resume-baseline ID 16755583138, 29.472 bytes, SHA-256 0cd9b664c2157106e5230ab9b9c7beebf21416a83a2396da0d473d1cd684ea26, ZIP e manifesto interno revalidados. SHA-256 do projeto pai 0cf6c8813d36765cbbdcabb0832686b2a5cedacea769bae3ec4df04a1a461eab. Nenhum original modificado.

## Pendências
Jobs retry fd05d (151680900261), retry 103c99 (151680900366) e analysis (151680900350) em execução no snapshot consultado. Sem declarar PASS antes da recuperação. A vinculação dos novos manifestos ao projeto pai não altera retroativamente a proveniência dos antigos lotes. A cobertura do projeto original e do projeto reanalisado não podem ser fundidas sem evidência de reconciliação. A autoanálise anterior foi parcial; a reanálise está sujeita ao limite de 180s. Mesmo se as duas funções forem recuperadas, o gate de snapshot integral permanece HOLD até a reconciliação do novo projeto. Equivalência e persistência SQL não certificadas.
