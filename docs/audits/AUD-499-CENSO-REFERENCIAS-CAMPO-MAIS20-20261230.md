# AUD-499 — CENSO DE REFERENCIAS LITERAIS DO CAMPO +0x20

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: ed45314dee0ea4d331557c347873439e6201bb8c

## 1. Objetivo

Consolidar uma varredura literal dos alvos nao nulos do campo +0x20 dos registros de modulo comparados em AUD-496, incluindo o compartilhamento de `0041891C` documentado em AUD-498. Distinguir quantidade de referencias, quantidade de enderecos-alvo e estados nulos/zerados.

## 2. Fonte e metodo

Fonte: `Sorteio/Sorteio.exe`, 909.312 bytes, blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. Busca binaria por DWORDs little-endian dos alvos constantes de AUD-496, com leitura dos campos +0x20 nos registros previamente catalogados. A conversao PE/VA segue ImageBase `00400000`.

Esta tecnica detecta ocorrencias absolutas literais. Nao detecta referencias relativas, codificadas, indiretas, relocadas ou construidas em runtime. O censo e restrito aos registros e alvos enumerados; nao e uma prova de exaustividade semantica do formato.

## 3. Censo dos campos +0x20

| Registro | Modulo/registro associado | Valor +0x20 | Ocorrencias literais do alvo |
|---|---|---:|---:|
| `00417DEC` | `frmConfigGeralRodada` | `0041891C` | 3 |
| `00417E34` | `frmFundo` | `0041811C` | 1 |
| `00417EC4` | `frmImgBola` | `00418134` | 1 |
| `00417F24` | `frmSenhaMes` | `0041813C` | 1 |
| `00417F54` | `frmProgramacao` | `00418148` | 1 |
| `00417F9C` | `qryBINGO` | `0041891C` | 3 |
| `00417FFC` | `basSORTEIO` | `0041891C` | 3 |
| `00418044` | registro associado a `frmSorteioRandomico` | `00418194` | 1 |
| `0041805C` | registro complementar de `frmSorteioRandomico` | `004188C0` | 1 |

Os tres valores de ocorrencias para `0041891C` correspondem as referencias nos campos `00417E0C`, `00417FBC` e `0041801C`; nao significam tres copias do bloco. As demais referencias unicas foram encontradas nos respectivos campos +0x20 dos registros listados.

## 4. Estados nulos e alvos zerados

AUD-496 identificou tambem:
- `basRotinasBingo`, registro `00417E64`: campo +0x20 literalmente zero;
- `basSenhaMes`, registro `00417EF4`: campo +0x20 literalmente zero.

Os alvos `0041811C`, `00418134`, `0041813C`, `00418148` e `00418194` iniciam em regiao zerada no arquivo, conforme leitura estatica descrita em AUD-496. Esses casos sao distintos dos campos literalmente nulos e distintos dos alvos estruturados `0041891C` e `004188C0`.

## 5. Agrupamento por endereco-alvo

O censo evidencia tres categorias observaveis:

1. **Alvo compartilhado:** `0041891C` recebe tres referencias literais de registros distintos (`frmConfigGeralRodada`, `qryBINGO` e `basSORTEIO`). AUD-497 demonstra que esse endereco tambem e o subregistro localizado em `004188C0 + 0x5C`.
2. **Alvos individuais em regiao zerada:** `0041811C`, `00418134`, `0041813C`, `00418148` e `00418194` aparecem uma vez cada no censo literal.
3. **Alvo estruturado individual:** `004188C0` aparece uma vez no registro complementar associado a `frmSorteioRandomico`; o bloco contem nomes nominais UTF-16 e campos binarios, conforme AUD-247.

O campo +0x20, portanto, nao pode ser modelado como um ponteiro obrigatorio para uma tabela privada e exclusiva de cada formulario. Ha compartilhamento de endereco, alvos zerados e campos nulos.

## 6. Limites semanticos

- A contagem e de referencias DWORD absolutas literais encontradas no arquivo.
- Um alvo zerado no arquivo pode ser reserva, placeholder ou area preenchida em runtime; nao se escolhe entre essas hipoteses.
- Um alvo estruturado com nomes de eventos nao prova que seja tabela de dispatch.
- O compartilhamento de `0041891C` nao prova que os tres registros interpretem o subregistro de forma identica.
- Nenhuma associacao nome→VA de handler foi estabelecida por este censo.
- Nao se atribui semantica funcional aos campos escalares ainda desconhecidos.

## 7. Impacto na reconstrucao

Nenhuma alteracao funcional nos projetos VB6, C# ou Python. O modelo de reconstrução deve preservar o campo +0x20 como referencia opaca, com suporte a nulo, ponteiro para regiao zerada e ponteiro compartilhado/estruturado. Nao gerar callbacks ou handlers a partir desses ponteiros.

## 8. Proxima etapa

A proxima etapa de maior valor e obter referencias de leitura de codigo para os alvos `0041891C` e `004188C0`, e depois para os campos +0x20 que apontam a regioes zeradas, para determinar se ha consumidor comum. A busca por DWORDs no arquivo nao substitui xrefs de dados. Se o exportador Ghidra disponivel nao fornecer data references e o ambiente nao permitir executar o Ghidra headless, registrar a limitacao e nao declarar o contrato.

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
