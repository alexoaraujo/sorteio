# AUD-489 — BUSCA ESTATICA DE PONTEIROS ABSOLUTOS PARA ENTRADAS VB6

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 32215b76f442ee5ac86aa03c580ddb4b3a5c840c

## 1. Objetivo

Complementar AUD-487/AUD-488 com busca binaria direta por representacoes little-endian dos enderecos de entrada dos cinco procedimentos, verificando se existem ponteiros absolutos embutidos no executavel que possam funcionar como referencias de dados/callback.

## 2. Alvo e metodo

Arquivo examinado: `C:\Loto\Sorteio.exe`.  
Tamanho lido: 909.312 bytes.

Foram pesquisadas as sequencias de quatro bytes correspondentes aos enderecos virtuais x86 em little-endian:

| Procedimento | Endereco virtual | Bytes pesquisados |
|---|---:|---|
| `cboTipoRodada` | `0047B960` | `60 B9 47 00` |
| `cmdAtualizar` | `0047BCB0` | `B0 BC 47 00` |
| `Form_Activate` | `0047D770` | `70 D7 47 00` |
| `frmProgramacao.Proc_10_17` | `0049E0A0` | `A0 E0 49 00` |
| `frmSorteioRandomico.Proc_15_23` | `004BF5E0` | `E0 F5 4B 00` |

A busca percorreu o conteudo completo do arquivo, byte a byte, para cada padrao. O teste foi de igualdade exata dos quatro bytes, sem normalizacao ou interpretacao de estruturas.

## 3. Resultado

Nenhuma ocorrencia exata foi encontrada para qualquer um dos cinco ponteiros absolutos pesquisados.

| Procedimento | Ocorrencias exatas |
|---|---:|
| `0047B960` | 0 |
| `0047BCB0` | 0 |
| `0047D770` | 0 |
| `0049E0A0` | 0 |
| `004BF5E0` | 0 |

## 4. Interpretacao e limites

1. O executavel nao contem, nos bytes pesquisados, referencias absolutas literais de quatro bytes para essas cinco entradas.
2. O resultado e compativel com despacho por indices, offsets relativos, tabelas transformadas, ponteiros inicializados em runtime, estruturas externas ou referencias resolvidas pelo runtime.
3. A busca nao detecta referencias relativas, enderecos codificados/relocados de outra forma, indices de procedimento, tabelas que apontem para thunks, nem dados construidos durante a inicializacao.
4. A ausencia desses cinco valores nao demonstra ausencia de metadados de eventos.
5. Nao se pode usar este resultado para afirmar que o primeiro parametro `[EBP+8]` e um controle especifico, ou que o slot `+0x37C` pertence a uma interface conhecida.

## 5. Tentativa de ampliar a exportacao Ghidra

Foi criado localmente o script `ghidra-scripts/ExportAllReferences.java` para exportar referencias de todos os tipos para as cinco entradas. A execucao headless foi tentada no projeto existente, mas o launcher terminou antes de iniciar Ghidra porque o ambiente remoto nao possui `java` no PATH nem `JAVA_HOME`, e nao foi localizado `java.exe` nas pastas comuns consultadas.

O script nao foi executado e nenhum CSV novo de referencias foi produzido. O arquivo de projeto Ghidra nao foi alterado por essa tentativa. Nenhuma instalacao de Java foi realizada.

## 6. Proxima etapa

Investigar a estrutura de metadados de formularios/controles diretamente no PE e no dump decompilado, primeiro determinando o significado exato dos offsets registrados em `CATALOGO_CONTROLES.csv` e a base de enderecamento correspondente. Depois, mapear os registros de controle para os indices de eventos/procedimentos, se essa ligacao estiver presente no arquivo.

Nao inferir que o campo `Offset` seja RVA, VA ou file offset antes de validar a transformacao com bytes conhecidos. Nao executar o EXE nem carregar OCX.

## 7. Integridade e seguranca

- Busca estatica de bytes no executavel.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso ao banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- Nenhuma alteracao funcional em VB6, C# ou Python.
- O script auxiliar Ghidra foi apenas escrito; nao foi executado.
- Branch exclusiva mantida; `main` intocada.
