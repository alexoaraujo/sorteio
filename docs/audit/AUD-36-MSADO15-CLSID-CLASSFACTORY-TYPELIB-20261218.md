# AUD-36 — MSADO15.DLL: mapa estático de coclasses, class factory e typelib ADO 2.5

**Data:** 2026-12-18  
**Escopo:** engenharia reversa estática do componente legado ADO; registro COM, tabela de class factory e superfície exportada.  
**Artefato:** MSADO15.DLL, PE32/x86, 487.696 bytes.  
**SHA-256:** `754d488ff976343d4dd102b785a4274666c58c837e0bec84ca8f507d47527726`.  
**Ferramentas:** REA 7.1.0 e Ghidra 12.2; pseudocódigo exportado no artefato `rea-msado15-rev32-br-50333963067-1`.  
**Limite de execução:** análise offline. DLL não carregada; COM não ativado; Registro não alterado; nenhuma conexão ou consulta SQL.

## 1. Cobertura da decompilação

O manifesto do artefato registra:
- 1.568 funções selecionadas;
- 1.417 pseudocódigos gravados;
- 151 funções externas;
- zero falhas e zero funções restantes;
- SHA-256 do alvo igual ao hash acima.

Pseudocódigo é saída reconstruída do Ghidra, não fonte original. A imagem original permaneceu imutável.

## 2. Superfície exportada

A tabela PE exporta 18 símbolos:
- `DllGetClassObject`;
- `DllCanUnloadNow`;
- `DllRegisterServer`;
- `DllUnregisterServer`;
- `RNIGetCompatibleVersion`;
- 13 exports `com_ms_wfc_data_Field_*` associados à ponte Java/WFC (getBoolean, getByte, getBytes, getDataTimestamp, getDouble, getFloat, getInt, getLong, getShort, getString, isNull, loadMsjava e setDataDate).

O conjunto confirma que MSADO15.DLL reúne o servidor COM ADO e uma superfície adicional de interoperabilidade com Microsoft Java/WFC. Não tratar os exports Java como coclasses ADO.

## 3. LIBID da biblioteca de tipos

Os bytes em `DAT_1f44d360` formam:

`00000205-0000-0010-8000-00AA006D2EA4`.

`DllUnregisterServer` chama dinamicamente `UnRegisterTypeLib` com esse GUID e a versão 2.5, LCID 0 e plataforma 1. Isso confirma a identidade da typelib ADO 2.5 usada pelo binário.

## 4. Oito CLSIDs da tabela de class factory

A rotina exportada `DllGetClassObject` delega a `FUN_1f441727`. A função percorre uma tabela de oito entradas contíguas em `DAT_1f49d230`, stride 0x1C, compara o CLSID de entrada com o GUID de cada registro e inicializa sob seção crítica a fábrica de classe ainda não criada.

O cruzamento da tabela de CLSIDs com a tabela de ProgIDs usada por `DllRegisterServer` resulta em:

| CLSID | ProgID registrado |
|---|---|
| `00000535-0000-0010-8000-00AA006D2EA4` | `ADOR.Recordset` e `ADODB.Recordset` |
| `00000541-0000-0010-8000-00AA006D2EA4` | `ADODB.Error` |
| `00000514-0000-0010-8000-00AA006D2EA4` | `ADODB.Connection` |
| `0000050B-0000-0010-8000-00AA006D2EA4` | `ADODB.Parameter` |
| `00000507-0000-0010-8000-00AA006D2EA4` | `ADODB.Command` |
| `00000542-0000-0010-8000-00AA006D2EA4` | `ADODB.ErrorLookup` |
| `00000560-0000-0010-8000-00AA006D2EA4` | `ADODB.Stream` |
| `00000566-0000-0010-8000-00AA006D2EA4` | `ADODB.Record` |

O CLSID do Recordset aparece em dois ProgIDs (ADO Recordset e ADOR Recordset), mas há oito CLSIDs distintos na tabela de class factory. Os endereços de construtores/funções por classe estão preservados na tabela estática e não foram renomeados sem validação de ABI.

## 5. Contrato de DllGetClassObject

`DllGetClassObject(rclsid, riid, ppv)` chama `FUN_1f441727(0x1f49d330, rclsid, riid, ppv)`.

A rotina:
1. percorre os registros de CLSID;
2. compara os 16 bytes do GUID;
3. se a fábrica ainda não existe, adquire a seção crítica do objeto global;
4. chama o inicializador específico da classe e armazena o objeto de fábrica;
5. libera a seção crítica;
6. encaminha a solicitação para a fábrica correspondente.

O comportamento de inicialização preguiçosa e sincronizada está demonstrado no pseudocódigo. Não se infere daí a implementação interna de cada interface COM nem a semântica de todos os slots da vtable.

## 6. Registro e serviços auxiliares

`DllRegisterServer` grava a versão textual `ADO 2.5`, prepara a subchave `ExtendedErrors`, registra ProgIDs versionados/não versionados e associa o caminho do módulo `msado15.dll`. O fluxo também menciona `msado20.tlb` e `msado21.tlb`.

A constante em `DAT_1f44dea8` é o GUID `0000051A-0000-0010-8000-00AA006D2EA4`; o papel exato dessa chave no subárvore de ExtendedErrors não foi nomeado neste relatório.

O binário importa de OLE32 funções de marshaling, incluindo `CoMarshalInterface`, `CoUnmarshalInterface`, `CoReleaseMarshalData`, `CreateStreamOnHGlobal` e `CoCreateFreeThreadedMarshaler`. Isso evidencia infraestrutura de marshaling, mas não basta para concluir o modelo de apartamento de cada coclass.

## 7. Subsistema de eventos assíncronos

As funções `FUN_1f469254` e `FUN_1f468fe9` registram a classe de janela `ADODB_AsyncEventMessenger` e criam uma janela oculta de dimensão 1×1. O estado guarda HWND e thread ID. `FUN_1f44c100` e `FUN_1f44c6b4` destroem a janela e removem a classe apenas quando executadas na thread proprietária.

A janela é um mecanismo de despacho de eventos assíncronos; não é um CLSID adicional na tabela de oito coclasses. O procedimento de janela `FUN_1f49b9ec` fica como próximo alvo para rastrear a entrega de notificações.

## 8. Pendências e limites

1. Decodificar o papel de `0000051A-0000-0010-8000-00AA006D2EA4` no registro de ExtendedErrors.
2. Resolver os slots e inicializadores específicos das oito fábricas sem atribuir nomes a partir de semelhança.
3. Rastrear `FUN_1f49b9ec` e a fila/mensageria assíncrona.
4. Correlacionar interfaces de construção ADO presentes na typelib (`ADOConnectionConstruction15`, `ADORecordConstruction`, `ADOStreamConstruction`, `ADOCommandConstruction`, `IADORecordsetConstruction`) com os métodos concretos.
5. Associar as importações OLEAUT32 por ordinal aos nomes exportados da versão-alvo; não presumir equivalências apenas pelo ordinal.

## 9. Reprodutibilidade

O relatório deriva do artefato Ghidra/REA acima e da leitura direta da imagem PE. O hash do binário e o manifesto de decompilação foram conferidos. Nenhuma operação de registro COM ou execução foi realizada.
