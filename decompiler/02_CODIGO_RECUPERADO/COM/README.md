# COM / ActiveX — artefatos recuperados

Analise estatica dos 31 arquivos *.ocx, *.dll e *.tlb em Sorteio/: 30 PE32
x86 e um Type Library standalone (STDOLE2.TLB). Foram lidos cabecalhos PE,
imports/exports, VERSIONINFO, strings COM e 14 bibliotecas MSFT TypeLib.

Arquivos:
- INVENTARIO_BINARIOS.csv: tamanho, versao, fabricante, TypeLib, uso e Git blob SHA.
- TYPELIBS.md: LIBIDs, versoes, TypeInfos e GUIDs de classes/interfaces.
- CONTROLES_E_USO.md: referencias do Project.vbp e declaracoes Begin nas forms.
- DEPENDENCIAS_E_LIMITES.md: imports/exports, suporte e limites da analise.
- ctrlPainel.typelib.md e ctrlCartela15.typelib.md: contratos dos OCXs Meta.
- SASMTP.typelib.md: interfaces da biblioteca SMTP.
- TRUE_DB_COMPONENTS.typelib.md e SHERIDAN_COMPONENTS.typelib.md: familias de terceiros.

Metodo: parsing estatico de cabecalhos PE, diretorios de recursos, tabelas de
imports/exports, VERSIONINFO, strings ANSI/UTF-16 e recursos MSFT TypeLib.
O uso dos controles foi cruzado com Project.vbp e as declaracoes Begin/Object
das forms.

Limites:
- Nenhum OCX/DLL foi executado ou registrado.
- Os binarios originais nao foram alterados.
- TypeLib recupera contratos COM, GUIDs e contagens de membros, nao corpos nativos.
- ctrlPainel.txt e o mapa VB Decompiler disponivel. O diretorio Sorteio/main
  nao contem dump textual ctrlCartela15.txt; o stub existente foi validado
  pelo contador de 20 funcoes no TypeLib.
- Para bibliotecas de terceiros, isto e um mapa de contratos e simbolos,
  nao uma reimplementacao dos corpos C/C++.
