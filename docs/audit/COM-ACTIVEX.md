# Engenharia reversa estática — COM, ActiveX, OCX, DLL e TLB

## Método e limites

Foram analisados cabeçalhos PE, arquitetura, seções, imports, exports e strings dos 10 arquivos OCX e 20 DLLs da árvore main, além de Sorteio.exe e STDOLE2.TLB. Nenhum componente foi registrado, instanciado ou executado. O registro COM do Windows, licenças em runtime, eventos reais e compatibilidade de instalação permanecem não testados.

Todos os 10 OCX e os 20 DLLs examinados são PE32 x86 (máquina 0x14c). Os controles VB6 próprios exportam as funções padrão de servidor COM DllCanUnloadNow, DllGetClassObject, DllRegisterServer e DllUnregisterServer.

## Executável principal

Sorteio.exe:
- 909.312 bytes; SHA-256 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3.
- PE32 x86; Windows GUI; seções .text, .data e .rsrc.
- Import estático direto observado: MSVBVM60.DLL.
- Strings de dependência: ctrlCartela15.ocx, ctrlPainel.ocx e Cartela15.ctrlCartela15.
- A tabela de imports não enumera todos os componentes COM carregados dinamicamente.

## DataEnvironment e fronteira ADO

O inventário `Sorteio.txt` lista:
- `envJogoBingo`, com `Proc_1_0_47ACD0` e `Proc_1_1_47B890`.
- `qryBINGO`, com `Proc_11_0_49EF10`.

Em `Sorteio.bas`, `Proc_1_0_47ACD0` (linhas 227–428) manipula propriedades do property bag. Os nomes recuperados são `Data Source` (linha 248), `Initial Catalog` (279), `User ID` (310) e `Password` (341). O contexto de erro identifica `DataEnvironment_Initialize` / `envJogoBingo` (linhas 382–384). Os nomes não revelam valores efetivos; nenhum host, banco, usuário ou senha foi inferido. Nenhuma conexão foi aberta.

`Proc_11_0_49EF10` (linhas 9.078–9.602) configura o objeto `qryBINGO` por chamadas COM/ADO e apresenta `sp_SORTEIO` como contexto de erro (linhas 9.560–9.564). O primeiro bloco contém sete nomes únicos: `ID_Rodada`, `BolaSorteada`, `Fl_Cancelar`, `Cd_Jogada`, `Qt_JogadoresParaBater`, `Cartela` e `FimRodada`. Um segundo bloco repete quatro deles sem tipos recuperáveis. Os códigos/tipos estão detalhados em `SQL-PARAMETERS.csv`.

O call site interno foi localizado: `Proc_15_38_4D0750` (`SortearBola`) chama diretamente `Proc_11_0_49EF10` em VA `0x004D13CF`, alvo `0x0049EF10`. O chamador passa ID_Rodada por referência e seis argumentos adicionais. A configuração ADO e a chamada Command.Execute foram resolvidas: CommandText=sp_SORTEIO, CommandType=adCmdStoredProc (4), Execute em VA `0x004A08EB`. Outros alvos Unknown_VTable_Call ainda exigem classificação, mas não impedem a identificação desta execução. O corpo T-SQL de sp_SORTEIO não foi recuperado. Consulte [P0-BALL-CONSUMER-AND-SP-SORTEIO.md](P0-BALL-CONSUMER-AND-SP-SORTEIO.md).

O executável contém as referências binárias `sp_BolaSorteada` (UTF-16LE offset 121.188) e `rsqryVerBolaSorteada` (ASCII offset 101.328). Elas não aparecem como referências literais no BAS analisado e não expõem assinatura, parâmetros, corpo SQL ou call site. `rsAcompanhaRodada` (offset 121.624) e seu `SELECT TOP 1` em `BolasRodada` são um caminho de leitura separado; não comprovam persistência.

A import table estática do executável contém apenas o descritor `MSVBVM60.DLL` (237 entradas). Isso não exclui ADO/COM carregados dinamicamente. Consulte [P0-DATAENVIRONMENT.md](P0-DATAENVIRONMENT.md) para o rastreamento completo e as limitações.

## Controles próprios

### ctrlCartela15.ocx

- 77.824 bytes; PE32 x86.
- Importa MSVBVM60.DLL.
- Exporta DllCanUnloadNow, DllGetClassObject, DllRegisterServer e DllUnregisterServer.
- Strings e propriedades observadas: TrocaCores, NumerosCartela, Sorteado, CorTitulo, CorTitulo_Fundo, CorPadrao_Numero, CorPadrao_Fundo, CorSorteado_Numero, CorSorteado_Fundo, CorArmado_Numero e CorArmado_Fundo.
- O executável contém a referência Cartela15.ctrlCartela15.
- CLSID e interface binária completa ainda não foram extraídos.

### ctrlPainel.ocx

- 61.440 bytes; PE32 x86.
- Importa MSVBVM60.DLL.
- Exporta DllCanUnloadNow, DllGetClassObject, DllRegisterServer e DllUnregisterServer.
- ctrlPainel.txt documenta:
  - Property Let CorSorteada(pCor)
  - Property Let CorUltimaSorteada(pCor)
  - Property Let CorNaoSorteada(pCor, p_NumBola)
  - Sub Bola(p_NumBola, p_Fl_Sorteada)
  - Sub ZeraPainel()
- Há eventos privados do UserControl no inventário, mas os nomes originais não foram recuperados.

## OCX de terceiros

| Arquivo | Tamanho | Identificação estática |
|---|---:|---|
| SSLstBar.ocx | 258.840 | Sheridan ActiveListBar Control; ProgID Sheridan.ActiveListBar.ActiveX |
| ssa3d30.ocx | 345.544 | Sheridan ActiveThreedPlus 3.0; strings de SSCommand, SSRibbon, SSCheck, SSOption, SSPanel e SSFrame |
| ssdw3bo.ocx | 898.096 | SSDataWidgets OLE DB; strings de SSOleDBComboCtrl, SSOleDBDropDownCtrl e SSOleDBGridCtrl |
| gtdate32.ocx | 183.264 | GreenTree DataMask ActiveX / Date Control; contém mensagens de trial e PRODUCT NOT LICENSED |
| tidate6.ocx | 274.064 | Família DataInput 6; referências a stdole2.tlb e objetos de entrada |
| tinumb6.ocx | 245.904 | Família DataInput 6; referências a objetos numéricos |
| titime6.ocx | 244.880 | Família DataInput 6; referências a objetos de hora |
| todg6.ocx | 861.128 | APEX True DBGrid Pro 6.0 (OLEDB); interfaces de grid, colunas, seleção, impressão e eventos |

As mensagens de trial/licenciamento são strings estáticas. Não provam que o componente esteja bloqueado na instalação histórica nem que uma licença válida exista.

## DLLs de terceiros e auxiliares

| Arquivo | Tamanho | Evidência / função identificada |
|---|---:|---|
| SASMTP.dll | 188.416 | SoftArtisans SA-SMTPMail 1.0; COM SMTPMail, Recipient, Attachment, Headers e coleções |
| SSPng2.dll | 66.480 | Sheridan PNG support; export SSPng01; strings libpng/zlib |
| ssmedt32.dll | 61.440 | DLL COM/ActiveX com clipboard; produto e interfaces ainda não resolvidos |
| ssprn32.dll | 72.192 | Suporte de impressão Sheridan; imports WINSPOOL e comdlg32 |
| ssr2c.dll | 98.304 | Adaptador COM/rowset; export VDGetICursorFromIRowset |
| tdbgpp.dll | 316.344 | Componentes de impressão True DBGrid; funções C++ para printer, pages e preview |
| tibase6.dll | 527.024 | Bunka Orient Corporation; strings CalendarEdit, NumLiteEdit, NumEdit, MaskEdit, TimeEdit, DateEdit e TextEdit |
| tishare6.dll | 133.296 | APEX True DBInput 6.0 Shared Objects; ProgIDs Apex.Caption6.6, Apex.Spin6.6, Apex.DropDown6.6 e Apex.Key6.6 |
| todgub6.dll | 242.640 | APEX OLE DB Data Source for Unbound Mode; strings de rowset, SQL Support, Multi-Table Update e Data Source |

## DLLs de runtime e plataforma

| Arquivo | Tamanho | Identificação estática |
|---|---:|---|
| ASYCFILT.DLL | 147.728 | OLE Automation filtering; export FilterCreateInstance; strings de JPEG/GIF |
| COMCAT.DLL | 22.288 | Component Categories Manager |
| MSDERUN.DLL | 136.192 | Microsoft Data Environment Runtime 1.0 SP4; interfaces DataEnvironment, DEConnection e Recordset |
| MSSTDFMT.DLL | 119.808 | Microsoft Data Formatting Object Library 6.0 SP6 |
| MSVBVM60.DLL | 1.386.496 | Runtime Visual Basic 6; 200 exports observados |
| MSVCRT.DLL | 278.581 | Microsoft Visual C++ Runtime |
| OLEAUT32.DLL | 598.288 | OLE Automation, IDispatch, TypeLib e SafeArray |
| OLEPRO32.DLL | 164.112 | Standard OLE Types e helpers de propriedades |
| VB6STKIT.DLL | 101.888 | Visual Basic 6 Setup Toolkit; exports RegisterTLB, GetClsidFromActXFile e funções de setup |
| mfc42.dll | 995.383 | Microsoft Foundation Classes runtime |
| scrrun.dll | 147.512 | Microsoft Scripting Runtime; Scripting.Dictionary e TextStream |

O pacote MDAC_TYP.EXE de 7.856.352 bytes também está no repositório. Ele não foi executado nem instalado nesta auditoria.

## Type Library

STDOLE2.TLB:
- 17.920 bytes.
- Arquivo PE32 x86 com assinatura de Type Library MSFT encontrada na área de recursos.
- Identificado como biblioteca padrão OLE/Automation referenciada por controles.
- Não é, por si só, a especificação de interfaces de negócio do sistema SORTEIO.

## Execução ADO de sp_SORTEIO — confirmada estaticamente

O binder Proc_11_0_49EF10 configura e executa o ADO Command:
- VA 0x0049F050 / vtable +0x28: put_ActiveConnection;
- VA 0x0049F0A0 / vtable +0x50: put_CommandType=4 (adCmdStoredProc);
- VA 0x0049F0F0 / vtable +0x30: put_CommandText=sp_SORTEIO;
- VA 0x0049F160 / vtable +0x4C: get_Parameters;
- VAs 0x0049F207–0x0049FB21 / vtable +0x48: sete chamadas CreateParameter;
- VA 0x0049FC0B / vtable +0x40: put_Prepared=True;
- VAs 0x0049FC95 e 0x004A08EB / vtable +0x44: Command.Execute.

As direções ADO reconstruídas são três adParamInput(1) e quatro adParamOutput(2). Os quatro Outputs são lidos depois de Execute. O binder usa Options=-1 e deixa RecordsAffected e Parameters opcionais como VT_ERROR/DISP_E_PARAMNOTFOUND.

A ordem da vtable foi confrontada com Wine msado15 IDL e MinGW adoint.h; tipos e direções com DataTypeEnum, ParameterDirectionEnum e CreateParameter na documentação Microsoft Learn.

A execução ADO por bola está confirmada estaticamente. O corpo T-SQL, o DML em BolasRodada, a geração de Chave/BolaNum e o copyback final para as referências do chamador continuam pendentes.

## Dependências COM e riscos

1. O sistema depende de componentes in-process de 32 bits, runtime VB6, OLE Automation, OLE DB e controles ActiveX de vários fornecedores.
2. A instalação exige compatibilidade de arquitetura e registro COM correto; isso não foi testado.
3. Componentes de terceiros incluem controles antigos de grid, entrada, calendário, impressão, barra de navegação e PNG.
4. Strings de trial/licenciamento exigem validação da origem e do estado de licença.
5. SASMTP indica dependência de envio SMTP; não prova configuração ativa nem entrega de mensagens.
6. A tabela de imports do executável principal não mostra necessariamente dependências COM carregadas por ProgID/CLSID em runtime.
7. Os CLSIDs, TypeLibs e interfaces completos dos controles próprios ainda precisam de extração e correlação com o executável.

## Próximas evidências COM

- Extrair GUID, CLSID, ProgID, TypeLib ID, versão e interfaces dos dois controles próprios.
- Relacionar propriedades e eventos de ctrlCartela15 e ctrlPainel aos pontos de chamada em Sorteio.bas.
- Extrair interfaces dos controles Sheridan, APEX e GreenTree e distinguir dependências realmente instanciadas das que apenas acompanham o instalador.
- Correlacionar os objetos ADO rsqry/rssp com o provider e os componentes OLE DB.
- Não instalar nem registrar os controles no ambiente de produção.
