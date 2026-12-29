# AUD-340 — REVALIDAÇÃO DO ESCOPO DE FRAME E RASTREAMENTO DO OBJETO COM — AchaJogoRodadaAtual — 2026-12-29

## Objetivo

Revalidar a hipótese de continuidade do objeto COM associado ao local `[EBP-0x34]`, após AUD-339, e verificar se os offsets locais observados em diferentes regiões do executável pertencem ao mesmo frame de pilha.

## Fonte e método

- Repositório: `alexoaraujo/sorteio`.
- Binário de referência: `main:Sorteio/Sorteio.exe`.
- Tamanho observado: 909.312 bytes.
- ImageBase: `0x00400000`.
- Seção `.text`: RVA `0x1000`, RawPointer `0x1000`.
- Análise estática de bytes/instruções; o executável não foi iniciado.
- Intervalo de VA examinado: `0x004CE2B0–0x004D4E40`.

## Resultado principal — limite de identidade dos locais EBP

O identificador `[EBP-0x34]` é relativo ao EBP da função ativa. O mesmo deslocamento em duas funções diferentes representa locais distintos, salvo prova independente de que os acessos pertencem ao mesmo frame. Portanto, não é válido ligar automaticamente o `[EBP-0x34]` visto em `0x004D443F` ao `[EBP-0x34]` visto em `0x004CE2B0–0x004D1A07`.

A faixa examinada contém múltiplas sequências de código e referências a locais EBP diferentes, inclusive em endereços bem separados. A inspeção de ocorrências isoladas do deslocamento não estabelece continuidade de objeto entre procedimentos.

## Evidências de chamadas indiretas e acesso ao slot +0x54

Na região `0x004D0F80–0x004D10B0`, ocorre a sequência:

```asm
004D1040  MOV ECX,[EBP-0x34]
004D1043  PUSH ECX
...
004D105?  MOV EDX,[EBP-0x10]
...
           PUSH EDX
           CALL DWORD PTR [EAX+0x54]
```

A janela de bytes confirma a leitura de um local relativo ao EBP seguida de chamada indireta em slot `+0x54`, mas não basta para atribuir um nome COM ao método nem para afirmar que esse local é o mesmo objeto dos outros procedimentos.

Na região `0x004D11B0–0x004D1270`, uma sequência análoga carrega `[EBP-0x34]` e usa chamada indireta `+0x54`. Isso confirma recorrência do padrão de despacho, não identidade do receptor.

Em `0x004D142D`, há passagem do endereço de `[EBP-0x34]` a um helper e, em seguida, despacho indireto `+0x54` em outro contexto local. Sem delimitação completa de prólogo/epílogo e sem resolver o helper, não se atribui essa ocorrência ao mesmo objeto.

## Reavaliação da cadeia descrita em AUD-339

AUD-339 documentou que em `0x004D443F–0x004D4496` o endereço de `[EBP-0xD4]` é passado a um slot `+0x54`, e o valor retornado é copiado para `[EBP-0xBC]`. Também documentou uso posterior de um local `[EBP-0xE8]` com despacho `+0x34`.

A observação das instruções locais permanece válida. Entretanto, a equivalência/continuidade de locais entre essa região e os blocos em `0x004CE8xx` ou `0x004D10xx` não pode ser estabelecida somente por offsets EBP. A cadeia entre procedimentos deve ser tratada como hipótese até que sejam demonstrados os limites das funções, as atribuições e a transferência explícita do ponteiro/objeto.

## Conclusões

1. O padrão de chamadas indiretas via vtable nos slots `+0x54` e `+0x34` é observado estaticamente.
2. O nome da interface COM, IID, coclass e nomes dos métodos continuam desconhecidos.
3. Os deslocamentos EBP são locais a cada frame; não identificam globalmente um objeto.
4. A cadeia interprocedural anteriormente sugerida em AUD-339 fica **não comprovada** onde depende de equivalência de locais EBP em regiões/funções diferentes.
5. Não há base suficiente para rotular os slots como ADO, Fields, Item, Value ou qualquer outra interface específica.
6. A origem de Variant `[EBP-0x68]` e sua relação semântica com `StatusRodada` permanecem pendentes.

## Próxima etapa prioritária

AUD-341: delimitar rigorosamente cada procedimento envolvido por prólogos/epílogos e fluxo de controle; reconstruir a proveniência do receptor em cada frame; resolver os helpers de runtime usados para armazenar/copiar objetos; somente então testar a hipótese de continuidade entre o resultado de `+0x54` e o receptor de `+0x34`.

## Segurança e escopo

Nenhuma execução do `Sorteio.exe`, conexão a banco de dados, operação SQL/DML, alteração de registro, registro de ActiveX/OCX, build, deploy, merge ou promoção para `main` foi realizada. Este relatório registra análise estática e seus limites.
