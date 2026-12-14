# Integração residual P0



## 2026-12-14 — custódia histórica aprovada / integração residual
Base 257207e. Run 49323765681: 49/49 archives verificados e 41/42 checkpoints, artifact 16772113419 SHA-256 9e24529d3d589faacc4ebe045c66481fb3b457ba50c6524f7ac906661914a7d7. Inventário e MDAC aprovados. Única fase ausente: MSVBVM60 decompilation. Novo workflow 09 usa projeto histórico fixado para RVAs fd05d/103c99, estilos decompile/normalize em jobs separados; valida bytes PE das instruções e preserva status de candidato. Integração de SQLite e grafos COM/DSX usa apenas artifacts auditados e verifica hashes locais; snapshots runtime permanecem separados. 23 DSX inconclusivos; não promover resolução nem equivalência. Próximo: verificar execução, resultados residuais e resolver def-use de receptores COM/DSX e MethodLinks +6F8/+6FC. Não repetir fases aprovadas.

O job de integração é independente da recuperação residual. Os quatro jobs de recuperação tentam dois RVAs em dois estilos, no mesmo projeto histórico fixado, sem reanalisar o binário inteiro. `normalize` não é substituto de pseudocódigo integral; nenhuma saída promove L7. O relatório do delta de snapshot diferente é mantido separado. O SQLite integrado é um índice regenerável e não substitui CSVs canônicos. O manifesto de continuidade pode evoluir; os demais arquivos de evidência indexados devem conservar SHA-256. O gate de completude permanece HOLD até validação explícita.
