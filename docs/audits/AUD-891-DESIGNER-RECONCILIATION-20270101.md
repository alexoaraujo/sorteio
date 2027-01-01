# AUD-891 - Reconciliacao dos designers dos cinco formularios VB6

**Data:** 2027-01-01
**Branch:** `reconstruction/vb6-source-parser-20261230`
**Escopo:** comparar os blocos de designer dos cinco candidatos externos em `D:\Ghidra_Loto\Nova pasta` com os arquivos correspondentes na arvore local `reconstruction/sorteio_vb6`. Nenhum FRM/FRX foi sobrescrito, movido ou adicionado ao stage nesta analise.

## 1. Cobertura dos controles

| Formulario | Begin externo | Begin local | Controles ausentes localmente |
|---|---:|---:|---:|
| `frmConfigGeralRodada` | 37 | 21 | 16 |
| `frmDtIniSorteio` | 6 | 3 | 3 |
| `frmProgramacao` | 45 | 35 | 10 |
| `frmSelecConfig` | 6 | 2 | 4 |
| `frmSorteioRandomico` | 72 | 43 | 29 |
| **Total** | **166** | **104** | **62** |

O inventario confirma 166 blocos `Begin` nos candidatos externos e 104 na arvore local: 62 blocos de controle estao ausentes localmente. O multiconjunto `(nome, classe)` local e subconjunto do candidato externo nos cinco formularios; nao foram encontrados controles locais exclusivos nem divergencias de classe para nomes correspondentes. Os 62 nomes ausentes, com classe, estao listados no CSV anexo.

## 2. Diferencas de representacao de propriedades

A quantidade de atribuicoes de propriedade explicitas nao e uma metrica de completude comparavel: os arquivos locais expandem algumas propriedades de controles ActiveX, enquanto os candidatos externos usam mais referencias `OleObjectBlob` e blocos de controle aninhados. Os designers tambem diferem na hierarquia de containers. Portanto, nao somar nem substituir propriedades entre variantes sem decodificar o payload correspondente.

Para `frmDtIniSorteio`, `frmProgramacao` e `frmSelecConfig`, as geometrias `Left/Top/Width/Height` dos controles comuns correspondem diretamente nas comparacoes feitas. Em `frmConfigGeralRodada` e `frmSorteioRandomico`, a hierarquia de pain?is difere e as coordenadas de controles filhos nao podem ser comparadas como se tivessem o mesmo sistema de referencia. A divergencia deve permanecer explicita; nao aplicar deslocamentos estimados.

## 3. Concordancia entre os dois candidatos externos de frmSorteioRandomico

Os arquivos completos de `frmSorteioRandomico` em `Nova pasta` e `02_CODIGO_RECUPERADO` tem tamanhos e hashes integrais diferentes, mas os blocos de designer antes de `Attribute VB_Name` tem 970 linhas em ambos. Apos remover somente comentarios `Offset: HEX` e espacos finais, os blocos sao identicos, SHA-256 normalizado `d3e1a747a1e5308b7d3f2dc87fcc593cb6de14fd027dd247382c68994c2e5c4d`.

A comparacao ordenada encontrou 72 controles, 69 nomes distintos (quatro instancias `lblBolasRecentes`) e 756 atribuicoes de propriedade em ambos os designers, sem diferenca de hierarquia, ordem ou valor. Os FRX associados tambem tem o mesmo tamanho e SHA-256 (14.949 bytes; `5fbe2ea18aff813ec24045970e10d1a621479fcd2ad5fd5ea593e4944226c239`). Assim, os dois candidatos sao equivalentes no bloco de designer e no FRX; a diferenca de tamanho dos arquivos `.frm` esta fora desse bloco e nao deve ser atribuida ao designer.

## 4. Limites

Esta comparacao nao escolhe um candidato canonico para substituir arquivos locais. Ela demonstra cobertura nominal/estrutural adicional nos candidatos externos, mas nao prova que cada valor de designer e cada payload perten?am a mesma compilacao de `Sorteio.exe`. A identidade de nomes/classes e a igualdade de designer entre os dois candidatos externos nao resolvem a semantica dos controles ActiveX nem a diferenca de hierarquia em relacao aos arquivos locais.

## 5. Proximas acoes

1. Resolver os 62 controles ausentes por referencias de acesso, TypeLib, VDD/DSR/DSX e propriedades persistidas.
2. Fazer diff semantico dos controles comuns, separando propriedades explicitas, defaults, referencias FRX e coordenadas relativas a containers.
3. Preservar as variantes externas e locais como evidencias separadas; nao mesclar designers nem FRX.
