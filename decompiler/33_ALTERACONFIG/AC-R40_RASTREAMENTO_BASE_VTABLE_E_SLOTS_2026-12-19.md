# AC-R40 — rastreamento dos registradores-base, vtables e slots por classe

**Data:** 2026-12-19  
**Branch:** `decompiler`  
**Estado:** PARTIAL  
**Alvo:** `AlteraConfig.exe`, PE32 x86, SHA-256 `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`  
**Preservação:** nenhum binário original foi alterado, executado ou compilado; Registro do Windows não foi acessado.

## 1. Custódia e reprodutibilidade

Foram recuperados e revalidados os artefatos de Actions usados nas fases anteriores:

| Artefato | ID | SHA-256 |
|---|---:|---|
| Contratos | 16799040482 | `ff98470da0dbece88c9f25a0c2d32055fdf01ffa54bc79b6f6d44d13c45113c2` |
| Desassemblagem | 16797424078 | `3bc84f0b6513352adedffb1b9d722694b16acf09b7a9e29eb45fe0359b92dd2b` |
| Decompilação/Ghidra | 16796404688 | `b5e028e61b748ca454b4f379e291bc78490a00abcce279d573bdcbafd8b87316` |
| Custódia | 16797354357 | `97f4ce6aa878c4446c6f485694cf1c947e7e7af6c5059f990c26df0a7e972ffc` |
| Runtime | 16798509711 | `cbaf28fc76cc2102eb725d0cc113bb1e38ebca1d9900ba3ed6390ea63df65c54` |
| Índice SQLite/grafo | 16800562688 | `1f7586b434fb06099adb48d95bf7296a228792b376036ec8ed877ca0f48d862a` |

A base `alteraconfig.sqlite` contém 3.588 registros e passou em `PRAGMA integrity_check = ok`. A desassemblagem `objdump.asm` foi lida do artefato verificado; a imagem-fonte permanece identificada pelo SHA-256 acima.

## 2. Resultado do rastreamento dos 110 candidatos

O filtro reproduzível preserva as condições do AC-R39: aresta `indirect_unresolved`, tipo `call`, proprietário Ghidra único e concordância de fronteira com objdump. O resultado continua sendo **110 chamadas indiretas com operando em memória**.

A análise local do registrador usado como base do operando encontrou, em **110/110**, uma carga prévia do tipo `mov reg, DWORD PTR [objeto]` dentro da janela examinada. Portanto, esses candidatos são chamadas por ponteiro de vtable/interface, não chamadas diretas por endereço imediato. Isso resolve a forma do despacho, mas não identifica automaticamente a classe ou o método de cada receptor.

### 2.1 Distribuição por função proprietária

| Função/VA | Quantidade |
|---|---:|
| `cmdOk_Click` — `0x004071F0` | 29 |
| `RecuperaRegistro` — `0x00408BA0` | 24 |
| `Form_Load` de frmConfigura — `0x00408430` | 9 |
| `Proc_2_6_40CE80` — `0x0040CE80` | 8 |
| `Proc_1_0_40B5D0` — `0x0040B5D0` | 7 |
| `cmdEmail_Click` — `0x0040C730` | 7 |
| `Form_Load` de frmVBGuard — `0x0040D5C0` | 7 |
| `0x0040C2C0` — rótulo sem nome-fonte resolvido | 4 |
| `cmdAcao_Click` — `0x0040D200` | 3 |
| `ErrDetails`/rotina em `0x0040D470` | 3 |
| `cmdImprimir_Click` — `0x0040D530` | 3 |
| `optLoto_Click` — `0x0040AB30` | 2 |
| `optLotoMania_Click` — `0x0040AE30` | 2 |
| `CRIPTO` — `0x0040A5B0` | 1 |
| `SetProgrammerData` — `0x0040D330` | 1 |
| **Total** | **110** |

Os nomes são associados somente quando o cabeçalho-fonte ou a tabela de métodos sustenta a identificação; o endereço `0x0040C2C0` permanece sem rótulo nominal.

### 2.2 Frequência dos deslocamentos de vtable

| Slot | Chamadas | Slot | Chamadas | Slot | Chamadas |
|---:|---:|---:|---:|---:|---:|
| `+0x004` | 11 | `+0x0A0` | 17 | `+0x300` | 2 |
| `+0x008` | 1 | `+0x0A4` | 10 | `+0x304` | 3 |
| `+0x010` | 1 | `+0x0B8` | 1 | `+0x308` | 2 |
| `+0x014` | 8 | `+0x0C0` | 1 | `+0x30C` | 5 |
| `+0x01C` | 1 | `+0x0C8` | 1 | `+0x314` | 3 |
| `+0x02C` | 1 | `+0x0E0` | 2 | `+0x31C` | 2 |
| `+0x050` | 1 | `+0x0E8` | 2 | `+0x320` | 2 |
| `+0x054` | 1 | `+0x174` | 1 | `+0x324` | 2 |
| `+0x058` | 2 | `+0x2B0` | 1 | `+0x33C` | 2 |
| `+0x08C` | 2 | `+0x2B8` | 1 | `+0x340` | 2 |
|  |  |  |  | `+0x344` | 4 |
|  |  |  |  | `+0x348` | 3 |
|  |  |  |  | `+0x6F8` | 7 |
|  |  |  |  | `+0x6FC` | 1 |
|  |  |  |  | `+0x704` | 4 |

A ausência de `+0x710` nesta lista significa apenas que não apareceu como chamada indireta de memória dentro deste conjunto filtrado. Não prova que o método seja inalcançável por outro mecanismo.

## 3. Resoluções por identidade de classe

### 3.1 frmConfigura

A classe já reconstruída em AC-R37 permite atribuir os slots de método:

- `+0x6F8` = `CRIPTO`, VA `0x0040A5B0`. Seis chamadas observadas em `cmdOk_Click` e `RecuperaRegistro`: `0x00407512`, `0x0040764B`, `0x00408E63`, `0x00408F73`, `0x00409C24`, `0x00409D28`.
- `+0x704` = `Proc_0_5_408BA0`/ `RecuperaRegistro`. Três chamadas sobre o objeto frmConfigura: `0x004088F2`, `0x0040ABAB`, `0x0040AEAB`.
- `+0x300` aparece em `0x0040726B` e `0x00408C04`, ambos com o objeto frmConfigura como base. O primeiro retorno é usado em seguida como objeto e consultado pelo slot `+0xE0`; o contexto é compatível com leitura do estado de um OptionButton para selecionar LOTO/LOTOMANIA. A associação nominal exata entre o getter e `optLoto` ou `optLotoMania` continua pendente.
- `+0x710` continua sendo a entrada da tabela de métodos associada ao corpo `0x0040B130`, mas nenhum dos 110 candidatos chama esse slot.

### 3.2 frmVBGuard

A combinação do fluxo binário com `VB6_METADATA.json` e `frmVBGuard.frm` permite separar os mesmos números de slot da classe frmConfigura:

- `+0x304`: três chamadas em `Form_Load` de frmVBGuard — `0x0040D66B`, `0x0040D6CD`, `0x0040D713`. O método retorna um objeto usado com setters nos slots `+0x8C` e `+0x174`; o formulário declara o botão `cmdEmail`, e o fluxo alterna sua propriedade Enabled e define a mensagem de Caption “Não existe endereço de e-mail para envio!”. A associação do getter a `cmdEmail` é sustentada pelo uso e pelo formulário.
- `+0x6F8`: chamada `0x0040BE33` sobre a instância frmVBGuard obtida do global `0x0040E054); a metadata nomeia o método de índice 17 como `SetProgrammerData`. O argumento é o SAFEARRAY de dados construído pelo chamador.
- `+0x6FC`: chamada `0x0040BEE9) sobre a mesma instância frmVBGuard; a metadata nomeia o membro de índice 18 como `ErrDetails`. O argumento é uma string de detalhe do erro.
- `+0x704`: chamada `0x0040D299` dentro de `cmdAcao_Click`, também sobre frmVBGuard. O destino nominal deste slot nessa classe ainda não foi estabelecido; não deve ser confundido com `frmConfigura+0x704 = RecuperaRegistro`.

**Conclusão desta seção:** offsets de vtable são relativos à classe/interface do objeto-base. O número `+0x6F8` representa `CRIPTO` em frmConfigura e `SetProgrammerData` em frmVBGuard; `+0x704` também tem contextos distintos nas duas classes.

## 4. Limites que permanecem

1. Os 110 candidatos foram classificados como chamadas via vtable, mas a identidade de classe/receptor ainda não foi resolvida para todos.
2. O getter `frmConfigura+0x300` ainda não foi associado nominalmente a um dos dois OptionButtons.
3. O slot `frmVBGuard+0x704` permanece sem nome confirmado.
4. O método `frmConfigura+0x710`/corpo `0x0040B130` continua sem chamador identificado.
5. O consumidor indireto do Variant global `0x0040E038` permanece pendente.
6. A equivalência semântica do executável não foi certificada.

## 5. Próximo marco — AC-R41

1. Resolver nominalmente o accessor `frmConfigura+0x300` com a tabela de controles e os consumidores de Value.
2. Recuperar a identidade e o método-alvo de `frmVBGuard+0x704`.
3. Seguir o caminho de invocação do slot `frmConfigura+0x710` fora do conjunto de chamadas lineares já filtrado.
4. Rastrear leituras indiretas e def-use do endereço `0x0040E038`, sem tratar a ausência de referência absoluta como prova de ausência de consumidor.
5. Atualizar os checkpoints apenas com novos vínculos sustentados por bytes, metadata ou fluxo de dados.

## 6. Arquivos de suporte

- `AC-R40_CHECKPOINT.json`
- `audit_ac_r40.py`

A revisão é estática e reproduzível a partir dos ZIPs de Actions identificados na seção 1. Nenhum resultado de execução do aplicativo ou de compilação foi usado.
