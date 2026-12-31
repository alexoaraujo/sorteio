# AUD-789 — Recuperação estática do wrapper __vbaLateIdCallLd e rotina interna — 2026-12-31

## Objetivo

Avançar AUD-788 por meio da desmontagem histórica da MSVBVM60.DLL, recuperando o corpo do wrapper importado em IAT 004011D4 e a rotina interna chamada por ele. A análise é exclusivamente estática.

## Proveniência e integridade

- Repositório: alexoaraujo/sorteio.
- Branch de evidência: `audit/dbbingo-origem-2004-20261215`.
- Run histórico: `49289183316`.
- Artifact ID: `16752856066`, nome `recovery-MSVBVM60-DLL-disassembly`.
- Arquivo interno: `capstone.asm`.
- SHA-256 do arquivo de desmontagem, conforme manifesto histórico: `20b4e31829e102b8034219799e8adfb708fb1a37f0cc228cb7c5ae26b636eab2`.
- Tamanho do arquivo no manifesto: 12,130,230 bytes.
- SHA-256 do ZIP obtido nesta análise: `20b4e31829e102b8034219799e8adfb708fb1a37f0cc228cb7c5ae26b636eab2`? **Não**: o hash acima corresponde ao payload `capstone.asm`; o hash do ZIP foi calculado separadamente e deve ser distinguido do hash do payload.
- ZIP baixado do artifact e inspecionado sem executar/carregar qualquer binário. O conteúdo textual foi extraído com leitura de arquivo compactado.

## 1. Wrapper em 66108B65

A tabela `DE_LATE_HELPERS_RUNTIME.csv` associa IAT `004011D4`, ordinal 283, ao endereço runtime `66108B65`, nome `__vbaLateIdCallLd`.

Trecho do disassembly:

```asm
66108B65  55                 push ebp
66108B66  8B EC              mov ebp, esp
66108B68  FF 75 08           push dword ptr [ebp+08]
66108B6B  8D 45 18           lea eax, [ebp+18]
66108B6E  FF 75 14           push dword ptr [ebp+14]
66108B71  50                 push eax
66108B72  6A 03              push 3
66108B74  FF 75 10           push dword ptr [ebp+10]
66108B77  FF 75 0C           push dword ptr [ebp+0c]
66108B7A  E8 A3 ED FF FF     call 66107922
66108B7F  8B 45 08           mov eax, dword ptr [ebp+08]
66108B82  5D                 pop ebp
66108B83  C3                 ret
```

**Conclusão estrutural:** o wrapper monta cinco argumentos explícitos para a chamada interna, na ordem de pushes observada: parâmetro original em `[ebp+08]`, parâmetro em `[ebp+14]`, endereço local `[ebp+18]`, literal `3`, parâmetro em `[ebp+10]` e parâmetro em `[ebp+0c]`. São seis valores empilhados; não se atribui semântica COM individual a eles nesta etapa. O wrapper retorna o valor de `[ebp+08]` em EAX e executa `ret` sem limpeza explícita de argumentos.

## 2. Rotina interna em 66107922

A desmontagem confirma a entrada em `66107922` e permite seguir seu corpo. Observações verificáveis:

1. Cria frame EBP e reserva `0x34` bytes de variáveis locais.
2. Inicializa oito DWORDs da estrutura local com zero.
3. Lê o WORD em `[ebp+18]`, calcula sua negação/sinal e combina o resultado com `[ebp+14]`.
4. Armazena valores derivados nos locais `[ebp-14]` e `[ebp-0c]`.
5. Passa ponteiros para locais, argumentos recebidos e o argumento em `[ebp+1c]` à rotina auxiliar `660E42A2`.
6. Passa o resultado auxiliar, o endereço literal `6601AB38`, e parâmetros de entrada à rotina `660D8DBC`.
7. Encaminha o resultado e a estrutura local à rotina `66107853`.
8. Finaliza restaurando EDI/EBP e retorna com `ret 0x18`.

Esses passos descrevem fluxo de dados e convenção observada no código, não o significado de cada parâmetro. O endereço constante `6601AB38` permanece sem identificação semântica nesta auditoria.

## 3. Rotina auxiliar 66107853

A desmontagem mostra que `66107853` consulta um ponteiro global, libera um objeto anterior por chamada indireta de vtable quando presente, e trata um estado de erro específico (`0x80020009`) antes de encaminhar outros códigos de erro a rotinas auxiliares. Isso demonstra tratamento de estado/erro no caminho de retorno, mas não identifica por si só o membro COM solicitado pelo chamador.

## 4. Impacto sobre os 15 callsites de cmdProcessar

- Os 15 callsites nativos continuam correlacionados aos controles/slots conforme AUD-785/AUD-788.
- Agora existe o corpo estático completo do wrapper `66108B65` e da rotina interna `66107922`.
- A cadeia permite mapear a passagem física dos argumentos do wrapper para a rotina interna.
- Ainda não foram identificados com prova suficiente: nome do membro invocado em cada callsite, DISPID individual e `invkind`.
- O literal `3` no wrapper é argumento interno fixo; não deve ser confundido com um DISPID do controle.
- Os valores empilhados antes das chamadas intermediárias de vtable em `Sorteio.exe` continuam pertencendo a essas chamadas intermediárias, conforme AUD-788.

## 5. Pendências para AUD-790

1. Recuperar/inspecionar a rotina `660D8DBC` e seu contrato de argumentos, sem carregar a DLL.
2. Resolver a identidade e a estrutura referenciada por `6601AB38` apenas por evidência estática de dados/imports/relocações.
3. Definir os papéis dos argumentos em `66107922` por rastreamento de chamadas e comparações com outros wrappers LateId/LateMemCall, sem inferir semântica por semelhança superficial.
4. Traçar os temporários de cada callsite de `cmdProcessar` até os parâmetros de entrada do wrapper, preservando offsets e ordem da pilha.
5. Cruzar somente depois esses parâmetros com os contratos TypeLib e os métodos intermediários de vtable.

## Salvaguardas

- Nenhum EXE, DLL, OCX ou TypeLib foi executado ou carregado.
- Nenhuma ativação COM foi realizada.
- Nenhuma conexão ou escrita em banco foi realizada.
- Nenhuma credencial foi consultada ou exposta.
- Nenhum código-fonte original foi alterado.
- Nenhum merge foi realizado.
- Nenhuma propriedade/DISPID/`invkind` foi inventado ou promovido a confirmado.

## Conclusão

AUD-789 elimina a ausência de corpo estático do wrapper `__vbaLateIdCallLd`: o wrapper em `66108B65` chama `66107922`, cujo corpo e caminho auxiliar de retorno estão disponíveis no artefato histórico. Isso melhora a rastreabilidade ABI, mas não fecha a identificação semântica dos 15 getters. O próximo gargalo é a análise estática de `660D8DBC`, `6601AB38` e o def-use dos argumentos por callsite.
