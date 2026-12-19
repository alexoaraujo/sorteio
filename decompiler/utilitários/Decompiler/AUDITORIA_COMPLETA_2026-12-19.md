# Auditoria estática do diretório Decompiler — 2026-12-19

**Escopo:** `decompiler/utilitários/Decompiler/` na branch `decompiler`, snapshot do commit `36a4dce47b939dbd48e250c123e4ede417a2ca13`.

**Método:** enumeração recursiva Git Trees, leitura integral dos 16 arquivos textuais, leitura binária do `.frx`, conferência de tamanhos/SHA de blobs, relações entre `.vbp`, `.frm`, `.bas`, `.frx`, listas de procedimentos, xrefs e declarações. Análise estática; nenhum executável foi iniciado e nenhum arquivo de origem foi alterado.

## Resultado executivo

- 17 arquivos encontrados: 16 textuais e 1 binário (`frmVBGuard.frx`).
- Os arquivos são uma mistura de exportação de projeto VB6, pseudocódigo/desmontagem do decompiler, listas de referências e strings. **Não constituem, no estado atual, uma reconstrução VB6 compilável e coerente.**
- Há erros objetivos de nomenclatura/conteúdo em arquivos de procedimento e duplicação de artefatos.
- O projeto declara APIs MAPI/Win32 em escopo privado de `frmConfigura`, mas outros módulos/formulários as invocam sem declaração visível no próprio escopo. Os tipos `MAPIMessage`, `MapiRecip` e `MapiFile` são referenciados, porém não há definições desses tipos no conjunto auditado.
- **Achado de segurança crítico:** `strings_References` contém material de autenticação em texto claro associado à configuração de banco de dados, além de endpoint/identificadores operacionais. Os valores foram deliberadamente omitidos deste relatório. Tratar os segredos como comprometidos: rotacionar credenciais antes de qualquer outra publicação e revisar o histórico Git, não apenas a versão atual.

## Inventário verificado

| Arquivo | Bytes | SHA/blob | Conteúdo e avaliação |
|---|---:|---|---|
| `API.txt` | 3.100 | `1cf2b37dd23d484673b58e64ebf2dc09b33b5f6f` | 13 declarações MAPI e duas Win32; duplicadas em `frmConfigura.frm`; sem definições dos UDTs MAPI. |
| `AlteraConfig_procedure_list.txt` | 981 | `29472c3bf33309100d83a18710f34dca27193014` | Índice de 17 procedimentos em três objetos; endereços compatíveis com o inventário já analisado. |
| `Project.vbp` | 923 | `43921ebed25cbd681cfaa23edd3234e83a9cbc17` | Projeto EXE, duas Forms, módulo `modVBGuard`, startup `frmConfigura`, referência OLE Automation. Metadados de build do VB Decompiler. |
| `frmConfigura.frm` | 27.134 | `bb42605d189b0542341f0d1d22d85b6fb95ba51d` | Form designer + 15 declarações API + pseudocódigo de sete procedimentos. Campos de conexão, e-mail e opções. |
| `frmVBGuard.frm` | 7.486 | `deb13bc7b0bd1a508fe5ba2829bff48efcb4b687` | Form de erro, controles, três UDTs internos sem nome semântico e sete procedimentos/pseudocódigos. Referencia três recursos FRX. |
| `frmVBGuard.frx` | 5.327 | `b5b9a45f31f86ac6a9b80b0f0b50ee1e8e1ea6ab` | Binário de recursos; cabeçalhos de tamanho confirmam 1.086 bytes no ícone, 1.086 bytes na imagem do botão e 3.143 bytes no GIF. |
| `modVBGuard.bas` | 3.622 | `2b15f9a88757f1be406b5095fcce244d89567faa` | Três rotinas de diagnóstico/auxílio em pseudocódigo. Não é fonte VB6 pronta para compilar. |
| `procedures_Proc_0_5_408BA0` | 136 | `185d02b762c0a599f711ef029a70d3dc038060ee` | Lista três referências/callers; não contém corpo do procedimento apesar do nome do arquivo. |
| `procedures_frmConfigura_Proc_0_6_40B130.txt` | 11.932 | `9fe2ac08f165db221987b23a43e9098f8e9eb788` | Pseudocódigo e desmontagem de 0x40B130. Mostra vetor Variant com 20 posições (índices 0–19), dez pares chave/valor, e posterior movimento de `Array("Cd_Cliente")` para `0040E038`. |
| `procedures_frmVBGuard_ Proc_2_6_40CE80` | 43 | `1c3fbc891cd4ed48582d47261850359947c730e5` | Conteúdo aponta para `cmdAcao_Click` em `0040D200`, não para `Proc_2_6_40CE80` em `0040CE80`. |
| `procedures_frmVBGuard_SetProgrammerData_40D330.txt` | 3.771 | `58a512be71eb0d3ef802befefd6cd4d365d2dd9c` | Corpo e desmontagem de `SetProgrammerData`; copia dois elementos de um argumento indexável para dois campos do objeto. |
| `procedures_modVBGuard_ Proc_1_0_40B5D0` | 257 | `525d7783ec9347b4527df5f91fc7e1eaee12c6a0` | Lista seis referências à rotina 0x40B5D0; não é corpo da rotina. |
| `procedures_modVBGuard_ Proc_1_2_40C2C0` | 38 | `4e73b19c38ab4ce5d3c1cafe7d8712075b00be0b` | Conteúdo aponta para `Proc_1_0_40B5D0`; nome/endereço não correspondem. |
| `procedures_modVBGuard_Proc_1_0_40B5D0` | 38 | `4e73b19c38ab4ce5d3c1cafe7d8712075b00be0b` | Duplicata binária exata do arquivo anterior; conteúdo também aponta para 0x40B5D0. |
| `procedures_modVBGuard_Proc_1_1_40C150.txt` | 906 | `a45bd1581d2373ddd1b66fe42e993674e9ef46ae` | Rotina de obtenção/limpeza do nome do computador; exportação curta e repetida nas seções Decompiler/Disassembler. |
| `procedures_referencias.txt` | 700 | `80388b51248a0c78b80440c1cf5c82ac568af4e0` | Mapa de relações entre procedimentos; contém referências repetidas e não é um grafo normalizado. |
| `strings_References` | 4.311 | `d748ac64c222609b5383ecc0789568aff118f69a` | Dump de strings por endereço; entradas repetidas e dados de autenticação/configuração em claro. Não compartilhar sem saneamento. |

## Achados técnicos detalhados

### AUD-DEC-01 — Reconstrução de projeto incompleta

O `.vbp` inclui `frmConfigura.frm`, `frmVBGuard.frm` e `modVBGuard.bas`. `API.txt` não é listado no projeto e não há módulo de declarações MAPI separado. As declarações `Private Declare` estão em `frmConfigura.frm`; no entanto:

- `frmVBGuard.frm` invoca `MAPISendMail` e `GetPrivateProfileInt`.
- `modVBGuard.bas` invoca `GetComputerName`.
- As declarações encontradas são privadas ao módulo/formulário `frmConfigura`; não ficam disponíveis aos outros componentes como estão organizadas.
- `MAPIMessage`, `MapiRecip` e `MapiFile` aparecem nas assinaturas, mas não existem declarações Type correspondentes nos arquivos auditados. Os três UDTs encontrados em `frmVBGuard.frm` são outros tipos, identificados por endereços internos.
- A única referência explícita do `.vbp` é OLE Automation; ela não supre por si só os tipos MAPI faltantes.

**Conclusão:** não declarar o projeto reconstruído compilável. Antes de tentar build, localizar as definições originais dos UDTs e centralizar as declarações API em módulo padrão com escopo apropriado, preservando assinaturas e convenções confirmadas. Não inventar layouts MAPI a partir dos nomes dos tipos.

### AUD-DEC-02 — Pseudocódigo não equivale a fonte VB6

Os `.frm` e `.bas` misturam designer VB6 com rótulos `loc_XXXXXXXX`, variáveis artificiais `var_*`/`global_*`, comentários de endereço e construções de decompilador. Em `modVBGuard.bas`, por exemplo, aparece `Me` dentro de módulo padrão, incompatível com o escopo de um BAS comum. A conversão de pseudocódigo em VB6 requer reconstrução semântica e de escopo; renomear arquivos ou remover comentários não basta.

### AUD-DEC-03 — Arquivos de procedimentos com nomes/conteúdo divergentes

1. `procedures_frmVBGuard_ Proc_2_6_40CE80` contém referência a `frmVBGuard.cmdAcao_Click` em `0040D200`, enquanto o índice de procedimentos atribui `Proc_2_6_40CE80` ao endereço `0040CE80`.
2. `procedures_modVBGuard_ Proc_1_2_40C2C0` e `procedures_modVBGuard_Proc_1_0_40B5D0` têm o mesmo blob SHA e o mesmo conteúdo, que aponta a `Proc_1_0_40B5D0`; o primeiro nome está incorreto.
3. `procedures_Proc_0_5_408BA0` e `procedures_modVBGuard_ Proc_1_0_40B5D0` são listas de referências, não exportações do corpo das funções. Os nomes devem indicar explicitamente `callers`/ `xrefs`.
4. `procedures_referencias.txt` e `strings_References` contêm entradas repetidas; isso pode ser legítimo em um dump de xrefs, mas não deve ser interpretado como quantidade de símbolos únicos.

### AUD-DEC-04 — Reconciliação das rotinas de diagnóstico

O conjunto associa `Proc_1_0_40B5D0` à composição de relatório de erro, consulta do computador e criação de dados Variant, com rotinas auxiliares em `40C150` e `40C2C0`. O texto de `modVBGuard.bas` está em linha geral com os endereços do índice, mas a documentação de arquivos individuais tem os problemas de nomeação acima. O procedimento de `SetProgrammerData` em `frmVBGuard.frm`/arquivo dedicado grava dois campos do objeto; isso é coerente com o código estático já analisado, sem provar contrato COM externo.

### AUD-DEC-05 — Recursos FRX

Os três offsets declarados em `frmVBGuard.frm` correspondem aos três blocos presentes em `frmVBGuard.frx`:
- `0x0000`: ícone da Form, bloco de 1.086 bytes;
- `0x0442`: imagem do botão `cmdEmail`, bloco de 1.086 bytes;
- `0x0884`: imagem `ImgMeta`, GIF de 3.143 bytes.

Os tamanhos internos somam exatamente o comprimento do arquivo com os quatro bytes de prefixo de cada bloco. Os offsets são estruturalmente consistentes. Renderização visual e equivalência de cada recurso com o executável original exigem comparação binária/visual específica; esta auditoria não os declara visualmente idênticos.

### AUD-DEC-06 — Dump de strings contém segredos

`strings_References` registra texto de configuração de banco, incluindo material de autenticação não mascarado, endpoint e identificadores. O relatório não reproduz os valores. Como o arquivo está versionado e o conteúdo também pode existir no executável original, considerar as credenciais expostas:
1. Rotacionar imediatamente credenciais de banco/serviços e invalidar as antigas.
2. Avaliar logs, backups, artefatos e histórico Git; remover o segredo do histórico após rotação, com coordenação de colaboradores.
3. Manter no repositório somente strings mascaradas ou placeholders, e adicionar verificações secret-scanning no CI.
4. Não confundir remoção do arquivo no commit mais recente com remoção dos dados do histórico.

## Plano de correção recomendado

| Ordem | Ação | Critério de aceite |
|---|---|---|
| P0 | Rotacionar credenciais expostas e restringir acesso aos dumps | Credenciais antigas inválidas; incidente registrado sem copiar os valores para issues/logs. |
| P1 | Saneamento de `strings_References` e revisão de histórico | Nenhum segredo ativo no HEAD, artefatos ou histórico após processo de limpeza autorizado; secret scan limpo. |
| P2 | Corrigir nomes e conteúdo dos três arquivos de procedimento divergentes; renomear listas como xrefs/callers | Nome, endereço, objeto e conteúdo reconciliados com o índice de 17 procedimentos e Ghidra. |
| P3 | Criar módulo padrão de declarações API e recuperar definições reais dos UDTs MAPI | Escopo resolvido e layouts sustentados por fonte/ABI documentada, sem adivinhação. |
| P4 | Separar fonte VB6 reconstruída de pseudocódigo/desmontagem | `.frm`/`.bas` limpos, rastreáveis e sem rótulos/variáveis artificiais não resolvidos. |
| P5 | Revalidar FRX, designer e projeto com compilação em ambiente VB6 compatível | Build reprodutível e relatório de diferenças; o executável original permanece intocado. |

## Limites

Esta auditoria valida os arquivos presentes na árvore Git e sua consistência interna. Não comprova que os arquivos sejam cópia fiel do projeto-fonte histórico, não executa o programa, não valida conexão SQL/MAPI, não ativa COM e não atribui semântica a campos internos não comprovados. O binário original `AlteraConfig.exe` não foi modificado.

