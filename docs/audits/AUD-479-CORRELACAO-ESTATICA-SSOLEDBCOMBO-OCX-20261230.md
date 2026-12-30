# AUD-479 — CORRELACAO ESTATICA DO CONTROLE SSOleDBCombo COM O PACOTE LEGADO

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: c97f237270f200301936dd0878cfd5415e14775e

## 1. Objetivo

Investigar se o inventario do projeto VB6 e o pacote de distribuicao permitem identificar, sem carregar ActiveX, a biblioteca que implementa o controle declarado como `SSDataWidgets_B_OLEDB.SSOleDBCombo` em `frmConfigGeralRodada`. A finalidade e preparar a resolucao estatica do contrato COM usado pelo handler `cmdAtualizar`.

## 2. Evidencias coletadas

### 2.1 Declaracoes VBP

Leitura de `D:\PROJETO-AUDITORIA\AUDITORIA\PEOS_SORTEIO\VBP_DECLARACOES.csv` (29 linhas):

- Linha 14: `Form=frmConfigGeralRodada.frm`.
- Linha 9: `Object={00000000-0000-0000-0000-000000000000}##0; ssdw3bo.ocx`.
- A declaracao de `ssdw3bo.ocx` usa GUID nulo e nao identifica uma TypeLib por GUID/versao.
- O inventario tambem declara `tidate6.ocx`, `titime6.ocx`, `tinumb6.ocx`, `ssa3d30.ocx`, `ctrlPainel.ocx`, `todg6.ocx` e `ctrlCartela15.ocx`.

### 2.2 Catalogo de controles

Leitura de `CATALOGO_CONTROLES.csv`:

- `frmConfigGeralRodada.frm`, linha 384: `SSDataWidgets_B_OLEDB.SSOleDBCombo,cboTipoRodada`, offset `00027B59`.
- Linha 292: outro `SSDataWidgets_B_OLEDB.SSOleDBCombo`, nome `cboTipoSerie`, offset `00027375`.
- O formulario possui dois controles declarados com o mesmo tipo COM, nao apenas o combo de TipoRodada.
- O catalogo lista ainda `chkHabilitarPreVenda` como `Threed.SSCheck`, sem relacao demonstrada com `Fl_ValorPremioFixo`.

### 2.3 Inventario do CAB

Leitura de `COMPARACAO_MEMBROS_CAB.csv`:

- O membro `ssdw3bo.ocx` consta no CAB.
- SHA-256 do membro: `252848027D55415F24BACD84954F920DCFC4423D229824A9777AF460AFB4AADE`.
- O inventario registra correspondencias com arquivos extraidos em `original\Loto\Sorteio\Sorteio_Cab\ssdw3bo.ocx` e `novo-projeto\decompiler-original\Loto\Sorteio\ssdw3bo.ocx`, ambos marcados como hash igual ao membro CAB.
- A presenca do arquivo no pacote e a correspondencia textual do nome de biblioteca/controle sao indicios convergentes, mas nao substituem a leitura da TypeLib nem provam isoladamente que esse OCX exporta a classe exata.

## 3. Resultado e limites

A evidencia estabelece:

1. O formulario declara dois controles do tipo `SSDataWidgets_B_OLEDB.SSOleDBCombo`.
2. O projeto referencia o arquivo `ssdw3bo.ocx` pelo nome, mas o registro VBP disponivel nao traz GUID/versao de TypeLib valido.
3. O mesmo nome de arquivo OCX consta no inventario do pacote CAB com hash SHA-256 registrado.

Ainda nao foi demonstrado:

- o LIBID, versao e LCID da TypeLib contida no OCX;
- o CLSID da classe `SSOleDBCombo`;
- os DISPIDs, nomes, tipos e flags dos membros invocados pelo binario;
- se os argumentos imediatos observados em `cmdAtualizar` correspondem a membro, indice de propriedade ou outro protocolo de late binding;
- se o accessor em `0047C63D` le `cboTipoRodada`, `cboTipoSerie` ou outro objeto;
- qualquer relacao causal entre uma opcao FRX e o valor de `Fl_ValorPremioFixo`.

A ocorrencia de dois controles com a mesma classe impede atribuir a chamada late-bound a `cboTipoRodada` apenas pelo nome da classe.

## 4. Proxima etapa tecnica

Executar somente parsing estatico do arquivo `ssdw3bo.ocx` (sem LoadLibrary, COM activation, regsvr32 ou registro de componentes) para localizar:

- diretorio de recursos e possivel TypeLib embutida;
- cabecalho MSFT/SLTG de TypeLib, se presente;
- LIBID, versao, LCID, coclasses, interfaces e DISPIDs;
- strings de nomes de propriedades/metodos relacionadas a combo, DataField, BoundColumn, Text, Value, ListIndex e SelectedItem, sem presumir que qualquer uma delas seja o accessor observado.

Se a TypeLib nao estiver embutida, registrar a lacuna e procurar metadados estaticos/documentacao do pacote. Nao usar automacao COM para extrair informacoes.

## 5. Decisao de engenharia

Nenhuma alteracao funcional em VB6, C# ou Python. Nao mapear o slot vtable `+0x37C`, o argumento `0x2E` ou o VARIANT de `0047C63D` para um membro/controle sem evidencia independente. Manter `Fl_ValorPremioFixo` sem semantica reconstruida.

## 6. Limites operacionais

- Somente leitura estatica de inventarios e metadados.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso a banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- Nenhuma alteracao nos projetos VB6/C#/Python.
- `main` intocada; sem merge, promocao, reset ou force-push.
