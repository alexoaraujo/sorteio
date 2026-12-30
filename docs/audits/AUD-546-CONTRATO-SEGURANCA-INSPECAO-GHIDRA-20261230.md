# AUD-546 — Contrato mínimo de segurança para futura inspeção do banco Ghidra

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 14e13ae2d47e585b00f746cd5f61d08ebe968d00

## Objetivo

Consolidar requisitos, riscos residuais e critérios de parada para eventual inspeção do banco Ghidra preservado, comparando leitor DBHandle sem ProgramDB e abertura ProgramDB IMMUTABLE. Esta auditoria é somente documental; nenhuma alternativa será executada.

## Base técnica

Relatórios relacionados:
- AUD-527/528: estrutura do contêiner e hashes do banco preservado;
- AUD-529/530: ausência de runtime Ghidra disponível e workflow histórico proibido por carregar/processar a DLL;
- AUD-531/533/535/537/538/539: limites de ProjectData/DomainFile e APIs metadata-only;
- AUD-540: DBHandle/Database e riscos do subsistema DB;
- AUD-541/542: schemas lógicos de Function Data, Symbols, SCOPE ADDRESSES e AddressMap;
- AUD-543: dependências de ProgramDB e managers;
- AUD-544/545: metadados necessários e limites do catálogo de projeto.

## Alternativa A — DBHandle/Database sem ProgramDB

### Benefícios potenciais
- Pode consultar tabelas de baixo nível sem instanciar o modelo ProgramDB.
- Evita diretamente a construção de ListingDB, FunctionManagerDB, SymbolManager, NamespaceManager e demais managers de ProgramDB.
- Poderia limitar o escopo às tabelas "Program", "Symbols", "Function Data", "SCOPE ADDRESSES" e "ADDRESS MAP".

### Riscos e lacunas
- DBHandle/Database pertencem ao subsistema interno de armazenamento Ghidra; não são parser independente nem formato estável documentado para terceiros.
- A abertura passa por Database/LocalManagedBufferFile e requer confirmação exata de read-only, locks, arquivos auxiliares e ciclo de vida.
- O modo de abertura do arquivo GBF não garante, isoladamente, que Database não crie/remova arquivos de controle ou sidecars em outros caminhos.
- A decodificação exige schemas e versões reais, AddressFactory correto, AddressMap, regras de espaços/overlays, tipos de campo e índices.
- A tabela "Program" deve ser lida antes de construir AddressFactory, mas o leitor deve evitar qualquer rota de criação de tabela, upgrade, repair ou save.
- Não foi demonstrado que um DBHandle genérico seja suficiente para abrir o projeto específico sem adaptações/migrações.

### Decisão
Não executar nesta etapa. Se futuramente autorizada, somente em cópia descartável e com revisão prévia do código exato da distribuição 12.2 para provar o caminho de abertura não-mutável.

## Alternativa B — ProgramDB em OpenMode.IMMUTABLE

### Benefícios potenciais
- API de alto nível oferece managers já integrados e conversão correta de símbolos, namespaces, corpos e endereços.
- A semântica de FunctionDB.getBody() e NamespaceManager.getAddressSet() fica disponível sem reimplementar os adapters.

### Riscos e incompatibilidades
- O construtor ProgramDB instancia o modelo completo de programa e managers.
- O construtor inicia transação de criação e inicializa metadados, AddressMap, ListingDB, change set e managers.
- IMMUTABLE não significa "não abrir Program"; significa que o objeto aberto não deve ser modificado pela API de mutação.
- A inicialização pode percorrer adapters e caminhos de compatibilidade de versões. O comportamento exato de cada adapter precisa ser validado.
- Viola a restrição operacional atual de não abrir ProgramDB, ainda que seja possível reduzir risco de escrita.

### Decisão
Não executar enquanto a proibição de abrir o programa permanecer. IMMUTABLE não é autorização implícita nem substituto de uma inspeção metadata-only.

## Pré-condições obrigatórias para qualquer autorização futura

1. Autorização explícita e delimitada para uma das alternativas, sem interpretar autorização genérica de "continuar" como permissão para abrir o banco.
2. Cópia descartável integral do projeto, nunca o original; registrar hashes SHA-256 e inventário de todos os arquivos antes.
3. Runtime Ghidra 12.2_PUBLIC exato, com hash do pacote validado conforme o instalador documentado, e JDK compatível.
4. Revisão estática do caminho de abertura e de todas as rotas indiretas de escrita, upgrade, repair, lock e criação de sidecar.
5. Diretório original montado como somente leitura; cópia descartável com snapshot recuperável.
6. Proibir explicitamente OpenMode.UPGRADE, rotinas repair, save, transações de alteração, criação de tabelas e chamadas mutadoras.
7. Definir previamente a whitelist de tabelas/consultas e os endereços-alvo: 0x103C99, 0xFD05D e 0xFD06C.
8. Registrar logs completos, versão/schema efetivos, erros, arquivos criados/removidos e estado final.
9. Comparar hashes e inventário depois; qualquer alteração inesperada, lock persistente ou sidecar não previsto causa interrupção e descarte da cópia.
10. Não carregar a DLL por workflow de recovery, importação, análise headless ou qualquer caminho de processamento do programa enquanto a proibição permanecer.

## Dados mínimos que uma inspeção futura precisaria recuperar

- Program map: DB Version, Language ID, Language Version, Compiler Spec ID e Image Offset.
- Address space definitions e overlay records.
- Schema/version de Symbols, Function Data, SCOPE ADDRESSES e ADDRESS MAP.
- Símbolo de função: Key, tipo, endereço e namespace.
- Intervalos SCOPE ADDRESSES associados ao ID da função, incluindo todos os registros e seus extremos.
- Tradução de todos os extremos pela AddressMap correta.
- Relação entre os intervalos e o endereço 0xFD06C.
- Evidência de consistência: intervalo não truncado, espaço correto, ausência de conflito e compatibilidade do schema.

Não basta recuperar uma linha isolada ou converter longs em hex. O resultado precisa manter proveniência de cada registro, chave, versão e conversão de endereço.

## Critérios de aceitação da futura evidência

Uma conclusão sobre ownership de 0xFD06C só poderá ser registrada se:
- o símbolo ProcCallEngine estiver identificado sem ambiguidade;
- o conjunto completo de intervalos do corpo estiver decodificado;
- a tradução de endereços for reproduzível com Language/CompilerSpec/Image Offset e AddressMap confirmados;
- 0xFD06C for comparado ao conjunto de intervalos no mesmo espaço de endereço;
- os dados brutos e as conversões forem preservados para revisão independente.

Até isso ocorrer, manter "ownership desconhecido". Não atribuir o endereço à função por proximidade numérica, fluxo de controle parcial ou nomes de funções vizinhas.

## Estado e decisão

HOLD. Nenhuma alternativa foi executada ou aprovada. A próxima operação permitida continua sendo análise documental estática ou preparação de plano. Uma autorização explícita separada seria necessária para abrir DBHandle ou ProgramDB, mesmo em cópia descartável.

## Segurança e integridade

Nenhum banco foi aberto. Nenhum DBHandle/ProgramDB foi instanciado. Nenhum parser foi implementado/executado. Nenhum arquivo foi alterado fora deste relatório. Nenhum Ghidra foi instalado/executado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum workflow, build ou teste foi executado. Nenhum banco de produção foi acessado. VB6, C# e Python permanecem inalterados.

## Próxima etapa — AUD-547

Consolidar os achados AUD-516 a AUD-546 em uma matriz de evidências e pendências, separando fatos confirmados, hipóteses descartadas, limitações e decisões HOLD. A matriz deve orientar o próximo ciclo sem repetir varreduras históricas nem executar operações bloqueadas.
