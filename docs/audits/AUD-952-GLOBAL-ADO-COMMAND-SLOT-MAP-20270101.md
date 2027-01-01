# AUD-952 — Mapeamento dos 15 slots globais de ADODB.Command

Data: 2027-01-01
Branch: reconstruction/vb6-source-parser-20261230
Fontes: AUD-949, AUD-951 e listing decompilado Sorteio.bas.

## 1. Resultado

Os 15 CommandText setters do inventário AUD-949 foram associados a 15 atribuições de objetos no bloco global iniciado em 004DC138. Cada atribuição ocorre no procedimento correspondente e é seguida pelo CommandText setter daquela definição. Os slots não são contíguos: outros offsets da mesma área são usados por objetos que não pertencem a este census de CommandText.

O mapeamento confirma que:

- CMD-01/sp_SORTEIO ocupa o slot 004DC138 (+0x00).
- CMD-02/sp_NovaRodada ocupa 004DC140 (+0x08).
- Os outros 13 comandos ocupam os offsets listados na tabela.
- Dez comandos tem um teste __vbaObjIs que le o mesmo slot global associado ao Command: CMD-01, CMD-02, CMD-04, CMD-05, CMD-06, CMD-07, CMD-11, CMD-12, CMD-13 e CMD-14. Nao inferir o mesmo para os outros cinco.
- Todos os 15 objetos Command sao criados por __vbaNew(0041C3E0) e armazenados nos slots globais. Para CMD-08, CMD-10 e CMD-15, o listing de alto nivel colapsa a criacao e a atribuicao; o raw listing mostra a criacao em variavel local seguida de __vbaObjSetAddref para o slot global.

## 2. Crosswalk dos slots

| CMD | Procedure | CommandText | Slot offset | Slot address | Global assignment VA | Object creation VA |
|---|---|---|---|---|---|---|
| CMD-01 | Proc_11_0_49EF10 | sp_SORTEIO | +0x00 | 004DC138 | 0049EFAB | 0049EF8D |
| CMD-02 | Proc_11_1_4A11E0 | sp_NovaRodada | +0x08 | 004DC140 | 004A127F | 004A1263 |
| CMD-03 | Proc_11_2_4A1DE0 | SQL Rodadas_Pausadas | +0x2C | 004DC164 | 004A267F | 004A2663 |
| CMD-04 | Proc_11_4_4A3230 | UPDATE Programacao | +0x34 | 004DC16C | 004A32CF | 004A32B3 |
| CMD-05 | Proc_11_5_4A3EE0 | sp_FinalizaRodada | +0x38 | 004DC170 | 004A3F7F | 004A3F63 |
| CMD-06 | Proc_11_6_4A4860 | sp_AtuInfoRodada_Config | +0x3C | 004DC174 | 004A48FF | 004A48E3 |
| CMD-07 | Proc_11_7_4A5D70 | sp_EfetivaCompraCartelas | +0x40 | 004DC178 | 004A5E0F | 004A5DF3 |
| CMD-08 | Proc_11_8_4A7190 | SQL Top 8 Programacao | +0x50 | 004DC188 | 004A722F | 004A7213 |
| CMD-09 | Proc_11_8_4A7190 | SQL status/GETDATE | +0x58 | 004DC190 | 004A7C3F | 004A7C23 |
| CMD-10 | Proc_11_10_4A8C20 | SQL COUNT DISTINCT Cartelas | +0x60 | 004DC198 | 004A8CBF | 004A8CA3 |
| CMD-11 | Proc_11_10_4A8C20 | SQL UPDATE Rodadas | +0x68 | 004DC1A0 | 004A95CF | 004A95B3 |
| CMD-12 | Proc_11_12_4AA570 | sp_InterrompeRodada | +0x6C | 004DC1A4 | 004AA60F | 004AA5F3 |
| CMD-13 | Proc_11_13_4AAF50 | sp_RestartaVendaRodada | +0x70 | 004DC1A8 | 004AAFEF | 004AAFD3 |
| CMD-14 | Proc_11_14_4AB930 | sp_AtuTempoRodada | +0x74 | 004DC1AC | 004AB9CF | 004AB9B3 |
| CMD-15 | Proc_11_15_4AC310 | SQL Top 1 Rodadas | +0x78 | 004DC1B0 | 004AC3AF | 004AC393 |

O CSV anexo preserva o CommandText completo, número de parâmetros, linha do listing e modo de criação.

### 2.1 Guards de inicializa??o/reutiliza??o confirmados

| CMD | Slot | __vbaObjIs VA | Evid?ncia raw |
|---|---|---|---|
| CMD-01 | +0x00 | 0049EF80 | mov [004DC138] antes de __vbaObjIs |
| CMD-02 | +0x08 | 004A1246 | mov [eax+0x08] |
| CMD-04 | +0x34 | 004A3296 | mov [eax+0x34] |
| CMD-05 | +0x38 | 004A3F46 | mov [eax+0x38] |
| CMD-06 | +0x3C | 004A48C6 | mov [eax+0x3C] |
| CMD-07 | +0x40 | 004A5DD6 | mov [eax+0x40] |
| CMD-11 | +0x68 | 004A9596 | mov [eax+0x68] |
| CMD-12 | +0x6C | 004AA5D6 | mov [eax+0x6C] |
| CMD-13 | +0x70 | 004AAFB6 | mov [eax+0x70] |
| CMD-14 | +0x74 | 004AB996 | mov [eax+0x74] |

Para CMD-03, CMD-08, CMD-09, CMD-10 e CMD-15, o guard __vbaObjIs encontrado no inicio do procedimento consulta, respectivamente, +0x24, +0x54, +0x5C, +0x64 e +0x7C, enquanto o CommandText setter mapeia o Command em +0x2C, +0x50, +0x58, +0x60 e +0x78. Sao slots adjacentes distintos; o guard nao prova cache do Command mapeado.

## 3. Interpretação e limites

1. O endereço 004DC138 é uma base de armazenamento global; o código incrementa essa base antes de atribuir slots subsequentes.
2. A associação de cada slot a um CMD é sustentada pela proximidade no mesmo procedimento entre a criação/atribuição global e o CommandText setter correspondente, além do uso de IID _Command15.
3. A atribuição de CMD-01 e CMD-02 mostra dois slots distintos (+0x00 e +0x08), não uma única variável reutilizada para todos os comandos.
4. O slot +0x30 é zerado em 004A29FE; +0x54 e +0x64 recebem objetos criados com descriptor 0041A6EC, diferente do descriptor 0041C3E0 usado nos Command deste mapa. Esses slots não foram classificados como ADODB.Command.
5. Foram confirmados guards __vbaObjIs contra Nothing no mesmo slot do Command para CMD-01, CMD-02, CMD-04, CMD-05, CMD-06, CMD-07, CMD-11, CMD-12, CMD-13 e CMD-14. Para CMD-03, CMD-08, CMD-09, CMD-10 e CMD-15, o primeiro guard observado usa um offset adjacente diferente do slot Command; nao o classificar como cache guard do Command.
6. O mapa descreve atribuições estáticas no listing. Não prova que todos os slots estejam simultaneamente vivos em runtime nem quando são liberados/reinicializados.

## 4. Próximos passos

- Decodificar o significado dos slots não mapeados e os objetos do descriptor 0041A6EC.
- Verificar o ciclo de vida dos 14 slots restantes e se existe inicialização lazy semelhante a CMD-01.
- Relacionar as atribuições globais a inicialização de módulos, forms e Sub Main sem executar o binário.

Nenhum código-fonte, binário, banco, DSR, DSX, formulário ou FRX foi alterado.
