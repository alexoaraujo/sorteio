# Marco 06 — AlteraConfig: laboratório de compilação

Projeto de prova separado do código recuperado; os dois formulários vazios e o módulo usam nomes confirmados, mas não são reconstrução visual/funcional. Startup Sub Main vazio. Sem referências externas, acesso a banco, registro de DLLs ou execução do original. Não há VB6 licenciado ou VM isolada comprovados neste atendimento.

## Gate de bancada
1. Provisionar VM Windows compatível com VB6 x86, snapshot descartável e rede desabilitada, sem credenciais/SQL de produção. Instalar compilador VB6 a partir de mídia licenciada autorizada; conferir SHA-256 aprovado por operador. Não copiar/registrar DLLs legadas do acervo no host.
2. Executar a validação estática (Python): `python validate_static.py --out static-report.json`.
3. Na VM, após conferir os fontes e o isolamento, executar `./Invoke-VB6Lab.ps1 -VB6Exe <caminho> -ApprovedCompilerSha256 <hash> -OutputDirectory <novo-diretorio> -IsolatedLab -LicensedCompiler`. Os switches são declarações do operador, não prova técnica de isolamento.
4. Repetir com novo diretório e `-Compile` para compilar exclusivamente o projeto de prova. Guardar lab-report.json e compile.log, revisar dados de caminhos locais antes de publicar. Não executar o EXE gerado nem o original nesta fase.
5. Marco 06 só pode ser aprovado após verificação independente do relatório, compilador/runtime e PE x86 gerado. Equivalência continua HOLD. Não usar banco ativo; testes futuros precisam de dados sintéticos.

O workflow 26 verifica exclusivamente estrutura estática e bytes originais em runner hospedado; não instala VB6 nem comprova licença. O roadmap global continua BLOCKED. O stub histórico AlteraConfig.stubs.bas fica intacto: AbreDialogoImpressao e ImprimeNotaAbaixoColorida são nomes de descritores comprovados, não procedimentos certificados.
