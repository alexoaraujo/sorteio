# AUD-504 — CORRELACAO DOS SLOTS GLOBAIS PASSADOS A __VBANEW2

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 7304a9804d01aa538a7beebf8c1c11119b3e7e42

## 1. Objetivo

Validar a relacao entre o endereco de armazenamento passado como primeiro argumento a `MSVBVM60.DLL!__vbaNew2` e o ponteiro armazenado no campo +0x1C dos descriptors analisados em AUD-503.

## 2. Fonte e metodo

Fonte: `Sorteio/Sorteio.exe`, 909.312 bytes, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. Leitura estatica de DWORDs nos descriptors, nos enderecos globais e nos callsites ja confirmados. Nenhum runtime foi carregado.

## 3. Correlacao numerica

| Modulo | Descriptor | Campo descriptor +0x1C | Primeiro argumento de __vbaNew2 | Diferenca |
|---|---:|---:|---:|---:|
| frmFundo | 0040D350 | 004DC108 | 004DC110 | +8 |
| frmImgBola | 0040CF40 | 004DC164 | 004DC16C | +8 |
| frmSenhaMes | 0040D5F0 | 004DC194 | 004DC19C | +8 |
| frmProgramacao | 00411288 | 004DC1A8 | 004DC1B0 | +8 |

Em todos os quatro casos, o endereco passado como primeiro argumento e exatamente o ponteiro do campo +0x1C acrescido de oito bytes. A igualdade foi calculada a partir dos valores binarios, nao inferida por proximidade.

## 4. Conteudo estatico dos slots

Foram examinados os blocos:
- `004DC100..004DC11C`;
- `004DC15C..004DC178`;
- `004DC18C..004DC1A8`;
- `004DC1A0..004DC1BC`.

Os DWORDs nos enderecos de inicio apontados pelos campos +0x1C e nos enderecos passados a `__vbaNew2` estao zerados na imagem em disco. Isso e consistente com slots de armazenamento ainda nao preenchidos no arquivo, mas nao determina o valor em memoria durante a execucao.

## 5. Interpretacao sustentada

A correlacao repetida em quatro descriptors independentes sustenta que:
1. o campo +0x1C aponta para uma regiao global associada ao modulo;
2. o helper recebe como primeiro argumento um endereco interno a essa regiao, sempre no deslocamento +8;
3. a estrutura passada no segundo argumento e especifica por modulo;
4. o padrao e compativel com o helper criar/obter um objeto e gravar a referencia no slot de saida, em consonancia com o exemplo independente de `__vbaNew2` citado em AUD-503.

A semantica exata do DWORD no inicio da regiao +0x1C e do DWORD no offset +8 nao foi estabelecida por leitura isolada. A identificacao como slot de saida se apoia na chamada ao helper e no padrao comparativo externo; a relacao interna +8 foi comprovada diretamente.

## 6. Campos que permanecem opacos

Os campos +0x00, +0x04, +0x08, +0x0C, +0x10, +0x14 e +0x18 dos descriptors ainda nao receberam semantica completa. Em especial:
- o DWORD +0x00 varia: `00040001`, `00070001`, `00090001`, `000A0001`;
- o ponteiro +0x04 e comum (`00417D20`);
- o campo +0x0C aponta para metadata distinta;
- o campo +0x18 aponta para o registro de modulo correspondente;
- o campo +0x1C aponta para o inicio da regiao global, enquanto o argumento do helper aponta para +8.

Nao se deve converter os valores iniciais em ordinal, tipo ou contagem sem correlacao adicional.

## 7. Relacao com o campo +0x20 de AUD-496..AUD-500

Esta auditoria trata do campo +0x1C dos descriptors de criacao e do argumento de saida de `__vbaNew2`. Nao e o campo +0x20 dos registros de modulo analisados nas auditorias anteriores. Os enderecos e estruturas sao distintos. Nao ha prova de que a chamada `__vbaNew2` leia o alvo +0x20 dos registros de modulo.

## 8. Impacto na reconstrucao

Nenhuma alteracao funcional em VB6, C# ou Python. O modelo de reconstrucao pode registrar, como fato estrutural, que quatro descriptors possuem um ponteiro +0x1C para uma regiao global e que o callsite passa +8 dessa regiao a `__vbaNew2`. Nao implementar o contrato nem nomear os campos como variavel de instancia sem validacao adicional.

## 9. Proxima etapa

1. Inventariar todos os descriptors com callsites `__vbaNew2` e testar se o deslocamento +8 e invariavel.
2. Identificar a estrutura apontada por `00417D20` e as regioes apontadas em +0x0C.
3. Decodificar a relacao entre +0x18 (registro de modulo) e +0x1C (regiao global).
4. Procurar referencias de leitura/escrita para os slots +8, distinguindo inicializacao de acesso posterior.
5. Investigar separadamente o mecanismo de eventos usando OptionalObjectInfo/method-link tables, sem misturar com criacao de objetos.

## 10. Integridade e seguranca

- Somente leitura estatica do PE versionado.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso ao banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- Nenhuma alteracao funcional nos projetos VB6, C# ou Python.
- Nenhuma modificacao do binario.
- `main` permanece intocada.
