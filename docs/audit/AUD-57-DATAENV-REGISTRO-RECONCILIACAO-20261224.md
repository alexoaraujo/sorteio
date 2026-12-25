# AUD-57 — Reconciliação do registro do Data Environment VB6
Data: 2026-12-24

## Escopo
Inspeção somente de leitura após execução aprovada da consulta ao Registro. Nenhuma DLL foi copiada/substituída; nenhuma chave foi criada; nenhum instalador foi executado. O executável legado e os bancos originais permanecem preservados.

## Resultado da consulta ao Registro
- HKCU\\Software\\Microsoft\\Visual Basic\\6.0\\Designers\\{C0E45035-5775-11D0-B388-00A0C9055D8E}: chave/valor ausente.
- HKCR\\CLSID\\{C0E45035-5775-11D0-B388-00A0C9055D8E}: classe ausente.
- HKCR\\TypeLib\\{3D5C6BF0-69A3-11D0-B393-00A0C9055D8E}\\1.0: registrada.

## Componentes instalados
Diretório observado: D:\\Program Files (x86)\\Common Files\\Designer.
- MSDE.DLL: 509.440 bytes.
- MSDERUN.DLL: 136.192 bytes.
- DEEXT.TLB: 32.824 bytes.
- resources\\1033\\MSDEUI.DLL: 90.112 bytes.

## Comparação com mídia original H:
A seção [dag Data Env] de H:\\Setup\\vb98pro.inf declara:
- deext.tlb: 32.824 bytes, 1998-06-09, flag OLDER.
- msde.dll: 509.440 bytes, versão 6.0.0.3005, flag OLDER.
- msderun.dll: 137.216 bytes, versão 6.0.0.3005, flag OLDER.
- msdeui.dll: 90.112 bytes, versão 6.0.0.3005, flag OLDER.

O diretório instalado contém os três tamanhos correspondentes de DEEXT.TLB, MSDE.DLL e MSDEUI.DLL. MSDERUN.DLL instalado tem tamanho diferente do pacote de mídia e, conforme inventário anterior, versão 6.00.8804; o pacote contém 6.00.3005. Não fazer downgrade.

## Sequência oficial documentada em vb98pro.stf
O grupo Data Environment Core instala em %CommonFiles%\\designer:
1. Instala DEEXT.TLB e registra a TypeLib.
2. Instala MSDE.DLL e executa SelfReg.
3. Adiciona a chave HKCU\\Software\\Microsoft\\Visual Basic\\6.0\\Designers\\{C0E45035-5775-11D0-B388-00A0C9055D8E}.
4. Instala MSDERUN.DLL e executa SelfReg.
5. Copia MSDERUN.DEP.
6. Instala MSDEUI.DLL em resources\\1033.

A etapa 3 corresponde exatamente à chave ausente na consulta aprovada.

## Diagnóstico
Evidência forte de registro parcial/incompleto do designer Data Environment. Os arquivos centrais já estão presentes e a TypeLib está registrada; faltam a entrada per-user do designer e a classe CLSID em HKCR. Não é seguro concluir que basta criar manualmente uma chave: a classe depende também do SelfReg/COM registration da instalação oficial e de dependências/arquitetura corretas.

## Próximas ações seguras
1. Validar o estado atual de registro COM e dependências em contexto x86, sem alterações.
2. Preparar VM/snapshot ou ambiente de teste isolado para executar o instalador oficial em modo manutenção/reparo.
3. Antes de qualquer reparo no host, garantir backup/restauração do estado do Registro e dos arquivos; exigir elevação legítima.
4. Confirmar que a lógica de atualização preserva MSDERUN.DLL 6.00.8804 e não o substitui pela 6.00.3005 da mídia.
5. Após reparo isolado, validar as duas chaves, abrir envJogoBingo.dsr e executar build staging e regressões.

## Estado
- Diagnóstico de ausência de registro: confirmado.
- Mídia e plano oficial de instalação: confirmados.
- Reparo no host: não executado.
- Build VB6: permanece bloqueado até registro legítimo do designer.
