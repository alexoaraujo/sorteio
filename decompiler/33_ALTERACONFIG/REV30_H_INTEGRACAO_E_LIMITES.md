# REV30-H — integração do projeto AlteraConfig reconstruído

Data: 2026-12-17  
Branch: `decompiler`  
Projeto original: `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/Project.vbp`  
Blob VBP: `1edd3935a3a442cb3a3f575dd63c378fe303012c`.

## 1. Identidade do projeto original

O arquivo VBP original declara:
- `Type=Exe`;
- `Name=AlteraConfig`;
- `ExeName32=AlteraConfig.exe`;
- `Startup="frmConfigura"`;
- `Form=frmConfigura.frm`;
- `Module=modVBGuard; modVBGuard.bas`;
- `Form=frmVBGuard.frm`;
- referência OLE Automation (`stdole2.tlb`);
- versão 1.04.0.

A lista de dependências original é pequena: o projeto VBP examinado não declara ADO, DAO nem OCX de terceiros. A presença de objetos COM globais em runtime não deve ser confundida com uma referência de banco de dados no VBP.

## 2. Estrutura de integração proposta

A reconstrução deve permanecer separada das listagens x86 originais:

```text
AlteraConfig_Reconstructed/
  AlteraConfig.vbp
  frmConfigura.frm
  frmVBGuard.frm
  modPersistencia.bas
  modCRIPTO.bas
  modVBGuard.bas
  modConfiguracao.bas
  README_RECONSTRUCAO.md
  MAPA_EQUIVALENCIA.md
  PENDENCIAS.md
  TESTES_REGRESSAO.md
```

Regras:
- `frmConfigura.frm` é reconstrução visual/funcional; não sobrescrever o dump x86 original.
- Os nomes de controles devem preservar os identificadores recuperados, incluindo o TextBox de TXT chamado literalmente `txt`.
- `StrConexao` é campo interno, não controle TextBox.
- `modPersistencia.bas` encapsula GetSetting/SaveSetting; não abre arquivo `meta.ini`.
- `modCRIPTO.bas` preserva a transformação VB6/ANSI observada e deve ser validado por vetores de teste antes de uso.
- `modVBGuard.bas` documenta e implementa o fluxo de erro de forma independente, sem assumir que os endereços/slots COM do executável possam ser copiados literalmente para um projeto novo.

## 3. Contratos funcionais agora disponíveis

### Formulário principal

- `Form_Load`: monta Caption com três componentes de versão e chama `RecuperaRegistro`.
- `optLoto_Click`: chama `RecuperaRegistro`.
- `optLotoMania_Click`: chama `RecuperaRegistro`.
- `cmdOk_Click`: solicita confirmação, lê campos, ofusca User/Password, substitui marcadores, persiste Conexao, metadados META.INI e EMail.

### Campos de conexão

| Campo | Offset original | Controle |
|---|---:|---|
| Nm_Server | +0x34 | txtNm_Server |
| Nm_Database | +0x38 | txtNm_Database |
| User | +0x3C | txtUsuario |
| Password | +0x40 | txtSenha |
| StrConexao | +0x44 | campo interno |

### Campos EMail

| Key | Controle |
|---|---|
| FromName | txtEMailFromName |
| FromAddress | txtEMailFromAddress |
| RemoteHost | txtEMailRemoteHost |
| HTM | txtHTM |
| TXT | txt |

### Outros campos expostos pelo mapa +0x710

| Nome | Offset | Estado |
|---|---:|---|
| AbreDialogoImpressao | +0x48 | campo mapeado; consumidor pendente |
| ImprimeNotaAbaixoColorida | +0x4C | campo mapeado; consumidor pendente |
| PathFotos | +0x50 | campo mapeado; consumidor pendente |
| LayOutPlano | +0x54 | campo mapeado; consumidor pendente |
| Cd_Cliente | +0x58 | Variant BYREF I2 no mapa |

Esses cinco campos não devem receber controles ou persistência inventados.

## 4. Registro — contrato de armazenamento

A camada de persistência usa as funções VB6 `GetSetting` e `SaveSetting`, portanto o armazenamento é o Registro do usuário corrente, sob `Software\\VB and VBA Program Settings`.

Namespaces:
- `LOTO`;
- `LOTOMANIA`;
- `META.INI` / seção `LOTO`.

Seções e chaves:
- `Conexao`: Nm_Server, Nm_Database, User, Password, StrConexao;
- `EMail`: FromName, FromAddress, RemoteHost, HTM, TXT;
- `META.INI/LOTO`: Cd_Cliente, Cliente, CopyRight, Sistema.

Não copiar valores de ambiente, endereços internos, usuário ou senha do arquivo auxiliar versionado para o código reconstruído. A configuração de teste deve usar valores fictícios e um hive de Registro descartável.

## 5. Limites de integração

1. Os arquivos `.frm` de referência contêm listagem x86, não código VB6 original compilável.
2. O VBP original fornece identidade, startup e referências; não fornece por si só os corpos fonte.
3. A equivalência CRIPTO depende da code page ANSI do sistema, de comprimento e de tratamento de caracteres nulos/acentuados.
4. Os três valores de versão no Caption ainda não têm semântica comercial identificada.
5. O slot +0x300 ainda precisa ser ligado individualmente a `optLoto` ou `optLotoMania`.
6. O consumidor externo do mapa global `0x0040E038` permanece não demonstrado.
7. O fluxo de erro é reconstruído estaticamente; a retomada de execução dos botões não está provada.
8. Não foi realizada compilação, teste MAPI, impressão nem conexão SQL.

## 6. Segurança do material de referência

Foi identificado arquivo auxiliar `meta.ini` contendo valores de conexão e credenciais. O arquivo deve ser tratado como artefato sensível, não como template distribuível. Não reproduzir seus valores em commits, exemplos, logs ou testes. Se esses valores corresponderem a um ambiente ainda ativo, rotacionar as credenciais e removê-las do histórico público conforme o procedimento de segurança do projeto.

## 7. Estado REV30-H

- Identidade e configuração do VBP: **CONFIRMADAS**.
- Mapa de formulários/módulos: **CONFIRMADO**.
- Contratos funcionais principais: **DOCUMENTADOS**.
- Projeto integrado/recompilável: **AINDA NÃO ENTREGUE**.
- Dependências COM/OCX externas: **NÃO DEMONSTRADAS NO VBP ORIGINAL**.
- Execução equivalente: **NÃO TESTADA**.

## 8. Critério de fechamento do REV30

REV30 fecha somente quando:
- o projeto reconstruído contém todos os controles e eventos necessários;
- a camada de Registro tem testes com hive isolado;
- CRIPTO passa vetores ANSI/Unicode documentados;
- o fluxo de erro é testado sem enviar e-mail ou abrir banco real;
- cada rotina tem referência ao VA e ao trecho de evidência;
- todos os itens inferidos e pendentes permanecem identificados.

Próximo marco: REV31 — construção dos módulos fonte reconstruídos e testes automatizados de persistência/CRIPTO, mantendo os artefatos x86 originais imutáveis.
