# Reconciliação de proveniência dos módulos VB6 — 2026-12-24

## Objetivo

Resolver a divergência de atribuição dos procedimentos recuperados por endereço virtual (VA), antes de preencher módulos vazios ou integrar adaptadores ao projeto de staging.

## Evidências observadas

1. O VBP de staging declara separadamente `qryBINGO.bas`, `basCONST.bas`, `basSORTEIO.bas` e `Rotinas.bas`.
2. No staging, `qryBINGO.bas` tem 74.118 bytes; `basCONST.bas`, `basSORTEIO.bas` e `Rotinas.bas` têm 0 bytes.
3. O inventário `15_SORTEIO_EXE/00_INVENTARIO/PROCEDIMENTOS_B.csv` atribui ao intervalo contínuo de `qryBINGO.bas`:
   - `0049EF10` até `004A11E0`;
   - `004A11E0` até `004A1DE0` (768 localizações);
   - `004A1DE0` até `004A25E0` (516 localizações, 777 localizações fora do intervalo segundo o próprio inventário);
   - `004A25E0` até `004A3230`.
4. Em contraste, `MAPA_VB_DECOMPILER_142.csv` classifica `004A11E0` como `basCONST`, `004A1DE0` como `basSORTEIO` e `004A25E0` como `Rotinas`.
5. Exports separados em `vb decompiler` apresentam procedimentos nomeados `Proc_12_0_4A11E0` e `Proc_13_0_4A1DE0`; o export `Rotinas.bas` começa em `004A25E0`. A presença desses nomes nos exports não prova que eram os módulos-fonte originais.
6. Referências cruzadas mostram chamadas para `004A11E0` e `004A1DE0` a partir de `frmSorteioRandomico` e de outros procedimentos. Isso confirma uso/callers, não a atribuição do módulo-fonte.
7. O VBP declara os quatro módulos independentemente. A evidência de VA não resolve, por si só, a associação entre módulo VB6 original e procedimento.

## Conclusão técnica

A atribuição de módulo para os procedimentos `004A11E0` e `004A1DE0` permanece **inconclusiva**. Há divergência entre o índice por endereço e o mapa derivado dos exports decompilados. Não renomear, mover ou copiar procedimentos para `basCONST.bas` ou `basSORTEIO.bas` com base apenas nesses índices.

O módulo `Rotinas.bas` também permanece vazio no staging; seu export decompilado de 3.512 linhas não é fonte VB6 compilável e não deve ser integrado automaticamente.

## Próxima investigação

1. Recuperar a tabela de módulos/procedimentos do executável e correlacionar nomes de módulos com descritores de procedimento e endereços.
2. Comparar os limites de cada procedimento com as seções e metadados do projeto compilado, não apenas com a segmentação dos exports.
3. Rastrear os callers em `frmSorteioRandomico` para estabelecer assinaturas, parâmetros e efeitos observáveis dos binders.
4. Manter os adaptadores ADO em harness/mock isolado até a atribuição de módulo, assinatura pública, inicialização de cache e contrato de erro serem demonstrados.
5. Não executar chamadas reais ao SQL Server nem alterar o banco original nesta etapa.

## Gates

- Proveniência dos módulos: **BLOCKED / inconclusiva**.
- Fontes VB6 originais de `basCONST`, `basSORTEIO` e `Rotinas`: **não recuperadas**.
- Integração de adaptadores: **não autorizada por evidência técnica insuficiente**.
- Build VB6: **BLOCKED** pela dependência Data Environment COM não registrada.
- Executável original e banco original: preservados.
