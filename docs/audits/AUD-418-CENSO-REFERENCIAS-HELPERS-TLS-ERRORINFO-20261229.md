# AUD-418 — Censo estático de referências aos helpers TLS e ErrorInfo

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Runtime:** MSVBVM60.DLL 6.00.9782, ImageBase 0x66000000

## 1. Método

Foi feita varredura estática da seção `.text` da DLL para referências CALL relativas `E8 rel32` aos alvos já identificados em AUD-410 a AUD-416. O cálculo do destino foi feito como `VA_instrução + 5 + rel32`. A varredura não executou nem carregou a DLL.

O censo abaixo é uma lista de candidatos a callsites por padrão de bytes; cada candidato ainda deve ser validado por desmontagem local antes de ser tratado como referência semântica definitiva. Os endereços conhecidos de AUD-413/AUD-416 servem de âncoras de validação.

## 2. Referências diretas encontradas

### Helper 0x660D8F25 (wrapper TLS/ErrorInfo)

| Callsite candidato | Destino |
|---|---|
| 0x660E40F6 | 0x660D8F25 |

Na seção `.text`, a varredura encontrou uma única referência CALL relativa para 0x660D8F25: 0x660E40F6. Esse é o callsite já documentado em AUD-412, que grava o retorno em `[contexto+0x10]` antes de chamar o dispatcher 0x66103DAC.

O resultado fortalece a delimitação do wrapper: não apareceu outro chamador direto por CALL relativo no corpo examinado. Não exclui chamadas indiretas, ponteiros, aliases ou código fora da seção examinada.

### Helper 0x660CDE13 (obtenção do subbloco TLS)

| Callsite candidato |
|---|
| 0x6601E57B |
| 0x660C9185 |
| 0x660C920F |
| 0x660C92C0 |
| 0x660C9372 |
| 0x660D69E8 |
| 0x660D8F2E |

O helper de aquisição do bloco TLS é reutilizado em múltiplos pontos do runtime, não apenas pelo wrapper ErrorInfo.

### Helper 0x660CDE2E (limpeza de campos TLS)

| Callsite candidato |
|---|
| 0x6601E580 |
| 0x660C918E |
| 0x660C9218 |
| 0x660C92C9 |
| 0x660CA845 |
| 0x660CA907 |
| 0x660D69ED |
| 0x660D8F3F |
| 0x660E3D7B |
| 0x660E9AAD |
| 0x660EA50D |

A limpeza de campos TLS também é compartilhada por diversas rotinas. Portanto, não se deve interpretar os campos zerados em 0x660D8F25 como exclusivos do caminho ErrorInfo.

### Helper 0x660D8351 (criação/preenchimento/publicação IErrorInfo)

| Callsite candidato |
|---|
| 0x660CA3F8 |
| 0x660CA85B |
| 0x660CBC59 |
| 0x660D8421 |
| 0x660D8F3A |
| 0x660DE2E1 |
| 0x660F536D |
| 0x660F54A2 |
| 0x660F5582 |
| 0x660F55F7 |
| 0x660F573C |

O helper de ErrorInfo é chamado por vários pontos do runtime. Isso impede atribuir o comportamento de criação/publicação COM exclusivamente ao wrapper 0x660D8F25 ou ao caminho de Resume.

## 3. Consequências para a hipótese TLS/Resume

1. O wrapper 0x660D8F25 tem um único callsite direto candidato identificado na varredura: 0x660E40F6.
2. O helper de obtenção do subbloco TLS e o helper de limpeza são utilitários compartilhados.
3. O helper 0x660D8351 é reutilizado por vários chamadores, portanto SetErrorInfo é uma capacidade geral desse helper, não uma prova de que todo callsite esteja ligado a Resume.
4. A única relação direta já demonstrada entre o wrapper e o dispatcher continua sendo o fluxo de 0x660E40F6: retorno do wrapper para `[contexto+0x10]`, seguido da transferência pelo dispatcher.
5. Não foi demonstrado que o DWORD preservado de `[block+0x1C]` seja um destino de Resume, nem que o subbloco TLS seja a tabela de destinos usada por -1/-2.

## 4. Próxima verificação

Validar limites de função e instruções em torno dos callsites 0x660CA3F8, 0x660CA85B, 0x660CBC59, 0x660D8421 e 0x660DE2E1. O objetivo é classificar quais chamadores constroem ErrorInfo em fluxos de erro genéricos e se algum deles alimenta a mesma estrutura TLS. Em paralelo, rastrear o construtor da estrutura usada diretamente por 0x660E4038/0x660E4063, sem presumir que seja o subbloco de ErrorInfo.

## 5. Limites e segurança

- Varredura estática da seção `.text`; os endereços são candidatos de CALL relativo e exigem validação local de limites de instrução.
- Nenhuma execução ou carregamento de Sorteio.exe, MSVBVM60.DLL ou OCX/ActiveX.
- Nenhuma conexão com banco, SQL, procedure ou DML.
- Nenhuma alteração em `main`, merge ou promoção.
- Nenhuma alteração nos projetos C# ou Python.
