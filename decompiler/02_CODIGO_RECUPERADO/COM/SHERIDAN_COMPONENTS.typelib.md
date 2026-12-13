# Sheridan / Infragistics — TypeLibs de controles visuais

## Threed 3.0 (ssa3d30.ocx)

LIBID {065E6FD1-1BF9-11D2-BAE8-00104B9E0792}; 58 TypeInfos.
- SSPanel CLSID {065E6FDC-1BF9-11D2-BAE8-00104B9E0792}
- SSCommand CLSID {065E6FE9-1BF9-11D2-BAE8-00104B9E0792}
- SSCheck CLSID {065E6FE3-1BF9-11D2-BAE8-00104B9E0792}

## SSDataWidgets_B_OLEDB 3.0 (ssdw3bo.ocx)

LIBID {4A4AA691-3E6F-11D2-822F-00104B9E07A1}; 92 TypeInfos.
- SSOleDBGrid CLSID {4A4AA697-3E6F-11D2-822F-00104B9E07A1}
- SSOleDBCombo CLSID {4A4AA69A-3E6F-11D2-822F-00104B9E07A1}
- SSOleDBDropDown CLSID {4A4AA69D-3E6F-11D2-822F-00104B9E07A1}
O projeto usa SSOleDBCombo nas forms de programacao, configuracao e sorteio.

## Listbar 1.0 (SSLstBar.ocx)

LIBID {15138B51-7EB6-11D0-9BB7-0000C0F04C96}; 41 TypeInfos.
SSListBar CLSID {15138B54-7EB6-11D0-9BB7-0000C0F04C96}.
Nao consta nas referencias/forms do VBP. O OCX contem referencia textual a
SSPng2.dll e MFC42LOC.DLL; SSPng2 fornece suporte PNG.


## Revisão de strings — 2026-12-13

A inspeção confirma em ssa3d30.ocx SSPanel, SSCommand, SSCheck, SSOption, SSFrame e SSRibbon. Em ssdw3bo.ocx, strings confirmam SSOleDBGrid/Combo/DropDown e eventos Before/AfterUpdate, CancelUpdate, BatchUpdate e UpdateError. Em SSLstBar.ocx, SSListBar/SSListItem/SSListItems; referência a SSPng2.dll é textual e não prova import estático. Ver relatório ampliado de binários.