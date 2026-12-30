# AUD-457 — Reconciliação entre versões de decompilação dos timers

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`

## Artefatos comparados

Foram lidos integralmente os seguintes arquivos no HEAD desta branch:

| Arquivo | Blob | Linhas |
|---|---|---:|
| `Sorteio/decompile/Sorteio.bas` | `633dd994a7db6d281533b3d517be53262a5ba8e3` | 24.574 |
| `Sorteio/decompile/Sorteio_inventariado_REV32_AN.bas` | `6d35f00ad2f341f3465159695195844a362f8d86` | 24.643 |
| `Sorteio/decompile/Sorteio_inventariado_REV32_AO.bas` | `a3ab2aa6d170aa7345e71d2c6a63dec2b810dd0a` | 24.701 |
| `Sorteio/decompile/Sorteio_reconstruido_REV32_AP.bas` | `852e5029c1d375b76fdedec2264be141956a926e` | 24.860 |
| `Sorteio/decompile/Sorteio_reconstruido_REV32_AQ.bas` | `9ce69a0ca503c17f12af5dd7d2d695f462d77e68` | 24.966 |

## Comparação de blocos por endereço

Foram extraídos os blocos delimitados pelos cabeçalhos exatos e comparados byte a byte após leitura UTF-8:

| Bloco | Endereço | Tamanho | Resultado |
|---|---:|---:|---|
| `tmrHora_Timer` | `004B7C50` | 12.648 caracteres | Idêntico nos cinco |
| `tmrRelogio_Timer` | `004B7730` | 3.607 caracteres | Idêntico nos cinco |
| `tmrSorteio_Timer` | `004B9E10` | 4.193 caracteres | Idêntico nos cinco |
| `tmrIniSorteio_Timer` | `004B8C80` | 11.896 caracteres | Idêntico nos cinco |
| `Form_Load` principal | `004B4F50` | 17.932 caracteres | Idêntico nos cinco |
| `Form_Unload` principal | `004B6F90` | 5.747 caracteres | Idêntico nos cinco |

Nenhuma ocorrência de propriedade `Interval` foi encontrada nos cinco arquivos.

## Interpretação

1. A lógica de procedimento dos quatro timers e os blocos principais de Load/Unload são consistentes entre as cinco revisões decompiladas disponíveis.
2. A consistência é uma confirmação entre artefatos versionados, mas não prova independência das fontes: os arquivos podem derivar do mesmo executável, dump ou processo de decompilação.
3. Os arquivos são listagens de pseudocódigo e não contêm o designer VB6. A ausência de `Interval` nessas listagens não prova que a propriedade não existia no formulário original; apenas significa que seu valor não está disponível nesses artefatos.
4. A comparação não resolve a divergência AUD-455 sobre a alegada comparação com 90: todos os cinco blocos `tmrSorteio_Timer` são idênticos e reproduzem a mesma listagem que não confirma a comparação descrita em AUD-382.
5. Não foram encontrados arquivos `.frm`/ `.frx` do formulário original nem arquivos de projeto VB6 original na árvore desta branch; o único `.frm` é o shell `reconstruction/sorteio_vb6/frmMain.frm`.

## Decisão

Manter os timers fora do shell VB6 até obter o designer/propriedades originais. Não inventar `Interval`, `Enabled` inicial, controles, eventos ou IDs de dispatch. Manter AUD-455 como divergência não resolvida e recuperar a fonte citada em AUD-382 por hash/origem antes de rever o limite 90.

## Segurança e validação

Análise estática dos arquivos versionados. Nenhum binário executado, nenhum OCX/ActiveX carregado, nenhuma compilação/teste, nenhuma conexão SQL e nenhuma alteração de banco. Nenhuma alteração em `main` ou merge.
