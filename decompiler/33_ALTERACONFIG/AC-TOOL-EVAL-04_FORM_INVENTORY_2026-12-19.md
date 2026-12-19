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

A releitura do artefato bruto `ac-visualbasic-rs-evaluation` (ID `17300092417`) mostrou que a linha de `form-controls.tsv` para `ImgMeta` registra `binary_size=3159`, não 3143 como constava na versão anterior deste relatório. O texto foi corrigido para 3159. `cmdEmail` permanece com 1123 bytes e `lblInfo` com 165 bytes. Esses números são os tamanhos reportados pelo parser no inventário do formdata; ainda não são uma extração/hash independente dos blobs FRX. A validação binária continua pendente.
