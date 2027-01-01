# AUD-953 — Prova raw do fluxo em duas etapas do selector 0x8001000D

Data: 2027-01-01
Branch: reconstruction/vb6-source-parser-20261230

## 1. Conclusão

A listagem raw confirma que 0x8001000D é consumido por uma chamada de accessor do formulário. O objeto retornado é armazenado por __vbaObjSet e só então passado a __vbaLateIdSt. Portanto, o imediato não é empurrado diretamente como DISPID para __vbaLateIdSt.

O mesmo padrão foi verificado em duas famílias de controle:

- frmProgramacao.txtDataInicio (ITDBDate), accessor slot +0x34C.
- frmSorteioRandomico.cboProgramacao (_DSSDBCombo), accessor slot +0x3A0.

Em ambos, a Variant preparada para o setter é VT_BOOL (0x000B). Isso reforça a hipótese Enabled de AUD-940, mas não demonstra a tradução interna do selector para o membro Enabled/DISPID -514. O status correto continua ENABLED_STRONG_CANDIDATE_NOT_CONFIRMED.

## 2. Sequência raw A — txtDataInicio

Fonte: frmProgramacao.frm, Proc_10_17_49E0A0.

    0049E132  push 8001000Dh
    0049E140  call [eax+0000034Ch]
    0049E14B  call [004010FCh] ; __vbaObjSet
    0049E152  call [0040137Ch] ; __vbaLateIdSt

A chamada de accessor recebe o selector e o receiver do formulário. O retorno em EAX é guardado em var_2C por __vbaObjSet. __vbaLateIdSt recebe então a referência guardada. A linha de preparação da Variant identifica VT_BOOL (0x000B), origem NOT arg_C.

## 3. Sequência raw B — cboProgramacao

Fonte: frmSorteioRandomico.frm, Proc_15_19_4BA3C0.

    004BBFA0  push 8001000Dh
    004BBFAE  call [ecx+000003A0h]
    004BBFB9  call [004010FCh] ; __vbaObjSet
    004BBFC0  call [0040137Ch] ; __vbaLateIdSt

O retorno do accessor é guardado em var_54 e passado ao mesmo helper late-bound. A Variant é VT_BOOL (0x000B), Boolean by value.

## 4. O que fica demonstrado

1. 0x8001000D é argumento do accessor do formulário, não um DISPID TypeLib diretamente entregue ao helper late-bound.
2. O accessor retorna um objeto que é armazenado por __vbaObjSet.
3. __vbaLateIdSt opera sobre esse objeto retornado; entre o accessor e o helper não aparece outro push explícito de 0x8001000D.
4. A sequência ocorre em controles de famílias distintas, consistente com um wrapper/accessor comum.
5. Os dois exemplos são subconjunto do census de 54 ocorrências AUD-912/AUD-940.

## 5. O que não fica demonstrado

- A implementação do accessor nos slots +0x34C e +0x3A0.
- O tipo concreto do wrapper retornado e seu contrato IDispatch.
- A tradução do selector 0x8001000D para um DISPID específico.
- Que o membro final seja necessariamente Enabled/DISPID 0xFFFFFDFE (-514).

O candidato Enabled permanece forte porque os 54 callsites terminam em setter, usam VT_BOOL/VT_BYREF|VT_BOOL, e as seis famílias de controles expõem Enabled. Porém a correlação semântica não substitui a implementação ausente do accessor.

## 6. Relação com audits anteriores

- AUD-912: census de 54 ocorrências e classificação do imediato como argumento do form accessor.
- AUD-940: candidato semântico Enabled, ainda não confirmado.
- AUD-953: confirmação raw da separação accessor -> __vbaObjSet -> __vbaLateIdSt em dois callsites representativos.
- AUD-907/AUD-935: cinco getters Text de cboProgramacao são DISPID -517; a antiga leitura -5 foi erro de transcrição, sem relação com este selector.

Nenhum binário, TypeLib, formulário, FRX, DSR ou DSX foi alterado. Nenhuma aplicação foi executada.
