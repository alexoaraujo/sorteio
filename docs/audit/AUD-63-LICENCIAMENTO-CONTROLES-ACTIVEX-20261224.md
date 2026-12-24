# AUD-63 — Bloqueio de licenciamento dos controles ActiveX e proveniência do instalador
Data: 2026-12-24

## Escopo e preservação
Inspeção estática de strings, metadados, Registro x86 e mídia de instalação original. Nenhum arquivo original, licença, chave de Registro ou executável foi alterado. Não foram extraídas chaves de licença nem tentadas ativações.

## Evidência de licenciamento nos binários
- `ssa3d30.ocx` (3.02.0005, SHA-256 `455461CA3F246C07F8B7F8C1E56719E7B21F5FF0D30710D857F1E2DA7E733845`) contém mensagens explícitas `Unlicensed Copy`, `For Demo Use Only` e informa que executáveis criados com a cópia não licenciada exibem uma tela de notificação.
- `ssdw3bo.ocx` (3.13.0021, SHA-256 `252848027D55415F24BACD84954F920DCFC4423D229824A9777AF460AFB4AADE`) contém `Unlicensed Copy - For Demo Use Only` e `Non-Activated Copy - For Temporary Use Only`, com texto restringindo o uso à avaliação/tempo temporário.
- `titime6.ocx` (6.0.1.1, SHA-256 `FC028BAB1BEB7EC67146B54FAFB8EBEC3D23C4DF8FD5F858E9EC3AE5D8FFDF5E`), `tidate6.ocx` (6.0.1.1, SHA-256 `916D58EB77DB1B587431FB49F92B97311DDF8B73A3CCD3EA7AE91EA002CE7ECD`) e `tinumb6.ocx` (6.0.1.1, SHA-256 `1FFFF220DC8924E2C79DE70CDA16FED222ED9BDFC4318707C13E50172960E69D`) contêm mensagens de chave de licença corrompida, controle não licenciado para a máquina e referência à área de Registro `Licenses\\%s`.
- A visão Registry32 `HKCR\\Licenses` tem 30 subchaves, mas não foram encontradas subchaves com os GUIDs identificadores encontrados nas strings dos três controles Apex. Isso é compatível com licença de design-time ausente; não prova que não exista uma licença por outro mecanismo.

## Proveniência do pacote original
- `D:\\projeto_new\\projeto\\original\\Loto\\Sorteio\\SETUP.LST` lista os mesmos arquivos OCX, com versões e tamanhos idênticos aos binários analisados.
- `Sorteio.CAB` contém 35 arquivos; a listagem inclui `ssa3d30.ocx`, `ssdw3bo.ocx`, `titime6.ocx`, `tidate6.ocx`, `tinumb6.ocx`, `todg6.ocx`, mas não lista arquivo separado `.lic` ou `.key`.
- As cópias em `Loto\\Sorteio\\Sorteio` e `Loto\\Gerencial\\gerencial` têm hashes exatamente iguais aos arquivos do staging para os seis controles comparados. Não foi encontrada uma variante licenciada entre essas cópias.
- Busca por `*.lic` e `*.key` em `D:\\Ghidra_Loto` e no workbench legado não retornou arquivos. A busca ampla em `D:\\projeto_new` foi limitada por timeout e não permite afirmar ausência global.

## Testes de build isolados
- Um projeto mínimo com módulo `Sub Main` (sem Object/OCX) compilou com sucesso: `ModuleSmoke.exe`, 16.384 bytes.
- Um projeto mínimo baseado em `frmFundo.frm` e seu `.frx` compilou com sucesso: `FundoSmoke.exe`, 36.864 bytes.
- Testes com referências VBP Object para Threed e TDBDate falharam com `Must have startup form or Sub Main()`, apesar de o projeto módulo-only sem Object compilar. A ativação COM de `Threed.SSPanel` e `Threed.SSCommand` via cscript x86 retornou sucesso. Isso separa o funcionamento básico do compilador e a ativação COM runtime do carregamento de componentes/licenças/TypeLib no ambiente de design.
- Não foi produzido executável funcional do projeto Sorteio nem do candidato sem designer.

## Diagnóstico
O bloqueio ActiveX tem pelo menos duas dimensões:
1. Binários Sheridan/SSDataWidgets com marcações internas de avaliação/não ativados.
2. Controles Apex com verificações explícitas de licença por máquina, sem os identificadores correspondentes localizados na visão Registry32.

A elevação administrativa, por si só, não transforma cópias de demonstração em versões licenciadas. Não é apropriado fabricar chaves, importar licenças de outra máquina ou remover verificações.

## Caminhos legítimos
1. Se o titular possuir licenças, obter do fornecedor/arquivo corporativo a mídia licenciada e os instaladores/arquivos de licença correspondentes; validar assinatura, versão, arquitetura e contrato antes de instalação oficial elevada.
2. Se não houver licenças disponíveis, reconstruir a UI removendo as dependências não licenciadas: substituir painéis/botões por controles nativos VB6, campos de data/hora/número por TextBox/validação, combos por ComboBox e grade por controle legalmente licenciado ou implementação própria. Preservar os contratos de dados e lógica de negócio, não o binário proprietário.
3. Manter Data Environment como bloqueio separado: sua classe designer Microsoft continua sem registro; reparar por Setup oficial em VM/snapshot ou sessão administrativa legítima, preservando MSDERUN.DLL 6.00.8804.

## Estado
- Licenciamento dos controles: bloqueio confirmado nos binários analisados.
- Cópia licenciada local encontrada: nenhuma nas pastas comparadas.
- Compilador VB6 base: PASS em projetos mínimos sem ActiveX.
- Build integral Sorteio: BLOQUEADO.
- Nenhum original ou banco foi modificado.
