# Evidência ADO 2.5

Commit de origem: a855723d0f64cf2cadeee366625f72669f67e838

MSADO15.DLL: 487696 bytes, PE x86, SHA-256 recalculado 754d488ff976343d4dd102b785a4274666c58c837e0bec84ca8f507d47527726, igual ao manifesto.

TYPELIB/1/1033: offset 390552 (0x5F598), 68704 bytes, MSFT, versão 2.5 (header 0x00050002), 95 typeinfos (0x5f). SHA-256 527f159c2cb2a749027f19c5d48262e2447218fc09285277291ab3fd2d100410.

Extração estática, sem executar ou registrar DLL. Manifesto contém 155 arquivos; somente a DLL foi revalidada criptograficamente nesta revisão. Consultas de Actions por push e workflow_dispatch para o commit não retornaram runs. Próximo ponto: validar todos os hashes, decodificar typeinfos, IIDs, DISPIDs e offsets de vtable e correlacionar os 23 comandos pendentes do DataEnvironment. Não afirmar equivalência funcional antes dos testes.
