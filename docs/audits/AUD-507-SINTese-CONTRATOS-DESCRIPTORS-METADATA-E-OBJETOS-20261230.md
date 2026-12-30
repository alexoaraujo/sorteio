# AUD-507 — SINTESE DOS CONTRATOS: DESCRIPTORS, METADATA E CRIACAO DE OBJETOS

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: fa430183885298c9505f0f511412c6a5227d0b80

## 1. Objetivo

Consolidar as evidencias AUD-496 a AUD-506 e estabelecer limites explicitos entre tres estruturas que apareceram na investigacao:

1. registros de modulo e seu campo +0x20;
2. descriptors passados como segundo argumento a `MSVBVM60.DLL!__vbaNew2`;
3. regioes globais usadas como primeiro argumento de `__vbaNew2`.

A finalidade e impedir que enderecos proximos ou nomes encontrados em metadata sejam indevidamente tratados como uma unica tabela de eventos ou como contrato de criacao de instancia.

## 2. Fontes e metodo

Foram relidos os relatorios AUD-496 a AUD-506 no branch de trabalho. A presente sintese nao reinterpreta bytes binarios novos; organiza fatos ja documentados e distingue observacao direta de interpretacao sustentada.

Binario de referencia: `Sorteio/Sorteio.exe`, 909.312 bytes, Git blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`, SHA-256 `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`.

OCX de referencia: `Sorteio/ssdw3bo.ocx`, 898.096 bytes, Git blob `bd35688410c699c0b4c45def08c893efc27fcb65`.

## 3. Matriz das estruturas — nao confundir

| Estrutura | Enderecos/campos | Evidencia | Estado semantico |
|---|---|---|---|
| Registro de modulo | exemplos `00417DEC`, `00417E34`, `00417F54` | Campos +0x20 e nomes de modulo catalogados em AUD-496/499 | Layout parcial; campo +0x20 opaco |
| Alvo de metadata +0x20 | `0041891C`, `004188C0`, `004181xx` | Referencias literais e conteudo apontado em AUD-496..500 | Compartilhado, estruturado ou zerado; consumidor nao identificado |
| Descriptor de criacao | `0040D350`, `0040CF40`, `0040D5F0`, `00411288` | PUSH immediate em 14 callsites AUD-501/502 | Passado a `__vbaNew2`; campos internos parcialmente opacos |
| Sub-bloco comum do descriptor | `00417D20` | Campo +0x04 comum nos quatro descriptors, AUD-505 | Metadata compartilhada opaca |
| Bloco apontado pelo sub-bloco | `00479ED8` | Estrutura com back-pointer a `00417D20`, AUD-505 | Estrutura circular; papel desconhecido |
| Regiao global do descriptor | exemplos `004DC108`, `004DC164`, `004DC194`, `004DC1A8` | Campo +0x1C dos descriptors, AUD-504 | Regiao associada ao modulo; primeiro argumento do helper e +8 |
| Slot passado ao helper | `004DC110`, `004DC16C`, `004DC19C`, `004DC1B0` | Callsite + correlacao numerica AUD-502/504 | Endereco passado como primeiro argumento de `__vbaNew2`; bytes em disco zerados |

A igualdade entre enderecos em uma cadeia de ponteiros nao autoriza transferir semantica de um campo para outro. Em particular, o campo +0x20 do registro de modulo nao e o campo +0x1C do descriptor de criacao.

## 4. Conclusoes sobre campo +0x20 dos registros de modulo

### 4.1 Variacao observada

AUD-496 e AUD-499 documentam campos +0x20 literalmente nulos, ponteiros para regioes zeradas e ponteiros para metadata estruturada. O campo nao pode ser modelado como ponteiro obrigatorio para uma tabela privada de eventos por formulario.

### 4.2 Compartilhamento de 0041891C

AUD-497 identificou que `0041891C = 004188C0 + 0x5C`: o endereco e interior ao fluxo maior iniciado em `004188C0`. AUD-498 encontrou referencias absolutas literais a `0041891C` nos registros associados a `frmConfigGeralRodada`, `qryBINGO` e `basSORTEIO`. AUD-499 consolidou a contagem.

O compartilhamento fisico do endereco e fato estatico. Nao prova que os tres modulos interpretem o subregistro da mesma maneira nem que ele seja uma tabela de dispatch.

### 4.3 Busca de consumidores

AUD-500 nao encontrou DWORDs absolutos adicionais dos alvos +0x20 na secao `.text`. Isso nao prova ausencia de leitores: o acesso pode ser indireto, relativo, indexado ou realizado por rotina do runtime. Os CSVs Ghidra documentados nao incluem data xrefs e o ambiente de auditoria nao tinha Ghidra headless operacional. Nao ha leitor de codigo identificado.

## 5. Conclusoes sobre descriptors e __vbaNew2

AUD-501/502 identificaram 14 callsites em quatro descriptors. A chamada indireta em `0040129C` foi resolvida pela tabela de imports PE como `MSVBVM60.DLL!__vbaNew2` (AUD-503).

A sequencia observada verifica um global, faz PUSH do endereco global, PUSH do descriptor e chama o helper. O padrao e consistente com inicializacao/criacao de objeto VB6. Assim, esses callsites nao devem ser rotulados como registradores diretos de eventos.

AUD-504 demonstrou em quatro exemplos que o primeiro argumento passado ao helper e exatamente o ponteiro armazenado no descriptor +0x1C acrescido de oito bytes. Os DWORDs nos enderecos examinados estao zerados na imagem em disco.

AUD-505 demonstrou que o campo +0x04 dos quatro descriptors aponta para o sub-bloco comum `00417D20`. AUD-506 comparou o GUID desse sub-bloco com a LIBID, dois IIDs e CLSID conhecidos da TypeLib SSDW3BO; nao houve coincidencia. O GUID permanece sem classificacao.

## 6. TypeLib SSDW3BO e limites da correlacao

AUD-480/481 identificaram TypeLib `SSDataWidgets_B_OLEDB`, LIBID `4A4AA691-3E6F-11D2-822F-00104B9E07A1`, interfaces `_DSSDBCombo` e `_DSSDBComboEvents`, e coclass `SSOleDBCombo`. O membro `Value` tem MEMBERID 46 (0x2E).

A coincidencia numerica entre 0x2E observado em um argumento de chamada e MEMBERID de `Value` nao prova que a chamada seja invocacao de Value. O argumento e passado primeiro por slot indireto +0x37C, cujo contrato permanece desconhecido. Essa trilha nao deve ser misturada com os descriptors `__vbaNew2`.

## 7. Modelo de evidencia permitido

A reconstrucao pode registrar, sem extrapolacao:

- existencia de registros de modulo com campo +0x20 de estado variavel;
- referencias compartilhadas a metadata, incluindo o subregistro `0041891C`;
- existencia de descriptors especificos passados a `__vbaNew2`;
- padrao de chamada de criacao/inicializacao de objeto nos 14 callsites;
- relacao aritmetica +8 entre campo +0x1C do descriptor e primeiro argumento do helper;
- sub-bloco compartilhado `00417D20` com GUID candidato nao correlacionado a identidades conhecidas da TypeLib SSDW3BO.

Nao e permitido concluir, com a evidencia atual:

- que +0x20 seja tabela de eventos, callback map ou handler map;
- que `0041891C` seja registro de evento `Fl_Cancelar` para todos os modulos que o referenciam;
- que o GUID em `00417D38` seja CLSID ou IID;
- que `__vbaNew2` percorra o campo +0x20;
- que os global slots sejam variaveis de formulario com tipo/ownership ja conhecidos;
- que qualquer nome nominal de metadata corresponda a um VA de handler.

## 8. Impacto nos projetos VB6, C# e Python

Nenhuma alteracao funcional nesta etapa. Nao se deve adicionar construtores COM, wiring de eventos, callbacks, mapeamento de ordinais ou interpretacao do campo +0x20. O inventario de objetos deve manter os campos sem contrato como opacos e documentar os enderecos e evidencias separadamente.

A ausencia de implementacao nova e deliberada: ainda nao existe prova de consumidor para a metadata +0x20 nem contrato completo dos campos do descriptor.

## 9. Proxima etapa tecnica

A proxima etapa com maior valor probatorio e obter uma disassemblagem estaticamente reproduzivel do destino de `__vbaNew2` ou um export de referencias de dados que identifique leitores dos registros/metadata. Antes disso, qualquer tentativa de mapear nomes a handlers seria especulativa.

Ordem sugerida:
1. identificar e validar os artefatos binarios locais e a disponibilidade de ferramenta de disassembly sem iniciar o executavel;
2. se houver projeto Ghidra existente, exportar referencias de dados e instrucoes de leitura para os enderecos de metadata;
3. se a ferramenta nao estiver disponivel, registrar o bloqueio e manter o contrato opaco;
4. investigar `OptionalObjectInfo`, `aMethodLinkTable` e thunks de eventos em trilha separada da criacao de objetos;
5. somente depois atualizar o inventario VB6/C#/Python com campos ou eventos semanticamente comprovados.

## 10. Integridade e seguranca

- Somente leitura de relatorios e evidencias estaticas ja versionadas nesta etapa.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso ao banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- Nenhuma alteracao funcional nos projetos VB6, C# ou Python.
- Nenhuma modificacao do binario.
- `main` intocada; sem merge, promocao, reset ou force-push.
