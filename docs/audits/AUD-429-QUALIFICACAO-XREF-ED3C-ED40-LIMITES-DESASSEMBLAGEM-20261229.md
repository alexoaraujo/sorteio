# AUD-429 — Qualificação das referências ED3C/ED40 e limites do alinhamento de instruções

Data: 2026-12-29  
Branch: `docs/aud-242-form-descriptor-20261228`.

## Objetivo

Refinar a força probatória do inventário publicado em AUD-428. A revisão evita tratar toda ocorrência de bytes compatível com uma instrução local como referência de código confirmada.

## Revisão metodológica

A varredura inicial de Capstone a partir do começo da seção `.text` retornou zero operandos para os globais. Uma varredura subsequente localizou ocorrências dos DWORDs absolutos em little-endian e decodificou janelas próximas.

A segunda técnica é útil para gerar candidatos, mas tem uma limitação: iniciar a desassemblagem em `offset-8` não prova que o primeiro byte da janela seja um limite real de instrução. Uma instrução x86 pode começar antes da janela, e bytes de operandos/imediatos podem ser interpretados como instruções se o alinhamento não for conhecido. Portanto, a mera saída de uma decodificação local não basta para promover todos os endereços listados em AUD-428 a xrefs confirmados.

## Evidência ancorada independentemente

Os seguintes usos de `0x6610ED3C` continuam confirmados por relatórios anteriores que registram sequência de instruções e contexto funcional:

1. **Inicialização/seleção de compatibilidade — AUD-427**
   - `0x66004F1D`: zera `[0x6610ED3C]`.
   - `0x66020359`: grava 1 em `[0x6610ED3C]`.
   - A rotina consulta `GetVersion`; o significado funcional preciso dos dois estados permanece limitado ao que foi documentado.

2. **Callback de VirtualProtect — AUD-425/AUD-426**
   - `0x660E4009`: lê `[0x6610ED3C]` para calcular o segundo argumento de `VirtualProtect`.
   - A rotina `0x660E3FD3` e a sequência ao redor do callsite estão documentadas com contexto de função e argumentos.

Esses três endereços constituem a base segura atual para o uso de ED3C.

## Candidatos ainda não promovidos a xrefs confirmados

AUD-428 lista ocorrências próximas a endereços como `0x660CCDEE`, `0x660CD332`, `0x660CD38A`, `0x660CDA0D`, `0x660CDB73`, `0x660D1D04`, `0x660DD141`, `0x660DD1AC`, `0x660DF17D` e vários endereços entre `0x660E105E` e `0x660E1C9A`.

Até recuperar o alinhamento a partir de limites de funções conhecidos, fluxo de controle ou referências cruzadas validadas, esses endereços devem ser tratados como **candidatos de byte-pattern**, não como consumidores comprovados. O relatório AUD-428 permanece útil como inventário exploratório, mas sua expressão “instruções que leem” é forte demais para os pontos sem ancoragem independente.

## ED40

A evidência independente preservada é a inicialização em AUD-427:
- `0x66004F24) zera `[0x6610ED40]`;
- `0x66004F4D) grava 1 em `[0x6610ED40]`;
- o caminho em `0x66020359) também grava 1 no global ED40, conforme o fluxo documentado em AUD-427.

AUD-428 não estabelece inventário completo de leitores de ED40. Ocorrências binárias do padrão DWORD sem operando validado não podem ser consideradas leitores.

## Próximo procedimento técnico seguro

1. Obter limites de funções e blocos básicos de uma fonte independente: mapa de funções já validado, símbolos/exportações, entradas de tabela ou referências de chamadas ancoradas.
2. Recomeçar a desassemblagem em cada entrada conhecida e seguir fluxo de controle, sem decodificação linear cega através de dados.
3. Para cada candidato, registrar bytes brutos, endereço inicial da instrução, predecessor/sucessor e caminho de entrada que sustenta o alinhamento.
4. Só então promover candidatos a leitores/escritores confirmados.
5. Repetir o mesmo padrão para localizar escritores de `TLS_context+0x44` e analisar o callsite `0x66004A9F`.

## Correções de interpretação

- Não concluir que ED3C possui 21 leitores. AUD-428 produziu 21 candidatos de leitura por decodificação local; a maioria ainda precisa de validação de alinhamento.
- Não concluir que ED40 não possui leitores. A ausência de leitor confirmado nesta passagem não equivale a prova de ausência.
- Não nomear ED3C/ED40 como flags de stack guard, compatibilidade específica, depuração ou arquitetura. AUD-426/427 demonstram apenas os valores e os caminhos descritos.

## Segurança e integridade

Análise estática apenas. Nenhum EXE/DLL foi carregado ou executado; nenhum banco acessado; nenhum SQL/DML executado; nenhuma alteração em `main`, merge ou promoção.
