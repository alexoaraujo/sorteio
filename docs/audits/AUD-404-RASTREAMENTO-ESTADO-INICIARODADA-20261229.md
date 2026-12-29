# AUD-404 — Rastreamento dos campos de estado recuperados em IniciaRodada

Data: 2026-12-29  
Branch: `docs/aud-242-form-descriptor-20261228`  
Base de evidência: arquivos recuperados no branch `decompiler`; recortes estáticos e contratos existentes. Não é uma nova descompilação integral.

## Objetivo

Consolidar os campos de estado cuja atribuição está documentada na rotina `IniciaRodada`, sem atribuir nomes de negócio aos offsets ainda não identificados e sem confundir os dois caminhos do predicado `var_148`.

## Evidência de estado já recuperada

O arquivo `decompiler/15_SORTEIO_EXE/02_CODIGO/SORTEIO/basEstadoFormularioRecuperado.bas` declara uma UDT de projeção com rótulos `Fxx/Dxx` por offset. O próprio arquivo adverte que esses rótulos não representam layout binário e que a UDT não deve ser sobreposta à instância COM.

A rotina de programação inicial, recorte `004BA53F..004BA9E8`, registra:
- `F34 = 0` em `004BA53F`;
- `ID5C = IDProgramacao` em `004BA6AA`;
- `Cd64 = CdRodada` em `004BA82E`;
- `D44 = Dt` em `004BA9B3`;
- `D4C = D44` em `004BA9E2/004BA9E8`.

O recorte de falha de inicialização `004BAEB2..004BAEE2` documenta:
- `F3A = -1`;
- `F36 = 0`;
- `F38 = 0`;
- `F6C = 0`.

O bloco `004BB379..004BB806` registra a transferência dos dados lidos do resultado de `rsInfoRodadaAtual`:
- `ID70 = IDRodada`;
- `D3C = DtIni`;
- `Cd74 = CdRodada`;
- `Tipo78 = Tipo`.

Esses quatro campos são projeções de valores já extraídos do Recordset. Não são nomes de colunas presumidos além dos nomes efetivamente documentados no contrato da consulta; os offsets continuam identificadores estruturais.

## Relação com o predicado e destinos

A documentação estática confirma:
- `var_148` é formado a partir de `Not arg_C` e da igualdade entre `rsInfoRodadaAtual.Fields("ID_Rodada").Value` e `Me.ID_Rodada`;
- quando não zero, o fluxo passa por `004BAE5E` e sai em `004BB20F`;
- quando zero, desvia para `004BB214` e segue pelo caminho restante, cuja projeção alcança `004BC517`.

O bloco `004BB379..004BB806` contém atribuições associadas à leitura do Recordset, mas a documentação resumida disponível não fornece todas as instruções e desvios intermediários necessários para afirmar, sem ressalva, quais atribuições são executadas em todas as subrotas que partem de `004BB214`.

## O que permanece sem comprovação

1. Não foi reconstruída integralmente a sequência de blocos `004BB214..004BC517`.
2. Não há, neste recorte, contrato suficiente para nomear os membros `F34`, `F36`, `F38`, `F3A`, `F6C`, `ID5C`, `Cd64`, `D3C`, `D44`, `D4C`, `ID70`, `Cd74` ou `Tipo78` por significado de negócio.
3. Os slots COM não identificados não recebem interpretação funcional.
4. Não se conclui que `004BC517` seja sucesso, nem que `004BAE5E` seja falha; são destinos de fluxo observados.
5. O output ByRef continua separado do predicado e requer rastreamento de todas as atribuições até o copyback.

## Decisão de implementação

Nenhuma mudança nos projetos C# ou Python nesta etapa. As projeções existentes permanecem limitadas às atribuições comprovadas. Não criar setters ou regras de estado para caminhos ainda não rastreados.

## Próxima prioridade

Recuperar a sequência integral de instruções no intervalo `004BB214..004BC517`, com atenção aos desvios entre `004BB379..004BB806`, leituras de Fields/Item/Value, conversões Variant, chamadas indiretas e caminho de erro. Em seguida, construir uma tabela por bloco básico com predecessor, instruções de escrita e sucessores.

## Segurança

Somente fontes e documentação estática já presentes no repositório foram consultadas. Não houve execução do binário, runtime VB6, DLL ou OCX; nenhuma conexão, consulta ou gravação SQL; nenhum acesso ao banco. `main` permanece intocada; sem merge ou promoção.
