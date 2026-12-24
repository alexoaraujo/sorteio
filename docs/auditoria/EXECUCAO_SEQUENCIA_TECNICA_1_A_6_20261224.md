# Execução da sequência técnica prioritária 1–6
Data: 2026-12-24
Projeto: Sorteio Decompiler

## Resultado executivo

A sequência foi executada até onde a evidência disponível permite. Foram localizados exports não vazios para módulos vazios na cópia reconstruída, corrigido o contexto da suíte Python, executados testes ampliados e verificada a disponibilidade do compilador VB6. Exports decompilados não foram copiados para o projeto principal como se fossem fonte VB6, pois isso criaria uma falsa recuperação.

## 1. Recuperação e classificação dos módulos vazios

A cópia `sorteio\` declara `basCONST.bas`, `basSORTEIO.bas` e `Rotinas.bas`, mas os três arquivos estão vazios (0 bytes). A busca encontrou artefatos decompilados correspondentes:

| Módulo | Export encontrado | Linhas | Bytes | Procedimentos | Estado |
|---|---|---:|---:|---:|---|
| `basCONST.bas` | `decompiler\vb decompiler\basCONST.bas` | 193 | 7.129 | 1 | Inicializador/estrutura descompilada |
| `basSORTEIO.bas` | `decompiler\vb decompiler\basSORTEIO.bas` | 135 | 5.146 | 1 | Inicializador/estrutura descompilada |
| `Rotinas.bas` | `decompiler\vb decompiler\Rotinas.bas` | 3.512 | 135.058 | 18 | Export descompilado |

Há variantes menores em `02_CODIGO_RECUPERADO` e cópias históricas. Os hashes diferem; não foram mescladas automaticamente. Os exports contêm endereços, temporários e chamadas de baixo nível; não são substitutos diretos do fonte VB6.

**Decisão:** manter os arquivos vazios no snapshot sem sobrescrita. A recuperação semântica exige mapear procedimentos, argumentos, globais, referências COM e efeitos laterais para VB6 legível e compilável.

## 2. Comparação e proveniência

Os pseudocódigos em `sorteio\` têm hashes distintos dos exports. Também existem versões divergentes de `basRotinasBingo`, `RotinasSQL` e `qryBINGO`. A consolidação deve escolher a versão primária por origem, data, integridade e correspondência ao executável — não apenas pelo tamanho.

## 3. Dependências e compilação VB6

O `Project.vbp` declara referências COM/ActiveX, controles OCX e DataEnvironment. A verificação não encontrou `VB6.EXE` no PATH nem as chaves esperadas de instalação do Visual Basic 6. Portanto, não foi possível compilar neste ambiente. Isso não prova que o compilador inexista em outro volume ou máquina.

## 4. Testes

Executado da raiz `decompiler`, com `PYTHONPATH` configurado:

```
py -3 -m pytest -q python_qt\tests --ignore=python_qt\tests\sqlserver\test_legacy_procedures.py
34 passed in 1.09s
```

- 34 testes passaram.
- O único arquivo excluído depende de `pyodbc` e SQL Server; o ambiente não possui `pyodbc`.
- `py -3 -m compileall -q python_qt`: aprovado.
- Os nove testes direcionados de `SenhaMes` estão incluídos nos 34.
- Não são testes diferenciais contra o executável legado.
- Artefatos `__pycache__` removidos; `git status --short` ficou limpo.

## 5. Contratos não sensíveis de SenhaMes

Foi preservada a separação entre metadados estruturais, apresentação/coleta de entrada, serviço externo legítimo de autorização e persistência/integração. Não foi inferido nem implementado algoritmo de geração, derivação, validação ou contorno de credenciais. O contrato funcional pendente deve ser documentado por requisitos legítimos e testes autorizados.

## 6. Matriz atualizada

| Área | Evidência | Estado |
|---|---|---|
| Inventário | 4.918 arquivos listados | Concluído no escopo da varredura |
| Referências VBP | 423 referências; 14 ausentes em projetos Probe; 11 arquivos vazios | Parcial |
| basCONST | Export com 1 rotina | Semântica pendente |
| basSORTEIO | Export com 1 rotina | Semântica pendente |
| Rotinas | Export com 18 rotinas | Semântica pendente |
| Suíte Python não SQL | 34 aprovados | Aprovado |
| Teste SQL Server | Bloqueado por dependência/ambiente | Pendente |
| Compilação VB6 | Compilador não localizado | Pendente |
| Equivalência com legado | Não executada | Pendente |

Critérios de fechamento: baseline imutável; resolver VBP e dependências; reconstruir procedimentos com rastreabilidade; compilar com toolchain VB6/OCX corretos; testar SQL em banco isolado; executar comparação diferencial; calcular percentuais somente após critérios de aceite.

**Conclusão:** etapas 1–6 avançaram com evidência. O sistema permanece não liberável até compilação VB6, testes SQL e equivalência funcional.


## 7. Verificação complementar de componentes ActiveX

A busca dirigida confirmou que os oito controles OCX declarados no `Project.vbp` estão presentes em `C:\Windows\SysWOW64` e também existem cópias de referência nos diretórios `sorteio_original` dos três workspaces analisados. O runtime `MSDERUN.DLL` foi encontrado nas cópias de referência, mas não foi confirmado em `System32/SysWOW64` por esta busca.

Controles localizados: `tidate6.ocx`, `titime6.ocx`, `tinumb6.ocx`, `ssa3d30.ocx`, `ctrlPainel.ocx`, `ssdw3bo.ocx`, `todg6.ocx` e `ctrlCartela15.ocx`.

**Interpretação:** as dependências binárias ActiveX principais estão disponíveis no sistema. Isso não comprova registro COM correto, compatibilidade de versão, presença das licenças de design-time nem substitui a instalação do compilador VB6. O bloqueio de compilação permanece por ausência de evidência do toolchain VB6.
