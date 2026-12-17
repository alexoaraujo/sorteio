# REV32-C — reconstrução da recuperação de conexão

Data: 2026-12-17  
Branch: `decompiler`

## Evidência estática revisitada

Rotina `RecuperaRegistro` em `frmConfigura.frm`:

| Dado | Chamada GetSetting | Campo de destino | Observação |
|---|---:|---:|---|
| Nm_Server | `00408D83` | `+0x34` | Default literal específico do ambiente, omitido |
| Nm_Database | `00408E03` | `+0x38` | Default literal de banco, omitido |
| User | `00408EF6` | `+0x3C` | Default é passado por CRIPTO antes de GetSetting |
| Password | `00409006` | `+0x40` | Default é passado por CRIPTO antes de GetSetting |
| StrConexao | `004090A3` | `+0x44` | Template ODBC com marcadores |

Após a leitura, a rotina monta/normaliza a string de conexão. A evidência mostra tratamento separado de `[Nm_Server]` e `[Nm_Database]`, além de inspeção case-insensitive dos tokens `UID=` e `PWD=` para localizar/substituir valores. O código faz varredura caractere a caractere e não é simplesmente uma única chamada VB6 `Replace`.

**Importante:** os valores concretos de servidor, banco e defaults de credenciais foram omitidos deste relatório. Eles são dados do ambiente original, não requisitos para a camada genérica reconstruída.

## Decodificação e preenchimento de controles

- User é passado por `CRIPTO` em `00409C24`; o retorno é atribuído ao Text de `txtUsuario` por setter `+0xA4` em `00409C79`.
- Password é passado por `CRIPTO` em `00409D28`; o retorno é atribuído ao Text de `txtSenha` por setter `+0xA4` em `00409D7D`.
- Os campos Nm_Server e Nm_Database são atribuídos aos controles correspondentes pelos setters Text `+0xA4`.
- EMail é recuperado com default sentinela `CRIPTO` e atribuído aos cinco controles identificados em REV32-B.

## Implementação adicionada

O módulo `reconstruido/modPersistencia.bas` agora inclui:

- `CarregarConexao`: lê as cinco chaves, decodifica User/Password com CRIPTO e expande os quatro marcadores conhecidos.
- `CarregarEmail`: lê as cinco chaves com default fornecido pelo chamador.
- As rotinas anteriores de gravação permanecem.

Os defaults originais são parâmetros, não constantes embutidas, para evitar reproduzir dados de infraestrutura e credenciais. O chamador deve fornecer os defaults de User/Password no formato transformado por CRIPTO.

## Limite importante da implementação

A expansão com `Replace` é uma aproximação legível dos quatro marcadores. A rotina original varre a string e inspeciona `UID=`/`PWD=` em maiúsculas; por isso, a equivalência em casos de templates customizados, tokens repetidos, diferenças de caixa ou campos ausentes **não está certificada**. Não declarar a reconstrução como byte-a-byte ou funcionalmente equivalente até comparar em VB6 x86 com vetores fictícios.

## Próxima prova prioritária

1. Descrever com precisão os ramos de `UID=` e `PWD=` (posição, delimitador e limites de varredura).
2. Implementar a varredura fiel sem incorporar os defaults originais.
3. Extrair a leitura dos cinco campos EMail e confirmar o sentinela comum.
4. Testar CRIPTO + persistência com perfis temporários LOTO/LOTOMANIA.
5. Validar o comportamento no VB6 x86.

## Classificação

- **Confirmado por instrução:** cinco GetSetting, campos destino, duas chamadas CRIPTO e atribuição de User/Password aos TextBoxes.
- **Confirmado por literal, conteúdo omitido:** defaults de servidor/banco/credenciais e template de conexão.
- **Inferido / implementação aproximada:** equivalência de `Replace` com a varredura original.
- **Pendente:** teste runtime e parser fiel de UID/PWD.
