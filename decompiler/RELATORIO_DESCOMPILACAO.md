# Relatório de descompilação — primeira passagem

## Escopo executado

- Extração do arquivo `Loto.7z` para diretório de trabalho separado.
- Inventário de 40 arquivos extraídos e geração de SHA-256.
- Identificação PE32/x86 dos principais EXEs e OCXs.
- Identificação do runtime VB6 por importação de `MSVBVM60.DLL` e referências `__vba*`.
- Extração de strings ASCII e UTF-16LE.
- Extração de nomes de módulos, formulários, eventos, variáveis, tabelas, SQL e procedures.
- Desmontagem x86 com GNU objdump dos executáveis e controles disponíveis.
- Análise de trechos dos métodos `ctrlCartela15.Inicializa` e `ctrlPainel.Bola`.
- Reconstrução documental de assinaturas ActiveX e pseudocódigo conservador.

## Resultados por artefato

| Artefato | Resultado | Limitação |
|---|---|---|
| `Sorteio.exe` | PE32 x86, VB6 nativo provável, versão 2.04, strings e SQL extraídos | Corpo VB6 não decompilado |
| `AlteraConfig.exe` | PE32 x86, runtime VB6, versão 1.04, nomes de eventos e configuração extraídos | Corpo VB6 não decompilado |
| `ctrlCartela15.ocx` | Metadados de métodos, assinaturas e trecho x86 de `Inicializa` | Tipos e propriedades COM incompletos |
| `ctrlPainel.ocx` | Metadados de métodos, assinaturas e trecho x86 de `Bola` | Semântica visual e nomes de propriedades não resolvidos |
| Outras DLLs/OCXs | Inventariadas, hashes e metadados PE | Não analisadas individualmente em profundidade |

## Ferramentas efetivamente utilizadas

- `file` para identificação de formatos.
- GNU `objdump` para metadados e desmontagem x86.
- GNU `strings` para extração ASCII e UTF-16LE.
- SHA-256 para integridade.

Ghidra, IDA, dnSpy, ILSpy, VB Decompiler e ambiente Windows não estavam disponíveis nesta execução. Portanto, não se afirma que houve decompilação completa de VB6 nativo.

## Classificação de recuperação

- **Recuperado:** strings, nomes de rotinas, nomes de módulos/formulários, consultas SQL embutidas, metadados PE, assinaturas exportadas dos dumps e instruções x86 efetivamente presentes nos excertos.
- **Reconstruído:** pseudocódigo limitado derivado do fluxo de instruções, estrutura provável e stubs com comentários de auditoria.
- **Inferido:** interpretação semântica de nomes, relações prováveis entre módulos e fluxo de rodada.
- **Pendente:** corpos completos de funções, tipos originais, comentários originais, projeto VB6, schema SQL e procedures do servidor.

## Resultado

Esta é uma primeira passagem de engenharia reversa estática. Não é um projeto VB6 recompilável e não comprova equivalência funcional. Consulte `07_LACUNAS/LACUNAS_E_LIMITACOES.md` e `06_TESTES/MATRIZ_EVIDENCIAS.md`.


## Evidência adicional: export VB Decompiler

A auditoria posterior identificou na branch `audit/sorteio-readonly-20261212` um export VB Decompiler composto por `Sorteio.bas`, `Sorteio.txt` e `Sorteio.vdd`. Esse export foi usado para mapear procedimentos e endereços, incluindo `Proc_15_20_4BC830`, `Proc_15_38_4D0750` e `Proc_11_0_49EF10`.

O export não deve ser confundido com fonte original: nomes locais aparecem como `var_*`, procedures como `Proc_*` e comentários originais não estão disponíveis. A análise Ghidra continua pendente; a desmontagem x86 desta sessão usa GNU `objdump`.
