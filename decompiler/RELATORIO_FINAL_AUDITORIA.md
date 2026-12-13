# Relatório final da primeira passagem — auditoria PEOS

## Identificação

- Origem analisada: arquivo `Loto.7z` fornecido na conversa.
- Projeto: Sorteio legado.
- Repositório: `alexoaraujo/sorteio`.
- Branch de trabalho: `decompiler`.
- Branch base: `main`.
- Escopo: inventário, integridade, análise estática, strings, metadados PE, desmontagem x86 parcial, SQL e reconstrução documental.

## Resultado executivo

A extração do arquivo foi concluída e 40 arquivos foram inventariados, totalizando 18.528.284 bytes. Os executáveis principais e controles próprios apresentam formato PE32/x86 e evidências fortes de Visual Basic 6 compilado em código nativo.

Foram recuperados nomes de módulos, formulários, eventos, rotinas, variáveis, consultas SQL, tabelas e referências a stored procedures. Assinaturas textuais dos controles ActiveX `ctrlCartela15` e `ctrlPainel` foram preservadas e parcialmente analisadas por desmontagem x86.

## Descobertas principais

1. `Sorteio.exe`: PE32 GUI x86, versão 2.04, runtime `MSVBVM60.DLL`.
2. `AlteraConfig.exe`: PE32 GUI x86, versão 1.04, runtime `MSVBVM60.DLL`.
3. Módulos internos incluem `basSORTEIO`, `RotinasSQL`, `basRotinasBingo` e `Rotinas`.
4. Formulário de sorteio identificado: `frmSorteioRandomico`.
5. Rotinas identificadas: `SortearTodasBolas`, `SortearBola`, `SortearBolaOLD`.
6. Identificadores de estado incluem `matBolasSorteadas`, `QtBolaSorteada`, `NBolaAtual` e `Fl_SorteioEmAndamento`.
7. Tabela `BolasRodada` e procedure `dbo.sp_BolaSorteada` aparecem em evidências SQL.
8. Métodos ActiveX `ctrlCartela15.Inicializa` e `ctrlPainel.Bola` possuem assinaturas e excertos x86 documentados.

## Situação por fase do prompt mestre

| Fase | Situação | Observação |
|---|---|---|
| P0 — inventário e preservação | CONCLUÍDA | 40 arquivos inventariados; SHA-256 calculado |
| P0 — identificação tecnológica | CONCLUÍDA | PE32/x86 e VB6 nativo provável |
| P0 — descompilação integral | BLOQUEADA | Ferramenta VB6/Ghidra/IDA não disponível |
| P0 — reconstrução de Sorteio.exe | PARCIAL | Strings, metadados e desmontagem, sem corpos VB6 |
| P0 — SortearTodasBolas | PARCIAL | Nome e contexto recuperados; algoritmo não recuperado |
| P0 — BolasRodada | PARCIAL | Consultas e procedure referenciada; schema ausente |
| P1 — COM/ActiveX | PARCIAL | Assinaturas textuais e dois métodos desmontados parcialmente |
| P1 — SQL e dependências | PARCIAL | Consultas e nomes referenciados |
| P1 — regras de negócio | BLOQUEADA | Fórmulas e corpos de procedures ausentes |
| P1 — segurança/concorrência | NÃO EXECUTADA | Requer ambiente isolado e banco descartável |
| P2 — equivalência funcional | NÃO EXECUTADA | Requer binário original executável e oráculo de teste |
| P2 — consolidação documental | CONCLUÍDA PARA A PRIMEIRA PASSAGEM | Relatórios e matriz de lacunas publicados |

## Integridade e segurança

- Os originais não foram modificados.
- Nenhum binário foi executado.
- Valores de conexão e credenciais foram omitidos dos relatórios.
- Executáveis, DLLs, OCXs e redistribuíveis de terceiros não foram publicados nesta branch.
- A branch `decompiler` foi criada a partir de `main`; a branch principal não foi alterada.

## Limitações determinantes

Não foram fornecidos fontes VB6, banco SQL Server, schema, stored procedures, backups ou símbolos de depuração. Não foi obtido decompilado VB6 de alto nível. Nomes e comentários originais de variáveis não embutidos no binário não podem ser recuperados apenas com strings.

## Próximos passos necessários

1. Analisar `Sorteio.exe` em Ghidra/IDA com xrefs e CFG.
2. Recuperar corpos das rotinas de sorteio e chamadas ODBC/RPC.
3. Obter schema e procedures SQL em ambiente autorizado.
4. Mapear Type Libraries, CLSIDs, IIDs, DISPIDs e contratos COM.
5. Executar testes de equivalência em VM e banco descartáveis.
6. Atualizar os documentos com cada evidência e classificar divergências.

**Conclusão:** a primeira passagem de engenharia reversa está documentada e versionada. A descompilação integral e a equivalência funcional permanecem pendentes; não se declara recuperação completa do software.


---

## Addendum — segunda passagem estática (2026-12-12)

A branch de auditoria `audit/sorteio-readonly-20261212/docs/audit` foi consultada como evidência adicional. Ela contém o export VB6 `Sorteio.bas`, mapa de objetos `Sorteio.txt`, projeto VDD e reconstruções P0. A presente branch `decompiler` registra as conclusões adicionais sem modificar a branch de auditoria.

### Novas conclusões

1. O corpo em `0x004BC830` inicializa 1..90 e executa Fisher–Yates descendente. A string `SortearTodasBolas` é contexto de erro no VDD; o mapa de objetos chama o corpo `Proc_15_20_4BC830`.
2. O consumidor separado `Proc_15_38_4D0750` incrementa `Me+0x9C`, lê `Me+0x90) e grava a bola atual em `Me+0xA0`.
3. O consumidor chama o binder `Proc_11_0_49EF10` em `0x004D13CF`.
4. O binder executa `sp_SORTEIO` com `CommandType=adCmdStoredProc`; há Execute em `0x0049FC95` e `0x004A08EB`.
5. Os sete parâmetros ADO foram mapeados: 3 Input e 4 Output. O copyback de `Cd_Jogada`, `Qt_JogadoresParaBater`, `Cartela` e `FimRodada` foi confirmado em assembly.
6. `sp_BolaSorteada` é referência binária sem binder-fonte identificado; não é a procedure no caminho confirmado.
7. O inventário aprofundado cobre 20 DLLs, 10 OCXs e `STDOLE2.TLB`; todos os 10 OCXs contêm TypeLib embutida.
8. Foram geradas desmontagens x86 por faixa completa de 25 métodos/acessores públicos dos controles próprios `ctrlCartela15.ocx` e `ctrlPainel.ocx`; o índice está em `10_COMPONENTES/INDICE_DISASSEMBLY_CONTROLES_PROPRIOS.md`.

### Estado revisado dos oito itens pendentes

| Item | Estado atualizado |
|---|---|
| Corpo de `SortearTodasBolas` | Lógica principal reconstruída; fonte VB6 original não recuperada |
| Ghidra integral | Não executado; export VB6 existente e desmontagem GNU objdump disponíveis |
| Nomes de variáveis locais | Não preservados; nomes `var_*` e rótulos analíticos |
| Comentários originais | Não recuperados |
| Métodos ActiveX | Contratos e 25 corpos/acessores públicos desmontados em x86; pseudocódigo de alto nível pendente |
| Procedures/schema SQL | Schema parcial; corpo de `sp_SORTEIO` ausente |
| Equivalência funcional | Não testada; plano publicado |
| DLL/OCX/TLB | Inventário, PE metadata, imports/exports e TypeLibs recuperados; corpos completos pendentes |

### Ferramentas e limites

Ghidra/AnalyzeHeadless não estava instalado no ambiente desta execução. A análise x86 foi realizada com GNU `objdump`, além de `file`, `strings` e leitura de recursos PE. Nenhum binário foi executado. A conclusão continua sendo engenharia reversa estática, não equivalência funcional.
