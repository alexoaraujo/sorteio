# Apex / Infragistics — True DBInput e True OLE DBGrid

## True DBInput 6

TDBDate6, TDBNumber6 e TDBTime6 sao bibliotecas TypeLib distintas, versao
1.0, com ficheiros PE 6.0.1.1. Interfaces partilhadas incluem ITDBCaptionDisp,
ITDBSpin, ITDBDropDown, ITDBKey, IVBDataObject e IVBDataObjectFiles.

- TDBDate6 LIBID {A49CE0E0-C0F9-11D2-B0EA-00A024695830}; TDBDate CLSID
  {A49CE0E4-C0F9-11D2-B0EA-00A024695830}; ITDBDate IID
  {A49CE0E2-C0F9-11D2-B0EA-00A024695830}, 122 funcs.
- TDBNumber6 LIBID {49CBFCC0-1337-11D2-9BBF-00A024695830}; TDBNumber CLSID
  {49CBFCC2-1337-11D2-9BBF-00A024695830}; ITDBNumber IID
  {49CBFCC1-1337-11D2-9BBF-00A024695830}, 101 funcs.
- TDBTime6 LIBID {66A5AC41-25A9-11D2-9BBF-00A024695830}; TDBTime CLSID
  {66A5AC44-25A9-11D2-9BBF-00A024695830}; ITDBTime IID
  {66A5AC42-25A9-11D2-9BBF-00A024695830}, 108 funcs.

## TrueOleDBGrid60 6
- LIBID {0D6234D1-DBA2-11D1-B5DF-0060976089D0}, TypeLib 6.0.
- TDBGrid CLSID {0D6234D0-DBA2-11D1-B5DF-0060976089D0}.
- ITrueDBGridCtrl IID {0D6234D2-DBA2-11D1-B5DF-0060976089D0}, 55 funcs/128 vars.
- TrueDBGridEvents IID {0D6234D5-DBA2-11D1-B5DF-0060976089D0}, 70 funcs.
- TDBDropDown CLSID {0D6234E9-DBA2-11D1-B5DF-0060976089D0}.
- todg6.ocx file version 6.0.0253; todgub6.dll e o helper OLE DB unbound mode;
  tdbgpp.dll e o modulo de impressao.


## Revisão de strings — 2026-12-13

A inspeção dos binários confirma em todg6.ocx objetos Columns, Group Columns, SelRows, Layouts e RowBuffer; tdbgpp.dll contém strings de jobs de impressão e Apex Report File; todgub6.dll contém IRowsetUpdate, Updatability e Row Update Notification. Em True DBInput, os OCXs contêm strings DataBind/ValidateMode/TabAction e compartilham tibase6.dll/tishare6.dll. São recursos/capacidades; uso de cada caminho exige call site nas forms ou runtime. Ver o relatório ampliado de binários.