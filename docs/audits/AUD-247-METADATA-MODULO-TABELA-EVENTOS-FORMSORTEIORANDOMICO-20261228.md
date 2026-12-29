# AUD-247 — Decodificação da metadata do módulo e tabela de eventos de frmSorteioRandomico

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário analisado:** `Sorteio/Sorteio.exe`, identidade previamente confirmada em AUD-245  
**SHA-256 do binário:** `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`  
**Escopo:** análise estática de estruturas PE32 x86; nenhuma execução do aplicativo.

## 1. Objetivo

Prosseguir a investigação do vínculo entre o registro do módulo `frmSorteioRandomico`, seu descriptor VB6, os nomes de eventos presentes na imagem PE e os handlers já identificados. O endereço de entrada correto de `frmSorteioRandomico.Form_Load` é `004B4F50`, conforme correção documentada em AUD-245. O endereço `004B6CC4` é uma instrução interna do corpo dessa rotina, não um entrypoint.

## 2. Identidade e método

A análise foi feita sobre a cópia versionada do executável cuja identidade byte a byte com o original foi estabelecida em AUD-245. O PE é x86/PE32, ImageBase `00400000`. Foram convertidos VAs para offsets de arquivo pelo mapeamento PE e lidos DWORDs little-endian, strings ANSI/UTF-16 e referências absolutas. Nenhuma escrita no executável foi realizada.

## 3. Registro do módulo

A região em `0041805C` contém os seguintes campos relevantes:

| Offset | Valor | Observação |
|---|---:|---|
| +00 | `0041837C` | ponteiro para nome ANSI `frmSorteioRandomico` |
| +04 | `00000031` | campo escalar; sem semântica conclusiva |
| +08 | `00418194` | região que começa zerada no arquivo |
| +0C | `0000FFFF` | campo escalar |
| +10 | `00018083` | campo/flags não decodificados |
| +18 | `0040CDF0` | descriptor do formulário |
| +1C | `FFFFFFFF` | sentinela |
| +20 | `004188C0` | ponteiro para bloco de metadata/nome de eventos |
| +28 | `004DC024` | endereço de estado escalar/global; não prova ser instância |
| +30 | `00418390` | ponteiro para pool de nomes |
| +34 | `00000005` | contagem/campo associado ao pool; interpretação exata não fechada |
| +48 | `0040E73C` | descriptor de `modVBGuard`, referenciado também em outros contextos |

A estrutura iniciada em `00418074` corresponde ao sub-bloco apontado pelo campo +18 do registro. Nela se repetem, entre outros, os ponteiros `004188C0`, `004DC024`, `00418390` e `0040E73C`. Isso confirma a relação física entre registro, descriptor e bloco de metadata, mas não autoriza atribuir semântica de instância viva a `004DC024`.

## 4. Pool de nomes

Em `0041837C` há nomes ANSI concatenados, começando por `frmSorteioRandomico`, seguidos por nomes como `modVBGuard`, `frmVBGuard` e `Sorteio`. A partir de `00418390`, o pool inclui nomes adicionais e cadeias UTF-16 com comprimentos precedendo os textos, incluindo `frmSorteioRandomico`, `en_Jvogo_Bingo` (sequência textual conforme bytes observados; não normalizada) e `frmConfigGeralRodada`. O pool é compartilhado e não deve ser tratado como uma tabela exclusiva de procedures do formulário.

A região `00418194` examinada (0x100 bytes) é majoritariamente zerada, com alguns ponteiros isolados mais adiante. Não foi possível classificá-la como tabela de handlers.

## 5. Bloco em 004188C0

O bloco contém uma sequência de campos e nomes de eventos/procedimentos. Os textos UTF-16 decodificados com seus comprimentos imediatamente precedentes incluem:

| VA | Comprimento observado | Texto |
|---|---:|---|
| `004188E4` | `0x16` | `cmdOk_Click` |
| `00418904` | `0x12` | `Form_Load` |
| `00418940` | `0x16` | `Fl_Cancelar` |

Entre e após esses nomes aparecem campos `0008000C`, zeros, um GUID armazenado em little-endian (`33AD4F39-11CF-6699-AA00-0CB793D36000`, representação textual convencional) e referências a nomes de runtime como `VBA6.DLL` e `__vba...`. O bloco aparenta ser metadata estruturada associada ao runtime VB6 e a nomes de eventos, não uma simples lista ASCII.

**Limite importante:** a presença do texto `Form_Load` no bloco `004188C0` é evidência de metadata nominal do evento. O bloco examinado não contém, no registro correspondente, um endereço explícito `004B4F50`, índice de procedure inequivocamente decodificado ou ponteiro direto para o handler. Portanto, não se afirma que o formato completo do registro de evento nem o mecanismo de dispatch foram decodificados.

## 6. Descriptor do formulário e comparação

O descriptor `0040CDF0` começa com os campos já inventariados em AUD-242. Seu campo +18 aponta para `00418074`; o campo +24 aponta para `0040CE28`. A área `0040CE28` contém uma sequência de pares de DWORDs (vários marcadores `00000007` seguidos de ponteiros para estruturas em `00422...`), além de um elemento com marcador `00000006` e ponteiro `0041A100`, e uma referência final a `0041888C`. Isso é compatível com uma tabela de descritores/controles ou recursos vinculados ao formulário, mas a semântica dos marcadores e de cada entrada não foi provada nesta etapa.

A comparação com descriptors conhecidos mostra que `0040E73C` (modVBGuard) e `0040CF40` (frmImgBola) têm estruturas com campos e ponteiros próprios, diferentes do layout superficial de `0040CDF0`. Não se deve transferir offsets/semânticas entre descriptors apenas por semelhança. O descriptor de `frmConfigGeralRodada` em `00419C8C` também possui organização distinta.

## 7. Correlação com handlers já estabelecidos

- `frmSorteioRandomico.Form_Load`: entrypoint `004B4F50`, corrigido e sustentado por inventário/disassembly em AUD-245.
- `tmrSorteio_Timer`: `004B9E10`.
- `Form_Unload`: `004B6F90`.
- Handler de Cancelar identificado em AUD-201/AUD-245: `004B0420`.

O texto `Form_Load` em `004188C0` é coerente com o handler `004B4F50`, mas não fornece, sozinho, a associação endereço↔índice de evento. A varredura de chamadas diretas para `004B4F50` em AUD-246 encontrou zero CALL rel32 e zero referências DWORD absolutas na seção `.text`. O resultado permanece compatível com dispatch por runtime VB6, thunks ou estruturas fora de `.text`, sem identificar qual mecanismo foi empregado.

O nome `Fl_Cancelar` não foi associado ao handler `004B0420`: sem decodificação do registro/índice e sem correspondência inequívoca, essa associação seria especulativa. Da mesma forma, `cmdOk_Click` não foi mapeado a um VA nesta auditoria.

## 8. Conclusões

1. O registro `0041805C` referencia o descriptor `0040CDF0`, o bloco `004188C0` e o pool de nomes `00418390`; a relação estrutural é observável diretamente nos bytes.
2. O bloco `004188C0` contém os nomes UTF-16 `cmdOk_Click`, `Form_Load` e `Fl_Cancelar`, além de campos/GUID e nomes de runtime VB6.
3. A metadata nominal `Form_Load` é coerente com o entrypoint corrigido `004B4F50`, mas ainda não foi decodificada uma ligação direta entre o registro e esse VA.
4. `004DC024` permanece classificado como endereço de estado escalar/global, não como instância viva comprovada.
5. Não há base suficiente nesta etapa para resolver a materialização da instância, o mecanismo completo de event binding, o destino virtual `+0x7A8` ou a semântica de `Fl_Cancelar`.

## 9. Próxima etapa técnica

A próxima investigação deve decodificar o formato binário dos registros de evento usando comparação diferencial entre vários formulários: localizar blocos análogos a `004188C0`, associar nomes de eventos conhecidos a entrypoints já validados, identificar os campos que variam por handler e testar se os índices correspondem a tabelas de dispatch ou thunks. Em paralelo, rastrear a criação/materialização de `frmSorteioRandomico` sem inferir instância a partir de endereço global não confirmado. Só então retomar o caminho do timer e do slot `+0x7A8`.

## 10. Segurança e limites operacionais

Esta foi análise estática. Não houve execução de `Sorteio.exe`, conexão do aplicativo ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`. Nenhum arquivo do executável original foi alterado.