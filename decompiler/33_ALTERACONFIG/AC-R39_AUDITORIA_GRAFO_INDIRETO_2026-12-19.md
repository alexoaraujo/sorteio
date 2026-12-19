# AC-R39 — auditoria do grafo indireto e limite de identificação dos receptores

Data: 2026-12-19  
Branch: decompiler  
Script de derivação: `decompiler/33_ALTERACONFIG/alteraconfig_graph.py`  
Índice base: `index_alteraconfig.py`  
PE SHA-256 declarado: `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`.

## 1. Método do grafo

O script `alteraconfig_graph.py` não resolve destinos de chamadas por heurística de nome. Ele:
1. valida SHA-256 fixo do arquivo de arquivo ZIP;
2. exige exatamente `alteraconfig.sqlite` e `summary.json`;
3. valida SHA-256 e total de registros da base de origem;
4. executa SQLite integrity_check;
5. agrupa registros Ghidra `flow` por `source_rva`;
6. percorre `linear_edge` classificados como `indirect_unresolved`;
7. associa proprietário somente quando há exatamente um `function_rva` para o site;
8. compara a fronteira da instrução com objdump;
9. classifica operandos como slot de memória, registrador ou outro;
10. mantém `receiver_status=unresolved` em todos os candidatos.

A própria implementação define `confirmed_receivers=0` e `semantic_equivalence=false`. Portanto, a saída é um inventário reproduzível de candidatos, não uma tabela de destinos de dispatch resolvidos.

## 2. Contagens reproduzíveis declaradas pelo script

| Métrica | Quantidade |
|---|---:|
| Arestas indiretas candidatas | 297 |
| Chamadas indiretas | 192 |
| Saltos indiretos | 105 |
| Arestas com proprietário único e concordância objdump | 198 |
| Chamadas com proprietário e concordância | 192 |
| Candidatos de chamada com slot em memória | 110 |
| Candidatos de chamada por registrador | 82 |
| Receptores confirmados | 0 |

As contagens 297/198/192/110/82 são invariantes verificadas pelo próprio script; qualquer reconstrução futura que altere esses números precisa revisar identidade e hash dos artefatos antes de aceitar o resultado.

## 3. Consequência para AC-R37

O grafo não identifica:
- o chamador runtime concreto do slot `frmConfigura+0x710`;
- o destino de cada chamada indireta candidata;
- um receptor de `0x0040E038`;
- a identidade de objeto de qualquer receptor COM;
- a relação do Variant global com EVENT_SINK/Click.

A resolução estática do slot +0x710 na tabela da classe é um fato separado e válido. Ela não deve ser promovida a uma chamada runtime observada. O grafo mantém todos os receptores como unresolved.

## 4. Chamadas indiretas internas ao construtor

As chamadas de callback de cópia/zero dentro de `Proc_0_6_40B130` operam sobre posições do SAFEARRAY local enquanto ele está sendo construído. Exemplos registrados na análise forense:
- `0x0040B20E`
- `0x0040B268`
- `0x0040B2B3`
- `0x0040B30D`
- `0x0040B366`
- `0x0040B3C3`
- `0x0040B420`
- `0x0040B47D`
- `0x0040B4DA`
- `0x0040B537`

Esses callsites são classificados como auxiliares de construção/cópia/zeragem de elementos Variant; não são receptores do global já publicado. O publish ocorre posteriormente em `0x0040B589–0x0040B58E`.

## 5. Plano técnico para resolver receptores sem falsa atribuição

Próxima coleta estática deve priorizar os 110 candidatos `memory_slot_candidate` e os 82 candidatos `register`, mas somente com:
- proprietário único validado;
- bloco básico e instruções adjacentes;
- origem do registrador-base/def-use;
- origem do objeto/interface, se demonstrável;
- destino de slot/vtable apenas quando o valor do slot puder ser resolvido;
- distinção entre objeto de configuração, objeto de formulário, wrapper runtime e vtable.

Para o Variant global, buscar também endereços calculados/ponteiros para estruturas que contenham o Variant, não apenas DWORD absoluto `0x0040E038`. Uma busca negativa isolada não encerra a hipótese.

## 6. Estado

| Questão | Estado |
|---|---|
| Integridade/metodologia declarada do grafo | Regras verificáveis no script |
| Inventário de candidatos | 297 |
| Receptores confirmados pelo grafo | 0 |
| Slot frmConfigura +0x710 → 0x0040B130 | Resolvido estaticamente por tabela |
| Chamador runtime do slot +0x710 | Pendente |
| Consumidor de 0x0040E038 | Pendente |
| Identidade de receptores COM | Pendente |
| Ligação com EVENT_SINK | Não demonstrada |

Estado: `PARTIAL`.

## 7. Próximo marco

AC-R40 — inspecionar metadados de classe e os stubs que implementam os slots customizados; reavaliar os candidatos indiretos de memória com rastreamento de base. Não promover candidatos a receptores até recuperar destino e identidade do objeto.

Preservação: somente leitura de scripts/documentos versionados. Nenhum PE/DLL foi modificado, executado ou compilado; Registro do Windows não foi acessado.
