# AUD-582 — Conversão de NBolaAtual para BolaSorteada e limites tinyint

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: dd66fb913dd544bacefbcc30b55aafbe155f4da4

## Objetivo

Revisar a fronteira de tipo entre o membro string NBolaAtual, o argumento byte do binder ADO e a entrada SQL tinyint. Distinguir o que está comprovado do que os adaptadores novos assumem como entrada já convertida.

## Evidências examinadas

- AUD-365 — binder ADO e callsite;
- AUD-368 — identidade do membro +0xA0 e slot +0x7B4;
- AUD-369 — origem de NBolaAtual na sequência de 90 bolas;
- AUD-370 — vetor textual "1".."90";
- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/SorteioRepository.cs;
- reconstruction/sorteio_python/src/sorteio_frame_4d0750/repository.py;
- Program.cs e __main__.py.

## 1. Camada VB6 observada

- +0xA0 é o membro NBolaAtual, metadado como string.
- O frame 0x004D0750 lê esse membro e executa uma chamada indireta pelo slot +0x54.
- A sequência de helpers observada inclui __vbaI2Str e __vbaUI1I2, armazenando o resultado em um local byte.
- Esse byte é passado ao binder ADO como BolaSorteada.
- O parâmetro ADO é adUnsignedTinyInt (DataTypeEnum 17), Input.
- A rotina SortearTodasBolas inicializa valores textuais "1" a "90", e o contador escolhe o próximo elemento.

O contrato do slot +0x54 permanece sem IID/typelib e sem semântica independente. Não atribuir a ele um parser, getter numérico ou propriedade específica além da chamada indireta observada. A sequência de helpers está documentada, mas não foi reproduzida como conversão textual autônoma nos projetos novos.

## 2. Camada SQL

A assinatura exportada de dbo.sp_SORTEIO declara @BolaSorteada tinyint. O domínio do tipo SQL é 0..255. Isso não prova que todos os valores desse domínio sejam bolas válidas no negócio.

A sequência estática normal produz strings 1..90. Contudo, a auditoria não converte essa observação em regra geral de validação para todos os callers, estados ou caminhos de erro.

## 3. Adaptadores atuais

C#:
- API recebe byte, portanto o tipo de chamada já limita a 0..255;
- CLI faz byte.Parse;
- repository envia SqlDbType.TinyInt;
- não recebe NBolaAtual string nem executa parse textual.

Python:
- API recebe int;
- rejeita bool e não-inteiros;
- valida 0..255;
- envia valor como parâmetro posicional da variável SQL tinyint;
- não recebe NBolaAtual string nem executa parse textual.

Ambos os adaptadores recebem a bola já convertida. Eles não implementam a chamada COM +0x54 nem reproduzem os helpers de conversão VB6.

## 4. Valores de fronteira

| Valor | C# byte | Python repository | SQL tinyint | Evidência de bola válida |
|---:|---|---|---|---|
| -1 | Não representável/parse falha | Rejeitado | Fora do tipo | Não |
| 0 | Representável | Aceito | Aceito | Não comprovado como bola |
| 1..90 | Representável | Aceito | Aceito | Valores gerados pelo vetor |
| 91..255 | Representável | Aceito | Aceito | Não demonstrado como saída normal do vetor |
| 256 | Não representável/parse falha | Rejeitado | Fora do tipo | Não |

A faixa 0..255 é uma proteção estrutural da assinatura tinyint. A faixa 1..90 é a faixa dos elementos inicializados pelo vetor de sorteio observado. Não acrescentar validação 1..90 aos adaptadores sem provar que todos os callsites e modos de operação têm esse domínio.

## 5. Decisão

Não alterar os adaptadores. A separação atual — aceitar um byte/int já resolvido e passá-lo como tinyint — é coerente com a fronteira SQL e não inventa a implementação do slot COM. A conversão textual VB6 permanece uma etapa não modelada do fluxo de UI/estado.

Para integração futura do formulário, exigir evidência independente do slot +0x54 ou do contrato de conversão usado antes do binder. Não transformar NBolaAtual em int no DTO sem preservar o fato de que o membro original é string.

## Segurança e integridade

Nenhum executável foi iniciado. Nenhuma DLL/OCX/ActiveX foi carregada. Nenhuma conexão SQL foi aberta. Nenhuma procedure/DML foi executada. Nenhum build/teste foi executado. Nenhum código foi alterado.

## Próxima etapa — AUD-583

Revisar a cadeia de reinicialização do vetor e do contador: confirmar em quais rotinas documentadas o contador é zerado e o vetor é refeito, e se C#/Python criam novas instâncias em vez de oferecer reset parcial. Não inferir o momento de negócio do reinício sem evento/caller comprovado. Manter VB6 parcial.
