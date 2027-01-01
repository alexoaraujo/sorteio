# AUD-898 — correlacao entre ControlInfo e slots candidatos de getter

**Data:** 2027-01-01  
**Branch:** `reconstruction/vb6-source-parser-20261230`  
**Escopo:** testar se os slots usados por chamadas classificadas como `direct_me_control_shape` coincidem com os slots candidatos derivados dos registros ControlInfo dos formularios.

## Metodo e limite da coluna `getter_slot`

O gerador `44_P0_TLS_CALLERS/controls.py` reextrai os registros ControlInfo do PE original `Sorteio.exe` (hash de blob validado no proprio script), percorre a lista de 10 DWORDs por registro e recupera nome, tipo/ID e ponteiros. Para cada controle, calcula explicitamente `getter_slot_candidate = 0x2F8 + 4 * control_id`. Portanto, a coluna `getter_slot` do CSV `OBJECTINFO_CONTROLES_COMPLETO.csv` e um **slot candidato calculado**, nao um DWORD bruto do registro nem uma medicao independente da implementacao do getter. O proprio gerador declara `actual_getter_receiver_proven=False`. Essa distincao e mantida nesta auditoria.

## Correlacao empírica com chamadas nativas

Foi feito join entre `DE_LATE_CALL_FLOW_SHAPES.csv` (somente linhas `shape=direct_me_control_shape`) e `OBJECTINFO_CONTROLES_COMPLETO.csv`, por formulario e igualdade exata do slot candidato. Resultado:

- 85 chamadas `direct_me_control_shape` no inventario de flow shapes;
- 61 chamadas com correspondencia unica no inventario ControlInfo dos dois formularios cobertos (`frmProgramacao` e `frmSorteioRandomico`);
- 61/61 correspondencias unicas de slot;
- 24 chamadas sem correspondencia, todas em `frmConfigGeralRodada` e `frmSelecConfig`, formularios que nao estao incluidos no inventario ControlInfo usado neste join; nao sao divergencias de slot.
- Nas 61 linhas correspondentes, nome e tipo do controle sao recuperados do registro ControlInfo. A matriz completa esta no CSV companheiro.

O resultado e consistente com o modelo de que uma chamada no receiver `Me` usando o slot candidato seleciona o controle associado ao `control_id` do registro. Isso fornece uma verificacao cruzada independente do nome do controle contra o inventario de calls, mas nao demonstra por si so a implementacao da thunk/vtable nem o retorno em runtime.

## Caso Bilhete / `+0x39C`

O registro recuperado do PE para `frmSorteioRandomico` e:

| Campo | Valor |
|---|---|
| `objectinfo_va` | `004151B0` (associacao nominal ainda sujeita a AUD-258/AUD-259) |
| `controlinfo_va` | `004156E0` |
| `control_name` | `Bilhete` |
| `control_id` | `41` (`raw_0c=00030029`, low word `0x29`) |
| slot candidato | `0x2F8 + 4*41 = 0x39C` |
| `designer_type` | `Cartela15.ctrlCartela15` |

As duas chamadas `004BDD1D` e `004D3C87` usam `[receiver+0x39C]`; seus flow-shape entries (`004BDD2F` e `004D3C99`) estao entre as 61 correspondencias unicas para `Bilhete`. Em ambas, `arg_8` e o receiver direto do procedimento/formulario, enquanto o slot coincide com o getter candidato derivado do ControlInfo de `Bilhete`. A TypeLib/DISPID cross-check de AUD-896 e a correlacao V2 de AUD-897 sao evidencias adicionais convergentes.

**Conclusao graduada:** a identificacao do retorno como `Bilhete` passa de hipotese generica para **forte identificacao estrutural por indice de controle**, com corroboracao em duas chamadas nativas e no contrato Cartela15. Ainda nao se declara prova absoluta do ponteiro retornado: o campo de slot e calculado, e o produtor do inventario explicitamente nao afirma que o receiver real do getter foi provado. Para fechar a prova seria necessario localizar a implementacao da thunk/getter ou validar o retorno por fluxo de dados/contrato de runtime. Nao usar `0x39C` como offset de campo de instancia do designer nem como membro da TypeLib Cartela15.

## Efeito sobre AUD-892/AUD-897

- Os dois calls sao classificados como **indiretos via getter de controle Bilhete**, nao como accessors diretos do controle.
- Mantem-se AUD-892 inalterada: 17 controles / 79 calls diretos confirmados; Bilhete nao recebe incremento nessa contagem.
- AUD-897 e complementada por esta correlacao; sua ressalva de identidade do objeto retornado e refinada para forte identificacao estrutural, ainda sem prova dinamica/implementacao.
- Os nomes `Proc_15_*` e os aliases MethodLinks continuam sujeitos as ressalvas anteriores.

## Integridade

Somente leitura estatico do PE e dos CSVs de inventario; nenhum OCX foi carregado, nenhum formulario/FRX foi alterado e nenhum arquivo nao rastreado foi adicionado ao Git. A matriz companheira preserva as 61 correspondencias unicas.

