# AUD-498 — REFERENCIAS COMPARTILHADAS AO SUBREGISTRO 0041891C

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: f4344568d6a84a60fd7cade54cf5af2d3955691d

## 1. Objetivo

Ampliar a busca de referencias absolutas ao endereco `0041891C`, identificado em AUD-497 como subregistro interior ao fluxo iniciado em `004188C0`. O objetivo e determinar quantos registros de modulo apontam diretamente para esse mesmo endereco e identificar seus nomes.

## 2. Fonte e metodo

Fonte: `Sorteio/Sorteio.exe`, 909.312 bytes, blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`, SHA-256 `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`. O arquivo foi recuperado em base64 e decodificado em memoria. Foi feita busca literal pelo DWORD little-endian `1C 89 41 00`, seguida de leitura dos registros nos enderecos encontrados e decodificacao ANSI dos ponteiros de nome.

A busca identifica somente referencias absolutas literais presentes nos bytes do arquivo. Nao detecta referencias relativas, codificadas, indiretas, relocadas ou construidas em runtime.

## 3. Referencias diretas encontradas

Foram encontradas tres ocorrencias do DWORD `0041891C` no binario:

| VA do campo | Inicio do registro | Nome ANSI apontado pelo +0 | Campo +0x20 |
|---|---|---|---|
| `00417E0C` | `00417DEC` | `frmConfigGeralRodada` | `0041891C` |
| `00417FBC` | `00417F9C` | `qryBINGO` | `0041891C` |
| `0041801C` | `00417FFC` | `basSORTEIO` | `0041891C` |

Em cada linha, o campo indicado esta no deslocamento +0x20 do registro cujo inicio e apresentado na coluna correspondente. Os nomes foram lidos dos ponteiros no campo +0 e confirmados como strings ANSI terminadas em NUL.

A busca tambem encontrou uma referencia literal a `004188C0` em `0041807C`, no sub-bloco associado ao descriptor de `frmSorteioRandomico`, consistente com AUD-247/AUD-249.

## 4. Interpretacao controlada

1. `0041891C` nao e apenas um subregistro compartilhado entre dois contextos: ha tres referencias absolutas literais em tres registros com nomes distintos.
2. Os tres registros apontam para o mesmo endereco fisico, nao para copias distintas do conteudo `Fl_Cancelar`.
3. Os nomes dos registros sao `frmConfigGeralRodada`, `qryBINGO` e `basSORTEIO`. A natureza funcional de cada modulo nao muda o fato observado de compartilhamento do endereco.
4. A evidencia e compativel com metadata compartilhada ou com um subregistro reutilizado por varios modulos. Nao prova que todos os tres consumidores interpretem o bloco da mesma forma.
5. O nome `Fl_Cancelar` nao deve ser automaticamente classificado como handler dos tres modulos; o bloco pode ser metadata compartilhada de runtime ou de outro contrato interno.

## 5. Correcao de escopo para AUD-496/497

AUD-496 registrou `0041891C` como alvo de `frmConfigGeralRodada`, mas a busca literal completa deste endereco revela outras duas referencias em `qryBINGO` e `basSORTEIO`. AUD-497 identificou corretamente que `0041891C` coincide com o subregistro localizado em `004188C0 + 0x5C`; esta auditoria acrescenta a multiplicidade de referencias ao mesmo subregistro.

Nao se altera o resultado de sobreposicao de AUD-497. Acrescenta-se que a reutilizacao do endereco e multi-registro.

## 6. Limites

- A contagem de tres e a contagem de ocorrencias absolutas literais no arquivo analisado, nao uma prova de que nao existam referencias indiretas adicionais.
- Nao foram identificadas instrucoes de codigo que leiam ou interpretem o bloco.
- Nao foi decodificado o significado dos campos binarios do subregistro.
- Nao foi estabelecida correspondencia entre `Fl_Cancelar` e VA de handler.
- Nao se conclui que `qryBINGO` ou `basSORTEIO` tenham handlers de formulario.
- Nenhuma inferencia e feita sobre dispatch VB6 ou instancias runtime.

## 7. Impacto na reconstrucao

Nenhuma alteracao funcional nos projetos VB6, C# ou Python. A representacao deve registrar `0041891C` como endereco de subregistro compartilhado por pelo menos tres registros identificados, mantendo sua semantica opaca. Nao gerar eventos, callbacks ou handlers com base apenas nos nomes.

## 8. Proxima etapa

1. Fazer inventario equivalente de referencias literais aos outros alvos nao nulos do campo +0x20.
2. Agrupar por endereco apontado e por nome de modulo, distinguindo alvos compartilhados de alvos exclusivos.
3. Verificar se os alvos apontam para inicios de estruturas ou para offsets interiores, como ocorreu com `0041891C`.
4. Priorizar depois referencias de codigo/leitura. Se Ghidra continuar sem exportar data xrefs e Java continuar indisponivel no ambiente de auditoria, registrar a limitacao sem substituir a evidencia por heuristicas.

## 9. Integridade e seguranca

- Somente leitura estatica do PE versionado.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso ao banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- Nenhuma alteracao funcional nos projetos VB6, C# ou Python.
- Nenhuma modificacao do binario.
- `main` permanece intocada.
