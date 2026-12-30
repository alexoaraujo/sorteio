# AUD-539 — ProjectManager e ProjectLocator: limites do bootstrap da Fase A

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 6e8e757f61fe332f2c6b3f60d63e9b042e4dcabb

## Objetivo

Revisar as interfaces de abertura do projeto Ghidra 12.2 na tag oficial Ghidra_12.2_build e determinar se a futura Fase A pode obter ProjectData sem abrir explicitamente o DomainObject que representa MSVBVM60.DLL.

## Fontes examinadas

Leitura estática dos fontes oficiais:
- Ghidra/Framework/Project/src/main/java/ghidra/framework/model/ProjectManager.java
- Ghidra/Framework/Project/src/main/java/ghidra/framework/model/ProjectLocator.java
- Ghidra/Framework/Project/src/main/java/ghidra/framework/model/Project.java

Tag: Ghidra_12.2_build  
Links:
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/Project/src/main/java/ghidra/framework/model/ProjectManager.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/Project/src/main/java/ghidra/framework/model/ProjectLocator.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/Project/src/main/java/ghidra/framework/model/Project.java

Nenhuma distribuição foi instalada e nenhum código foi executado.

## Achados confirmados

### ProjectManager.openProject

A interface declara:
openProject(ProjectLocator projectLocator, boolean doRestore, boolean resetOwner)

A operação abre um projeto e pode lançar NotFoundException, NotOwnerException, LockException e IOException. A assinatura não oferece parâmetro explícito "readOnly" ou "doNotOpenDomainObjects".

doRestore=false evita solicitar restauração durante essa chamada; resetOwner=false evita solicitar reset do proprietário. Nenhum dos dois parâmetros equivale a modo somente leitura e não demonstra que abrir o projeto é livre de qualquer escrita auxiliar.

A interface também declara createProject(...) e deleteProject(...). Essas operações não pertencem à Fase A e são proibidas.

### ProjectLocator

A classe fornece consultas de localização e estado, incluindo getName(), getLocation(), getProjectDir(), getMarkerFile(), getProjectLockFile(), isTransient(), exists() e checkProjectExistence().

exists()/checkProjectExistence() fazem verificações de filesystem, inclusive marker file e diretório de dados. São operações de leitura de filesystem, mas não demonstram por si só que o conteúdo do projeto esteja íntegro ou que o projeto possa ser aberto sem alterações.

getProjectDir() e os métodos correlatos retornam caminhos/arquivos locais; não devem ser usados para seguir links ou caminhos externos. Projetos transitórios/remotos ficam fora do escopo.

### Project

A interface fornece:
- getProjectLocator()
- getOpenData()
- getProjectData()
- getProjectData(ProjectLocator)
- getProjectData(URL)
- getViewedProjectData()

getProjectData() retorna a estrutura ProjectData do projeto ativo. getOpenData() lista DomainFiles atualmente abertos. Essas APIs não são métodos de abertura direta de Program, mas a documentação da interface não garante que abrir o projeto nunca abra ou restaure objetos de domínio por outras rotas.

A presença de MSVBVM60.DLL em getOpenData() será critério de parada. A ausência é evidência limitada ao estado retornado naquele instante, não prova geral de que nenhum objeto tenha sido carregado em memória por outras vias.

## Conclusão técnica

A API separa claramente a abertura do projeto (ProjectManager.openProject) da obtenção de ProjectData e da abertura de DomainObject (DomainFile.getDomainObject e variantes). Assim, a enumeração de metadados pode ser projetada sem chamar explicitamente os métodos de abertura de DomainObject.

Entretanto, a interface openProject não oferece garantia formal de zero escrita nem uma opção que proíba absolutamente toda restauração ou abertura indireta de objetos. Portanto, não é seguro afirmar que o bootstrap real está aprovado apenas com base nas assinaturas.

## Decisão operacional

Fase A permanece HOLD para execução, até definir e validar em ambiente isolado um procedimento de bootstrap que:
1. opere sobre cópia descartável;
2. calcule hashes de todo o contêiner antes/depois;
3. use ProjectLocator somente para verificar localização e existência;
4. abra o projeto apenas com doRestore=false e resetOwner=false, se uma aprovação específica autorizar esse experimento;
5. registre getOpenData() imediatamente após abertura;
6. interrompa se houver qualquer DomainFile inesperado aberto, especialmente o arquivo MSVBVM60.DLL;
7. não chame createProject, deleteProject, save, DomainFile.getDomainObject ou variantes;
8. não execute scripts de análise, ferramentas de decompilação ou carregadores de programa;
9. preserve logs e hashes e descarte a cópia ao final.

Mesmo esse experimento controlado exigirá aprovação específica, pois openProject não promete modo read-only. Nesta auditoria não foi tentado.

## Consequências para a recuperação

Nenhuma evidência nova foi obtida sobre Function Definitions, Function Data, fragmentos, Listing, referências ou body bounds. Ownership de 0xFD06C continua indeterminado. MethCallEngine (0x103C99) e ProcCallEngine (0xFD05D) continuam sem limites de corpo comprovados.

## Segurança e integridade

Nenhum Ghidra foi instalado ou executado. Nenhum projeto foi aberto. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum banco de produção foi acessado. Nenhum workflow, build ou teste foi executado. Nenhuma alteração foi feita nos projetos VB6, C# ou Python.

## Próxima etapa

AUD-540 — avaliar se a cópia do projeto pode ser inspecionada por um parser independente e estritamente read-only sem abrir DomainObject; comparar viabilidade e risco com o bootstrap Ghidra. Não implementar parser nem executar experimento até identificar formato documentado e garantir ausência de mutação.
