# AUD-369 — Rastreio de QtBolaSorteada e produção de NBolaAtual

**Data:** 2026-12-29  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário de referência:** `main:Sorteio/Sorteio.exe`  
**Escopo:** metadados e fluxo estático de `frmSorteioRandomico`, com foco nos membros `+0x9C` e `+0xA0`.

## 1. Identificação dos dois membros

A rotina de metadados em `frmSorteioRandomico.frm` permite fechar a correspondência dos membros adjacentes:

- `004D8585–004D85B0`: registra a string nominal `matBolasSorteadas` no índice `0x24`.
- `004D85B2–004D85EB`: associa o endereço `[ebx+0x84]` ao descritor de membro no índice `0x25`.
- `004D85F4–004D861C`: registra a string nominal `QtBolaSorteada` no índice `0x26`.
- `004D861E–004D864B`: associa o endereço `[ebx+0x9C]` ao descritor de membro no índice `0x27`.
- `004D8654–004D867C`: registra a string nominal `NBolaAtual` no índice `0x28`.
- `004D867E–004D86AB`: associa o endereço `[ebx+0xA0]` ao descritor de membro no índice `0x29`.

Portanto, `+0x9C = QtBolaSorteada` e `+0xA0 = NBolaAtual`. Os índices da string nominal e do descritor de endereço são entradas adjacentes distintas; não devem ser confundidos com offsets em bytes.

## 2. Fluxo de avanço do contador e obtenção da bola atual

No frame `004D0750`, trecho `004D082D–004D08E5`:

1. `004D082D–004D0830`: lê a palavra em `[arg_8+0x9C]`.
2. `004D0837`: incrementa o valor em um.
3. `004D0841–004D0844`: grava a palavra incrementada novamente em `[arg_8+0x9C]`.
4. `004D085B–004D0865`: lê o contador atualizado com extensão de sinal.
5. `004D086B–004D0886`: compara o índice com `0x5B` (91) e chama o helper de erro de limites se o índice for maior ou igual a esse limite.
6. `004D088C–004D089E`: lê o ponteiro de dados em `[arg_8+0x90]` e calcula o endereço do elemento usando `índice * 4`. Separadamente, os metadados identificam `matBolasSorteadas` em `+0x84`; não se deve confundir o membro nomeado com o ponteiro interno de dados observado em `+0x90`.
7. `004D08A4–004D08C0`: prepara e chama `004ADD10` com os dados do elemento.
8. `004D08C5–004D08D4`: move o resultado por helpers de Variant/String.
9. `004D08DC–004D08E5`: chama `__vbaStrCopy` com destino `arg_8+0xA0`, atualizando o membro `NBolaAtual`.

A sequência demonstra que o contador é incrementado antes de ser usado como índice e que o valor obtido por meio do ponteiro de dados é copiado para `NBolaAtual`. O membro nomeado `matBolasSorteadas` está em `+0x84`, enquanto o código de indexação lê o ponteiro de dados em `+0x90`; a relação estrutural interna entre ambos ainda não foi totalmente tipada. A identidade semântica completa da coleção em `+0x90` e do helper `004ADD10` não é ampliada além do que essas instruções demonstram.

## 3. Uso subsequente dos membros

- `004D0924–004D092F`: lê `QtBolaSorteada` e converte o valor para compor a string literal `ª bola sorteada`.
- `004D0C04–004D0C0F`: compara `QtBolaSorteada` com `4`.
- `004D0C40–004D0C5A`: passa o contador para uma chamada indireta em slot `+0x40`; o contrato do slot não é inferido aqui.
- `004D0CA4–004D0CBD`: lê `NBolaAtual` e passa seu conteúdo a uma chamada indireta em slot `+0x54`. O nome e a semântica desse método COM permanecem desconhecidos.
- `004B9E9A–004B9EA5`: a rotina `tmrIniSorteio_Timer` compara `QtBolaSorteada` com `0x5A` (90) antes de seguir para o ramo alternativo.
- `004D4298–004D42A3` e `004D472B–004D4743`: outros ramos verificam os limites `4` e `14`, respectivamente. Não se atribui a esses limiares uma regra universal de negócio sem reconstruir os respectivos contextos completos.

## 4. Reinicialização do contador

Em `004BC247`, o código executa uma gravação imediata de zero em `[ecx+0x9C]`. Isso confirma um caminho explícito de reinicialização de `QtBolaSorteada`. Este relatório não atribui um nome de evento à rotina que contém a instrução sem confirmar a fronteira completa do procedimento.

## 5. Relação com o parâmetro SQL BolaSorteada

No callsite de `sp_SORTEIO`, AUD-365/AUD-368 já estabeleceram que o valor lido do membro `+0xA0` percorre conversões VB6 e chega ao parâmetro ADO `BolaSorteada` (`adUnsignedTinyInt`, Input). AUD-369 acrescenta a proveniência anterior: `NBolaAtual` é atualizado a partir do elemento obtido usando `QtBolaSorteada` como índice.

Assim, a cadeia estática confirmada é:

`matBolasSorteadas (+0x84)` / ponteiro de dados lido em `+0x90`; `QtBolaSorteada (+0x9C)` → incremento → indexação → cópia para `NBolaAtual (+0xA0)` → conversões VB6 → parâmetro ADO `BolaSorteada`.

AUD-370 identificou a rotina `SortearTodasBolas`, que inicializa e embaralha em memória os valores `1..90`; portanto, não se deve substituir essa cadeia por uma seleção aleatória independente a cada jogada nem por incremento autônomo do número da bola. O RNG VB6 usado no embaralhamento ainda requer reconciliação exata.

## 6. Consequências para C# e Python

- Adicionar ao modelo de estado uma representação explícita de `QtBolaSorteada` separada de `NBolaAtual`.
- Preservar a operação de incremento de 16 bits e testar overflow/limites conforme a compatibilidade VB6.
- Modelar a coleção como vetor de 90 strings, conforme AUD-370, mantendo a distinção entre o membro/descriptor `+0x84` e o ponteiro de dados lido em `+0x90`; não presumir que seja uma lista de bytes.
- Não gerar uma nova escolha aleatória por jogada; reproduzir o vetor previamente embaralhado e seu contador. A equivalência exata do RNG VB6 continua pendente.
- Continuar passando ao repositório o valor já resolvido de `NBolaAtual`, preservando o contrato de `dbo.sp_SORTEIO`.
- Manter as chamadas indiretas nos slots `+0x40`, `+0x54` e `+0x7B4` sem nomes de negócio até surgir evidência de interface.

## 7. Limites e segurança

A análise é estática e baseada no fonte desassemblado. Não houve execução de `Sorteio.exe`, registro/carregamento de OCX/ActiveX, conexão a banco, chamada de stored procedure ou DML. Nenhuma alteração foi feita em `main`; os artefatos são publicados apenas na branch de auditoria.
