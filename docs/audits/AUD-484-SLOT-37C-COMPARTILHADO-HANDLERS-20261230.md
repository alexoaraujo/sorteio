# AUD-484 — SLOT 0x37C COMPARTILHADO ENTRE HANDLERS DO FORMULARIO

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 28d55c4c62e397047df550fd2423ff8f9fedda63

## 1. Objetivo

Comparar estaticamente os acessos indiretos a `[vtable + 0x37C]` no evento `cboTipoRodada` e no handler `cmdAtualizar` do formulario `frmConfigGeralRodada`, verificando se o deslocamento e exclusivo do fluxo que monta o SQL de `Fl_ValorPremioFixo`.

## 2. Fontes

- Executavel analisado: `C:\Loto\Sorteio.exe`.
- SHA-256 previamente confirmado em AUD-464: `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`.
- Desmontagem estatica com radare2 6.2.6.
- Inventarios locais: `CATALOGO_CONTROLES.csv`, `CATALOGO_EVENTOS.csv`, `CATALOGO_PROCEDIMENTOS.csv` e `ghidra_call_xrefs.csv`.

Nenhuma execucao do executavel ocorreu.

## 3. Controles declarados

O catalogo de controles identifica ambos os combos como `SSDataWidgets_B_OLEDB.SSOleDBCombo`:

| Controle | Offset do registro |
|---|---:|
| `cboTipoSerie` | `00027375` |
| `cboTipoRodada` | `00027B59` |

Esses valores sao offsets registrados no inventario do formulario, nao enderecos de objeto em execucao.

## 4. Chamada no evento cboTipoRodada

Procedimento: `cboTipoRodada_UnknownEvent_10`, endereco `0047B960`.

Sequencia nativa observada:

| Endereco | Instrucao | Observacao |
|---|---|---|
| `0047BA03` | `push 0x0F` | argumento imediato |
| `0047BA05` | `mov edx, [ebp+8]` | carrega referencia de argumento/receiver |
| `0047BA08` | `mov eax, [edx]` | le primeiro DWORD do objeto |
| `0047BA0D` | `push ecx` | passa referencia |
| `0047BA0E` | `call dword [eax+0x37C]` | chamada indireta |
| `0047BA14` | `push eax` | encaminha retorno |
| `0047BA19` | `__vbaObjSet` | atribui resultado a local objeto |
| `0047BA20` | `__vbaLateIdSt` | operacao late-bound de atribuicao |

## 5. Chamada no handler cmdAtualizar

Procedimento: `cmdAtualizar_UnknownEvent_9`, endereco `0047BCB0`.

A sequencia relacionada a `Fl_ValorPremioFixo` permanece:

| Endereco | Instrucao | Observacao |
|---|---|---|
| `0047C61A` | `push 0` | argumento imediato |
| `0047C61C` | `push 0x2E` | argumento imediato |
| `0047C61E` | `mov ecx, [ebp+8]` | carrega referencia |
| `0047C623` | `mov edx, [ecx]` | le primeiro DWORD do objeto |
| `0047C626` | `push eax` | passa referencia |
| `0047C627` | `call dword [edx+0x37C]` | mesma posicao indireta |
| `0047C632` | `__vbaObjSet` | recebe retorno em local objeto |
| `0047C63D` | `__vbaLateIdCallLd` | chamada late-bound que retorna VARIANT |

Outro bloco do mesmo handler repete o padrao em `0047C7BB`, tambem com argumento imediato `0x2E`, seguido por `__vbaObjSet` e `__vbaLateIdCallLd`.

## 6. Resultado comparativo

1. O deslocamento `+0x37C` aparece no handler do combo `cboTipoRodada` e no handler `cmdAtualizar` do mesmo formulario.
2. O argumento imediato anterior a chamada difere: `0x0F` no evento do combo e `0x2E` no bloco de `cmdAtualizar`.
3. A chamada do evento `cboTipoRodada` encaminha o retorno para `__vbaObjSet` e depois para `__vbaLateIdSt`.
4. A chamada em `cmdAtualizar` encaminha o retorno para `__vbaObjSet` e depois para `__vbaLateIdCallLd`.
5. Portanto, o slot nao e exclusivo do bloco que concatena o literal `Fl_ValorPremioFixo`.
6. O valor `0x2E` nao pode ser considerado identificador comprovado de propriedade `Value` apenas por coincidir numericamente com MEMBERID 46 na TypeLib AUD-481.
7. A presenca do mesmo slot em handlers distintos nao identifica por si so o tipo concreto do objeto, o nome do membro, o contrato binario, nem a semantica dos argumentos imediatos.

## 7. Limites e conclusao

A nova evidencia amplia a correlacao do slot, mas ainda nao revela o contrato do metodo indireto em `+0x37C`. O receiver carregado por `[ebp+8]` precisa ser rastreado ate sua origem nos descritores e no mecanismo de despacho de eventos VB6.

Nao se associa o slot a `_DSSDBCombo`, a `Value`, a `cboTipoSerie`, nem a `Fl_ValorPremioFixo`. Tambem nao se altera o codigo reconstruido com base nesta evidencia.

## 8. Proxima etapa

Rastrear a origem do objeto em `[ebp+8]` nos handlers `0047B960` e `0047BCB0`, incluindo os thunks de evento e os descritores de formulario. Comparar o padrao com outros eventos de controles da mesma classe, sem carregar OCX ou executar o programa.

## 9. Integridade e seguranca

- Analise estatica somente.
- Nenhum EXE iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso ao banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- Nenhuma alteracao funcional em VB6, C# ou Python.
- Branch exclusiva mantida; `main` intocada.
