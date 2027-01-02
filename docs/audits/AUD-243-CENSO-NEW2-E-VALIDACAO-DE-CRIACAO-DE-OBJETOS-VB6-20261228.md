# AUD-243 — Censo de __vbaNew2 e validação de criação de objetos VB6

Data: 2026-12-28

## Integridade

- Binário: `Sorteio.exe`
- Tamanho: 909.312 bytes
- SHA-256: `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`
- PE32 x86; ImageBase `0x00400000`.

## Método

- Resolvida a IAT `MSVBVM60.DLL!__vbaNew2` em VA `0x0040129C`.
- Percorrida a seção `.text` procurando instruções x86 `FF 15 <IAT>` que chamam exatamente esse import.
- Encontradas 124 ocorrências sintáticas candidatas a chamadas diretas para `__vbaNew2`.
- Para os casos abaixo, inspecionados os argumentos imediatamente anteriores à chamada (endereço global de destino e descriptor).
- A análise é estática; não houve execução do binário.

## Chamadas positivas de controle

| Call VA | Global de destino | Descriptor | Identidade/observação |
|---|---:|---:|---|
| 0x0047CBA7 | 0x004DC0A8 | 0x00419654 | Objeto de conexão ADO global; corroborado pelo fluxo de qryBINGO.bas. |
| 0x0047CD2B | 0x004DC0FC | 0x004151B0 | Cartela15.ctrlCartela15. |
| 0x0047CDC5 | 0x004DC0FC | 0x004151B0 | Mesmo objeto/descriptor em outro callsite. |
| 0x0047CF48 | 0x004DC0FC | 0x004151B0 | Mesmo objeto/descriptor em outro callsite. |
| 0x0047D465 | 0x004DCB20 | 0x00419C8C | frmConfigGeralRodada. |
| 0x00482251 | 0x004DC110 | 0x0040D350 | frmFundo. |
| 0x0048D807 | 0x004DC19C | 0x0040D5F0 | frmSenhaMes. |
| 0x004AD8E3 | 0x004DC16C | 0x0040CF40 | frmImgBola. |
| 0x004D906F | 0x004DC298 | 0x0040E73C | modVBGuard, lazy creation já corroborada em AUD-240. |

Os casos positivos demonstram a forma usada pelo binário: `push <global destino>`, `push <descriptor>`, `call [0x0040129C]`.

## Resultado para frmSorteioRandomico

- Descriptor: `0x0040CDF0`.
- Registro de módulo: `0x0041805C` / região associada `0x00418074`.
- Bloco global associado: `0x004DC01C`.
- Campo +0x28 do registro: `0x004DC024` (escalar, conforme AUD-234/235).
- Não foi encontrada entre as 124 chamadas diretas a `__vbaNew2` uma sequência de argumentos com descriptor `0x0040CDF0`.
- Não há, portanto, evidência de instanciação de `frmSorteioRandomico` por `__vbaNew2` nesse corpus.

## Interpretação limitada

O padrão positivo de outros módulos ajuda a validar que a busca por `FF 15 [0x0040129C]` encontra usos reais de `__vbaNew2`. A ausência do descriptor `0x0040CDF0` nesse padrão reforça a conclusão de AUD-235/242: não se deve inferir que o formulário seja instanciado por esse mesmo caminho lazy de classe.

Isso não prova que o formulário não seja criado. Permanecem possíveis mecanismos genéricos de carregamento de forms do VB6, tabelas de metadata, inicialização pelo runtime, criação indireta ou referências não absolutas. O resultado também não resolve qual objeto de runtime é passado ao handler de timer.

## Próxima etapa

Investigar os metadados/tabelas genéricas de forms e eventos e comparar a estrutura do registro `0x00418074` com registros de módulos cuja carga é conhecida. Priorizar identificação do vínculo entre o descriptor, a tabela de eventos e o procedimento `Form_Load` em `0x004B6CC4`. Só após recuperar o objeto receptor, resolver a vtable e o slot `+0x7A8`. Não executar Sorteio.exe com banco conectado.

## Segurança

Somente leitura e análise estática. Nenhuma execução do aplicativo, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção de candidata.

## Errata de identidade do global 004DC0FC (AUD-999, 2027-01-02)

A atribuicao da linha `0047CD2B` / `0047CDC5` / `0047CF48` ao controle `Cartela15.ctrlCartela15` foi corrigida. O cruzamento dos usos do mesmo global mostra chamada `Show` no slot `+0x2B0` (004ADA39) e `AtuInfoRodada` no slot `+0x714` (0047CF81; alvo de formulario 004D4E40, corroborado em 004B9212/AUD-921/AUD-922). A classificacao funcional de `004DC0FC` e a instancia global de `frmSorteioRandomico`, com alta confianca. A associacao nominal exclusiva do descriptor 004151B0 permanece sujeita as ressalvas de pool/metadata de AUD-258/AUD-259. Ver AUD-999 para a cadeia de evidencia e limites.
