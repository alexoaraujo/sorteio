# Auditoria recursiva e validação direcionada — Sorteio
Data: 2026-12-24
Escopo: inventário de `C:\loto` e `D:\Ghidra_Loto`, proveniência de `basSenhaMes` e execução direcionada dos testes Python.

## 1. Inventário recursivo

A varredura recursiva registrou **4.918 arquivos**, totalizando **264.334.192 bytes** (aprox. 252 MiB), nos dois diretórios solicitados:

- `C:\loto`: 2 arquivos — `Sorteio.exe` (909.312 bytes) e `asas.rpt` (257 bytes).
- `D:\Ghidra_Loto`: 4.916 arquivos em múltiplas pastas de trabalho, análise, histórico, dependências e cópias de repositórios.

Contagem por extensão em `D:\Ghidra_Loto`:
- 234 `.bas`
- 69 `.frm`
- 55 `.frx`
- 23 `.vbp`
- 7 `.dsr` e 6 `.dsx`
- 304 `.sql`
- 481 `.json`, 782 `.md`, 369 `.py`, 472 `.yml`, entre outras.

Arquivos completos de evidência:
- `_inventario_recursivo_20261224/inventario.csv`
- `_inventario_recursivo_20261224/resumo.txt`
- `_inventario_recursivo_20261224/fontes_vb6_hash.csv`

**Limite:** inventário de arquivos e metadados; não significa que cada arquivo foi semanticamente analisado. O diretório de trabalho contém muitas cópias, artefatos de Ghidra, caches, dependências e históricos; não tratar a contagem bruta como tamanho do código-fonte do produto.

## 2. Proveniência de basSenhaMes

Foram confirmadas três representações distintas do módulo:

| Artefato | Linhas | Bytes | SHA-256 | Classificação |
|---|---:|---:|---|---|
| `decompiler/02_CODIGO_RECUPERADO/basSenhaMes.bas` | 6.277 | 215.693 | `9DB3EB9538FC2FB33BC9587F5EDA1837402C72C6E7153159FD413321D6CE7719` | Export desassemblado/instruções x86 |
| `decompiler/vb decompiler/basSenhaMes.bas` | 1.617 | 62.185 | `83EAD15EF8CBB61F56C27736FAEAC488647D75C41DFE24F8455297114827D000` | Export histórico decompilado; hash idêntico ao snapshot histórico de 2026-12-14 |
| `sorteio/basSenhaMes.bas` | 625 | 25.681 | `D30824F232B9D6074723C33625CEBC56948F5E4CEFA73025C191DCDBB1CCFD3F` | Pseudocódigo estruturado de reconstrução |

Os três arquivos contêm sete procedimentos com rótulos derivados de endereços. **Nenhum dos três é prova de recuperação do fonte VB6 original.** A representação de 625 linhas é uma reconstrução derivada e não comprova equivalência funcional.

O formulário também possui duas representações:
- export decompilado: 668 linhas, 21.975 bytes;
- representação em `sorteio`: 119 linhas, 3.690 bytes.

O mapa R63 descreve três eventos/rotinas do formulário e separa a coleta de entrada da decisão externa. Este relatório não reproduz nem implementa lógica de geração, derivação ou validação de credenciais/autorização. A migração deve consumir um provedor legítimo de autorização, sem fabricar ou expor valores sensíveis.

## 3. Testes executados

Primeira tentativa: execução ampla a partir da pasta `python_qt` não coletou oito módulos. As causas registradas foram:
- ambiente sem o pacote `pyodbc` para o teste que depende de SQL Server;
- raiz de importação incorreta, causando `ModuleNotFoundError: python_qt` nos demais módulos.

Correção de execução, sem alterar o código: executar a partir da pasta `decompiler` e definir `PYTHONPATH` para essa raiz.

Resultado direcionado:
```
py -3 -m pytest -q python_qt\tests\test_senha_mes_dialog.py python_qt\tests\test_senha_mes_structure.py
9 passed in 0.69s
```

**Interpretação:** 9 testes de interface/estrutura passaram no ambiente atual. Isso não é teste diferencial contra o executável VB6, não valida a lógica de autorização e não certifica equivalência funcional. A suíte completa ainda não foi aprovada; o teste de SQL Server requer dependência `pyodbc` e ambiente/banco de teste apropriado.

## 4. Duplicidades e integridade

A comparação SHA-256 encontrou grupos de arquivos idênticos em cópias de projeto e diretórios de referência. Também foram encontrados 12 arquivos `.bas` vazios (hash SHA-256 do conteúdo vazio), distribuídos entre as cópias dos projetos e snapshots. Isso confirma que a presença de um módulo no `.vbp` não significa que seu código foi recuperado.

A divergência já observada entre o descriptor e os módulos vazios permanece um bloqueio de completude: revisar cada entrada `Module=` do `.vbp` contra arquivo existente, conteúdo não vazio, proveniência e teste correspondente antes de declarar o projeto reconstruído.

## 5. Estado e próximos passos

1. Preservar `Sorteio.exe` original e todos os dumps como evidência imutável; não sobrescrever fontes primárias.
2. Consolidar o inventário por projeto-base, separando originais, exports, pseudocódigo, reconstruções, testes, históricos e cópias.
3. Criar matriz `.vbp` → arquivo → hash → categoria de recuperação → testes para todos os 23 descriptors.
4. Corrigir a configuração de execução da suíte e registrar dependências; instalar `pyodbc` somente em ambiente controlado e executar testes SQL apenas contra banco isolado/restaurado.
5. Continuar a migração segura do formulário e persistência simulada de `SenhaMes`, mantendo autorização atrás de serviço legítimo.
6. Só atribuir percentual funcional após definir denominador, critérios de aceite, cobertura de caminhos e comparação comportamental.

**Conclusão:** a varredura amplia substancialmente o inventário e os testes direcionados do diálogo/estrutura passaram. O módulo `basSenhaMes` segue parcialmente reconstruído em nível estrutural/pseudocódigo; não há base para declará-lo 100% recuperado ou funcionalmente equivalente.

## 6. Auditoria dos 23 descritores VB6

Foi realizada resolução automática das referências `Form=`, `Module=`, `Class=`, `UserControl=` e `Designer=` em todos os **23 arquivos `.vbp`** encontrados:

- **423 referências** analisadas.
- **14 referências ausentes**, concentradas em quatro projetos auxiliares de prova/marcos paralelos (`LoteAProbe`, `LoteBProbe`, `LoteCProbe`, `LoteC2Probe`).
- **11 referências para arquivos vazios**, distribuídas pelos snapshots dos projetos principais/históricos.
- Os projetos principais em `Nova pasta`, `Nova pasta (2)` e `sorteio` não têm referências declaradas ausentes; porém têm módulos vazios, portanto não estão completos.
- O projeto consolidado de equivalência tem 77 referências resolvidas; a variante principal tem 70. Isso mede resolução de arquivos, não execução nem cobertura funcional.

Evidência detalhada: `_inventario_recursivo_20261224/vbp_referencias_resolvidas.csv`.

A ausência nos quatro projetos Probe precisa ser tratada como pendência dos respectivos projetos de teste, não automaticamente como ausência de código do produto. Antes de compilar qualquer projeto, separar projetos de produção, probes, equivalência e utilitários e validar cada conjunto com seu próprio critério.
