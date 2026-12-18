# AUD-17 — SQLOLEDB: GRAFO DE CHAMADAS DO RECONCILIADOR E CICLO DOS BITMAPS

Data: 18/12/2026  
Branch: `decompiler`  
HEAD-base: `5bebe55660706e01e13f7d7ff7099b7cb8609227`  
Artefato: workflow `50333321646`, artifact `17243537458`  
DLL SHA-256: `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`

## 1. Escopo e método

Reextração do artifact original e conferência de SHA-256 do ZIP e da DLL. Corpus de pseudocódigo Ghidra 12.2: 1.815 funções no índice. Foram pesquisadas referências textuais aos símbolos e examinados os corpos dos chamadores encontrados.

O pseudocódigo é saída reconstruída do Ghidra, não fonte original. Nenhuma execução da DLL, ativação COM, alteração do Registro ou conexão SQL foi realizada.

## 2. Grafo confirmado

`FUN_75371dbf` é o chamador direto identificado de `FUN_75371f92`. O reconciliador `FUN_75371dbf`, por sua vez, é chamado em nove pontos do corpus:

| Chamador | Objeto/uso visível |
|---|---|
| `FUN_753b44b3` | Chama com parâmetro final 1; trata resultados especiais e verifica descritores com GUID `DAT_753d83f8`. |
| `FUN_753afe5a` | Constrói descritor sintético contendo o sentinela `DAT_753d8770` e chama para um grupo. |
| `FUN_753a77e8` | Chama com parâmetro final 0; trata estados e GUIDs especiais de metadados. |
| `FUN_7537f92e` | Chama sobre subobjeto em `param_1+4+0x74`; pode filtrar descritores GUID antes da reconciliação. |
| `FUN_753cbedb` | Encapsula a chamada e normaliza dois resultados especiais após validar estados dos itens. |
| `FUN_753a8729` | Constrói descritor local a partir de outro objeto e reconcilia um grupo. |
| `FUN_753a6c7e` | Chama sobre subobjeto em `param_1+4+0x10c`; verifica contexto de operação e reporta falhas. |
| `FUN_753c2134` | Chama sobre subobjeto em `param_1+4+0x84`; examina estados dos descritores e produz resultado agregado. |
| `FUN_7537dbcf` | Chama sobre subobjeto em `param_1+0x43); integra o resultado a fluxo de preparação de consulta. |

A contagem refere-se a nove funções chamadoras distintas, não necessariamente a nove interfaces públicas. Os nomes `FUN_...` são identificadores automáticos do Ghidra.

## 3. Interpretação de parâmetros e resultados

O quarto argumento de `FUN_75371dbf` altera caminhos de comparação: há chamadas com valor 0 e uma chamada com valor 1 (`FUN_753b44b3`). Não é seguro atribuir a esse argumento um nome público sem examinar todos os caminhos de chamada e seus contratos.

Os chamadores tratam explicitamente os resultados `0x80040e21`, `0x40eda` e `0x800000b9` em contextos diferentes. Alguns caminhos validam os estados gravados nos descritores antes de converter um retorno em `0x40eda` ou erro. Portanto, não se deve interpretar um único desses valores isoladamente como sucesso ou falha universal.

## 4. Ciclo dos bitmaps: evidência direta

### 4.1 Região `this+0x24`

`FUN_753cbde5(this,row,bit)` calcula o endereço do DWORD:

`this+0x24 + (this+0x20 * row * 4) + ((bit >> 5) * 4)`

e limpa o bit `bit & 31`.

A única chamada direta localizada no corpus é de `FUN_753cbdbf(this,reset)`. Essa rotina primeiro chama `FUN_7537178d(this,NULL)` e, se `reset != 0`, chama `FUN_753cbde5(this,0,0)`. Assim, está confirmado que o caminho de reset pode limpar o bit zero da primeira linha.

### 4.2 Região `this+0x28`

`FUN_75371a97(this)` zera a região apontada por `this+0x28`, com tamanho `this+0x20 * this[1] * 4`.

`FUN_7537178d` aloca duas regiões, `this+0x24` e `this+0x28`, com o mesmo tamanho calculado. No caminho de cópia, copia bytes da região `source+0x24` para destino `this+0x24`; em seguida chama `FUN_75371a97`, que zera `this+0x28`. No caminho de inicialização, também chama `FUN_75371a97` após a alocação.

### 4.3 Limite da conclusão

Está confirmado que as duas regiões têm alocação de mesmo tamanho, mas operações diferentes observadas:
- `+0x24`: cópia de estado de origem e limpeza pontual de bit;
- `+0x28`: zeragem integral durante inicialização/cópia.

Não foi localizado, por busca direta do símbolo, um leitor da região `+0x28`; tampouco está provado que a região `+0x24` seja consultada somente por `FUN_753cbde5`. A ausência de referência textual direta não prova ausência de acesso indireto ou acesso por aritmética inline.

## 5. Contrato de registro stride 0x28 — limites

`FUN_75371f92` localiza registro por grupo/ID e escreve campos no registro stride `0x28`. O fluxo documentado em AUD-16 continua válido quanto à localização e às operações explícitas de lista/VARIANT.

A análise atual não resolveu as implementações concretas dos métodos virtuais chamados por offsets `+0x08`, `+0x0c`, `+0x10`, `+0x18) e `+0x1c` de objetos distintos. Esses offsets não podem ser tratados como uma única vtable sem prova de identidade de classe e de layout.

## 6. Matriz de confiança

| Conclusão | Confiança | Base |
|---|---|---|
| Um chamador direto identificado de `FUN_75371f92` | Alta | Referência no corpo de `FUN_75371dbf` e varredura do corpus |
| Nove funções chamam `FUN_75371dbf` | Alta | Busca de referência em 1.815 pseudocódigos |
| `FUN_753cbdbf` pode limpar o bit zero da primeira linha | Alta | Chamada direta a `FUN_753cbde5(this,0,0)` sob condição |
| `+0x28` é zerado integralmente em inicialização/cópia | Alta | `FUN_75371a97` e seus chamadores |
| `+0x24` e `+0x28` têm funções diferentes | Alta para operações observadas | Código de alocação/cópia/limpeza |
| Significado de negócio dos bits | Pendente | Não há consumidor semântico conclusivo |
| Implementações concretas dos cinco slots virtuais | Pendente | Resolução de classe/vtable ainda não concluída |

## 7. Próximo marco — REV32-BQ-R14

1. Resolver as vtables concretas e seus alvos nos objetos usados pelo reconciliador.
2. Mapear todos os acessos inline às regiões `+0x24` e `+0x28`, incluindo leituras por aritmética de ponteiros.
3. Identificar a classe e o layout do objeto-base que contém o reconciliador.
4. Mapear o contrato de entrada dos nove chamadores e as condições para os retornos especiais.
5. Só então correlacionar os IDs de grupo com nomes de propriedades/documentação externa.

## 8. Preservação e integridade

- ZIP: 2.853.953 bytes; SHA-256 `154d473f997e500720b95be2446be79d413af60aae5c92cb256afc1ee38b9a8a`.
- DLL: 545.040 bytes; SHA-256 `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`.
- Nenhum binário ou checkpoint foi alterado.
- Alterações desta etapa limitadas à documentação de auditoria.
