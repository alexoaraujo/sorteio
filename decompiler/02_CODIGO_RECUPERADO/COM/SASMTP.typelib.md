# SASMTP.dll — TypeLib SASMTPLib

- PE32 x86; file version 1.0.1.0; SoftArtisans, Inc.
- TypeLib SASMTPLib 1.0, LIBID {258FA12C-45E4-11D3-9678-0090273F1EE9},
  LCID 1033, 26 TypeInfos.
- Imports incluem WSOCK32, OLE32 e OLEAUT32.
- Strings incluem SA-SMTPMail 1.0 e mensagens de falha SMTP.

| Interface | IID | Coclass | CLSID | Funcoes |
|---|---|---|---|---:|
| IRecipient | {258FA138-45E4-11D3-9678-0090273F1EE9} | CoRecipient | {258FA139-45E4-11D3-9678-0090273F1EE9} | 3 |
| IRecipientsCollection | {258FA13A-45E4-11D3-9678-0090273F1EE9} | CoRecipientsCollection | {258FA13B-45E4-11D3-9678-0090273F1EE9} | 6 |
| IAttachment | {258FA13C-45E4-11D3-9678-0090273F1EE9} | CoAttachment | {258FA13D-45E4-11D3-9678-0090273F1EE9} | 1 |
| IAttachmentsCollection | {258FA13E-45E4-11D3-9678-0090273F1EE9} | CoAttachmentsCollection | {258FA13F-45E4-11D3-9678-0090273F1EE9} | 5 |
| IHeader | {258FA140-45E4-11D3-9678-0090273F1EE9} | CoHeader | {258FA141-45E4-11D3-9678-0090273F1EE9} | 1 |
| IHeadersCollection | {258FA142-45E4-11D3-9678-0090273F1EE9} | CoHeadersCollection | {258FA143-45E4-11D3-9678-0090273F1EE9} | 5 |
| ISMTPMail | {258FA144-45E4-11D3-9678-0090273F1EE9} | CoSMTPMail | {258FA145-45E4-11D3-9678-0090273F1EE9} | 80 |
| ISMTPDictionary | {258FA146-45E4-11D3-9678-0090273F1EE9} | CoSMTPDictionary | {258FA147-45E4-11D3-9678-0090273F1EE9} | 15 |

Strings de registro confirmam ProgIDs versionados SoftArtisans.Recipient.1,
SoftArtisans.SMTPMail.1, SoftArtisans.Attachment.1 e colecoes.

A DLL nao aparece como Object/Reference em Project.vbp e nao foi encontrado
ProgID SoftArtisans no export Sorteio/decompile/Sorteio.bas. A presenca no
pacote nao prova uso pelo executavel.


## Revisão de strings — 2026-12-13

A inspeção do binário confirma ProgIDs SoftArtisans.SMTPMail/SMTPDictionary, classes CoSMTPMail/CoSMTPDictionary e mensagens de conexão SMTP. Isso demonstra a capacidade da DLL, mas não uma chamada pelo Sorteio: nenhuma referência direta no VBP/forms foi confirmada. Ver [ANALISE_ESTATICA_BINARIOS_2026-12-13.md](ANALISE_ESTATICA_BINARIOS_2026-12-13.md).