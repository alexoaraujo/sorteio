# AC-TOOL-EVAL-04 — Inventário estático de Forms e controles

Data: 2026-12-19  
Fonte: artefato parser-output.txt do run visualbasic-rs 50463162223.  
Alvo SHA-256: 1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1.

## 1. Contagem reconciliada

| Objeto | Formdata VA | Tamanho | Linhas de controle no formdata | Controles distintos | Contagem ObjectInfo |
|---|---:|---:|---:|---:|---:|
| frmConfigura | 00401DB8 | 0x4EE | 24 | 24 | 25 |
| frmVBGuard | 0040566C | 0x1847 | 11 | 9 | 10 |
| **Total** | — | — | **35** | **33** | **35** |

A diferença de frmVBGuard é explicada pelo array de controles cmdAcao(0..2): três instâncias no formdata, um nome-base de controle. A contagem ObjectInfo inclui a própria Form; por isso 24+1=25 e 9+1=10. O total de 35 células de controle segue coerente com a soma 25+10.

## 2. frmConfigura — configuração principal

- Caption: Altera Configurações (texto com acentuação parcialmente corrompida na saída de console).
- Formdata: VA 00401DB8, size 0x4EE, stream 1173, own 97.
- BackColor #E0E0E0, ScaleMode 1, BorderStyle 3, MaxButton 0, MinButton 0, ShowInTaskbar 0, StartUpPosition 2.
- ClientSize reportado: 45,330,4710,6255.
- Controles top-level: optLotoMania, optLoto, cmdOk.
- optLoto tem Value=255; ambos os OptionButtons usam fonte MS Sans Serif 8pt Bold.
- txtUsuario e txtSenha têm PasswordChar *; não há valor de credencial recuperado neste dump.

### Hierarquia de controles

| Container | Controles filhos | Papel inferível apenas pela legenda |
|---|---|---|
| Frame1 — Conexão | txtSenha, txtUsuario, txtNm_Server, txtNm_Database, Label9, Label3, Label2, Label1 | campos de servidor/banco e usuário/senha |
| Frame2 — EMAIL | txtEMailFromAddress, txtEMailFromName, txtEMailRemoteHost, Label6, Label5, Label4 | remetente, conta e host de email |
| Frame3 — Modelo EMAIL | txtHTM, txt, Label8, Label7 | caminhos/conteúdo HTM e TXT |
| Form | optLotoMania, optLoto, cmdOk | escolha de modalidade e confirmação |

As legendas e nomes descrevem a interface, mas não provam como os valores são persistidos nem qual API de banco/email é chamada. A lógica deve ser recuperada dos handlers e consumidores.

## 3. frmVBGuard — diálogo de erro

- Caption: OCORREU UM ERRO INESPERADO!!!
- Formdata: VA 0040566C, size 0x1847, stream 6126, own 1179.
- ScaleMode 1, ControlBox 0, StartUpPosition 2.
- ClientSize reportado: 45,270,6615,4980.

| Controle | Instâncias/Tipo | Caption ou propriedades relevantes |
|---|---|---|
| cmdImprimir | CommandButton | Imprimir este ERRO |
| cmdAcao(0) | CommandButton array | Sair do Sistema |
| cmdAcao(1) | CommandButton array | Ignorar e Continuar |
| cmdAcao(2) | CommandButton array | Tentar Novamente |
| cmdEmail | CommandButton | Enviar e-mail; imagem associada reportada com 1123 bytes |
| Frame2 | Frame | Como este erro ocorreu?; contém TxtCondErro multiline |
| Frame1 | Frame | Detalhes do Erro; contém TxtErro multiline/Locked, fonte Courier 9pt |
| ImgMeta | Image | Picture associada reportada com 3143 bytes |
| lblInfo | Label | texto informativo; payload binário do controle 165 bytes |

Os três botões cmdAcao compartilham o mesmo controle array e o mesmo handler Click estático 0040D200, consistente com o sink comum do array. O significado de cada índice precisa ser confirmado no corpo da função; as legendas fornecem somente o rótulo visual.

## 4. Recursos e reconstrução visual

- frmConfigura possui formdata de 0x4EE bytes.
- frmVBGuard possui formdata de 0x1847 bytes.
- cmdEmail e ImgMeta têm dados de imagem incorporados.
- O parser informa os tamanhos dos recursos, mas este relatório não exporta os bytes FRX nem valida a renderização em VB6.
- A recuperação completa ainda requer extração dos streams binários, conversão das propriedades para arquivos FRM/FRX candidatos e comparação visual em VM Windows com controles compatíveis.

## 5. Automação

Script adicionado: extract_vb6_form_inventory.py.

O workflow REA-AC-visualbasic-rs.yml foi ampliado e validado no run 50463927399 (sucesso; artefato 17300092417). O JSON confirma 35 linhas formdata, 33 controles distintos e as contagens 24/9 por formulário. O workflow publica:
- form-controls.tsv: um registro por instância encontrada no formdata, incluindo hierarquia, tipo, índice e propriedades textuais.
- form-controls.json: totais por objeto, linhas de formdata e controles distintos.

O script trabalha apenas sobre o texto emitido pelo parser; não executa nem modifica o PE.

## 6. Próximas etapas

1. Confirmar os dois sinks Load no Ghidra (AC-R53).
2. Recuperar streams de formdata e payloads de imagem com offsets e hashes.
3. Reconstituir hierarquia, TabIndex, Bounds, fontes e propriedades em arquivos FRM/FRX candidatos.
4. Correlacionar txtNm_Server, txtNm_Database, txtUsuario, txtSenha com o fluxo de persistência sem inferir SQL/ODBC antes da prova.
5. Correlacionar os campos EMAIL com as imports MAPI e funções de envio, sem assumir que txtEMailRemoteHost é SMTP até confirmar o consumidor.


## Revisão de consistência — tamanhos de payload (run 50463927399)

A releitura do artefato bruto `ac-visualbasic-rs-evaluation` (ID `17300092417`) distinguiu duas medidas: `form-controls.tsv` registra o tamanho total do fluxo de propriedades (`cmdEmail` 1123 bytes; `ImgMeta` 3159 bytes), enquanto o valor da propriedade `Picture` tem 1086 bytes para `cmdEmail` e 3143 bytes para `ImgMeta`. A menção de 3143 bytes neste relatório refere-se ao payload Picture, não ao fluxo completo de propriedades.


## AC-TOOL-EVAL-05 — extração binária de Picture (run 50466000818)

Foi criado `extract_vb6_form_pictures.rs`, usando a API pública do parser `visualbasic-rs` para percorrer os dois `formdata` e cada propriedade decodificada. A extração escreve os bytes retornados por `PictureData::bytes()` (payload após o DWORD de tamanho, incluindo o cabeçalho OLE de 8 bytes), além de um manifesto com VA, controle, índice, propriedade, offset relativo ao formdata e tamanho.

Run [50466000818](https://github.com/alexoaraujo/sorteio/actions/runs/50466000818), workflow success, artefato ID `17300847553`, SHA-256 ZIP `751a161c7bc47fe66eaad28aee5930a88a8682e7aced74ee4eaeeeb78aa99b4d`. A etapa de extração terminou com `embedded_picture_payloads=2`; o hash do PE antes/depois permaneceu `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`.

| Form | Controle | Offset dentro do formdata | Bytes do payload | SHA-256 |
|---|---|---:|---:|---|
| frmVBGuard | cmdEmail | 0x60E | 1086 | `bd00d5c13fa5f256216c89e513437f59834eaca08339c63232926657b0b99bb6` |
| frmVBGuard | ImgMeta | 0xB37 | 3143 | `201ccaf22e2c994f1ac9ab48bfdbc6909670a18d3a9551f65c6e897e60059b2a` |

O fluxo de propriedades do controle é maior que o payload Picture porque contém os demais bytes do registro e os cabeçalhos/terminadores do formato. Assim, `cmdEmail=1123` e `ImgMeta=3159` no inventário não contradizem os payloads Picture de 1086 e 3143 bytes. O payload ImgMeta contém assinatura `GIF89a` a partir do offset +8 do blob Picture, compatível com o cabeçalho OLE descrito pelo parser. O conteúdo cmdEmail apresenta cabeçalho ICO válido: `reserved=0`, `type=1`, `count=2`; as duas entradas descrevem imagens 32×32 (744 bytes, offset 38) e 16×16 (296 bytes, offset 782), ambas dentro dos 1078 bytes internos. Isso confirma estruturalmente o formato ICO.

**Limite:** foram extraídos os bytes da propriedade Picture embutida no formdata, não um arquivo FRX original autêntico. Não foi feita ativação de ActiveX nem renderização em VB6. A próxima etapa é identificar/decodificar o payload cmdEmail e produzir uma reconstrução FRM/FRX candidata, preservando o blob original e comparando offsets/hash.


A validação do ICO foi feita sobre os bytes extraídos no run 50466000818: após o cabeçalho OLE de 8 bytes, o diretório ICO informa duas imagens e os limites de ambos os recursos permanecem dentro do payload. Hash do ICO interno (bytes após os 8 bytes OLE): `8cc2a1a89bad2dafbb07ef917886edc564b3e3ac86a3db626783ffa392107583` (1078 bytes). O GIF interno de ImgMeta tem 3135 bytes, começa com `GIF89a` e SHA-256 `bb1df0fa7a793a7c56cf3f2f163c8481e813821e9459bd2dfd82d873ab09f632`. O blob Picture original completo permanece preservado em paralelo com os hashes já listados.

## AC-TOOL-EVAL-06 — exportação dos formatos internos (run 50466141403)

O extrator foi ampliado para manter o blob Picture original e exportar também o conteúdo interno após o cabeçalho OLE de 8 bytes quando a assinatura é reconhecida. Run [50466141403](https://github.com/alexoaraujo/sorteio/actions/runs/50466141403), artifact ID `17301047346`, SHA-256 ZIP `31c0df65a1488d20adffe998470881e0821fe20590fab777eb911892d11d9290`. O artefato contém os dois blobs originais (`.bin`) e os arquivos decodificados `.ico` e `.gif`, além de manifesto e hashes.

| Controle | Formato interno | Tamanho | SHA-256 |
|---|---|---:|---|
| cmdEmail | ICO | 1078 | `8cc2a1a89bad2dafbb07ef917886edc564b3e3ac86a3db626783ffa392107583` |
| ImgMeta | GIF89a | 3135 | `bb1df0fa7a793a7c56cf3f2f163c8481e813821e9459bd2dfd82d873ab09f632` |

O ICO foi validado estruturalmente: cabeçalho `00 00 01 00`, duas entradas; imagem 32×32 com 744 bytes no offset 38 e imagem 16×16 com 296 bytes no offset 782, ambas terminando dentro dos 1078 bytes do arquivo. O GIF inicia com `GIF89a` e preserva os 3135 bytes internos. Os dois arquivos podem agora ser tratados como recursos extraídos, sem depender de renderização de controles ActiveX.

A verificação de integridade do run 8 confirma SHA-256 do PE antes/depois idêntico ao baseline. Os bytes `.bin` completos permanecem incluídos para permitir auditoria/reextração, e os `.ico`/`.gif` são derivados apenas do conteúdo depois do cabeçalho OLE identificado pelo formato.


## AC-TOOL-EVAL-07 — propriedade Icon do formulário (run 50466235385)

O extrator foi ampliado para percorrer também as propriedades do próprio designer Form, além das propriedades dos controles. O run [50466235385](https://github.com/alexoaraujo/sorteio/actions/runs/50466235385) terminou com sucesso; artefato ID `17301101291`, SHA-256 ZIP `849617359838bf05fb6ccfabd6010f8c020477a25523a08fa5e3a02b21c372e2`.

A propriedade `frmVBGuard.Icon` foi extraída como blob Picture de 1086 bytes e conteúdo ICO interno de 1078 bytes. SHA-256 do blob OLE completo: `f5d3fb6496a52d19cd34b871973b924db3f5061871b57fb05b9093b927e5e920`; SHA-256 do ICO interno: `752b8d5bc353d45553d6c65216d5e2b4ffa7d195fa21fcba0bdf47a3370319ac`. O ICO da propriedade Icon é distinto do ICO de `cmdEmail` (mesmo tamanho, conteúdo/hash diferente). A propriedade Icon de `frmConfigura` foi reportada como default e não gerou payload.

O run 9 ainda expôs um defeito de formatação TSV apenas na nova linha form-level (delimitadores escapados literalmente); o conteúdo binário e os hashes foram gravados corretamente. O extrator foi corrigido no commit `95bba5f0e6cb3dafb077e1da1e40b54bf9bc1d29`; a validação final do manifesto corrigido está no run 10 em andamento.


A correção do manifesto foi validada no run [50466442542](https://github.com/alexoaraujo/sorteio/actions/runs/50466442542), artefato ID `17300707829`, SHA-256 ZIP `340ce4167e05913d5571b2fd2ad0adc6c118e3f4ead4882dba57fefd074883bf`. As três linhas (`frmVBGuard.Icon`, `cmdEmail.Picture`, `ImgMeta.Picture`) agora estão corretamente tabuladas; os seis hashes dos blobs e dos conteúdos ICO/GIF foram preservados. O SHA-256 do PE antes/depois continua idêntico ao original. **Extração dos recursos Picture/Icon encontrados nos dois formdata: concluída.** A conversão/reconstrução de FRM/FRX e renderização continuam pendentes.
