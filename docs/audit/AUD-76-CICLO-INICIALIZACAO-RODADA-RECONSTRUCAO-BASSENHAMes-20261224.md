# AUD-76 — CICLO DE INICIALIZAÇÃO DA RODADA E RECUPERAÇÃO DE BAS SENHA MÊS — 2026-12-24

## Escopo e evidência
Leitura estática do staging `D:\\Ghidra_Loto\\_build_validation_20261224\\project`, sem execução do sistema original, sem gravações no banco original e sem alteração de Registro/COM.

Arquivos lidos:
- `frmSorteioRandomico.frm`, rotina `Proc_15_19_4BA3C0`, linhas 2417–2677.
- `qryBINGO.bas`, rotina `Proc_11_8_4A7190`, linhas 785–840.
- `basSenhaMes.bas`, 625 linhas, versão decompilada no staging.
- `strings.txt`, tabela de strings recuperadas.

## 1. Ciclo de inicialização da rodada

A rotina `Proc_15_19_4BA3C0(arg_C, arg_10)` executa as seguintes operações observáveis:

1. Atualiza a interface para “Aguarde... Inicializando rodada”.
2. Quando `global_58` está ativo, lê do registro selecionado:
   - `ID_Programacao` → `global_92`;
   - `Cd_Rodada` → `global_100`;
   - `Dt` → `global_68`, com cópias para `global_76` e `global_80`.
3. Desabilita o controle de data e informa “Inicializando Rodada...”.
4. Chama `Proc_15_21_4BCDF0` e processa eventos.
5. Quando `arg_C = 0`, atualiza o próximo sorteio por `Proc_15_44_4D5EC0`; se o retorno indicar ausência de próximo registro, encerra o fluxo.
6. Quando aplicável, chama `Proc_11_1_4A11E0(global_100)`.
7. Marca `Fl_RodadaEmAndamento = -1` e obtém uma identificação temporal por `Proc_11_15_4AC310`.
8. Obtém `ID_Rodada` do objeto/registro e atualiza os dados correntes.
9. No caminho de inicialização de uma nova rodada, lê:
   - `ID_Rodada` → `global_112`;
   - `Dt_IniRodada` → `global_60`;
   - `Cd_Rodada` → `global_116`;
   - `TipoRodada`, `Vl_Linha` e `Vl_Bingo` → dados de apresentação e execução.
10. Converte o tipo por `Proc_5_2_4872C0`, atualiza os rótulos, sincroniza a seleção do combo, atualiza `lblProxSorteio`, chama `Proc_15_20_4BC830(1)`, inicia venda e prepara o temporizador `tmrIniSorteio`.

O caminho de falha desativa o temporizador e os indicadores de rodada/sorteio, limpa estado de inicialização e restaura os controles de operação. A mensagem apresentada é “Falha na inicialização da rodada.”.

### Contrato confirmado para a reconstrução
- `ID_Programacao`, `Cd_Rodada` e `ID_Rodada` são identificadores distintos e não podem ser colapsados.
- A data/hora `Dt` é dado temporal/visual, não chave de seleção.
- Os estados corrente e próximo devem ser armazenados separadamente.
- Falha parcial de inicialização precisa restaurar o estado da interface e os indicadores de execução.
- A transição para venda/sorteio deve ocorrer somente após a obtenção dos dados da rodada.

A leitura estática não comprova atomicidade transacional de todas as operações chamadas nem resolve a semântica de cada VCall COM.

## 2. Consulta da programação futura

A rotina `Proc_11_8_4A7190` constrói uma consulta equivalente a:

```sql
SELECT TOP 8
  ID_Programacao,
  CONVERT(varchar(10), Data, 103) + ' ' +
    CONVERT(varchar(5), Data, 114) AS Dt,
  TpRodada.Descricao AS TipoRodada,
  Cd_Rodada, Vl_Linha, Vl_Bingo,
  Fl_HabilitarPreVenda, Fl_HabilitarVendaAntecipada,
  Situacao, StProgramacao.Descricao AS DescSituacao
FROM Programacao Prog
LEFT JOIN DescTipoRodada TpRodada
  ON TpRodada.Cd_TipoRodada = TipoRodada
LEFT JOIN DescSituacaoProgramacao StProgramacao
  ON StProgramacao.Cd_SituacaoProgramacao = Situacao
WHERE Data > GETDATE() AND Situacao <> 2
ORDER BY Data
```

Confirmado: oito registros futuros no máximo; situação numérica 2 excluída; junções externas para as descrições. Não foi encontrada nesta cópia a carga de dados de `DescSituacaoProgramacao`; portanto, o significado humano do código 2 continua sem comprovação.

## 3. basSenhaMes — contratos e algoritmo recuperados

A versão analisada contém 625 linhas e sete rotinas principais identificáveis:

| Rotina recuperada | Rótulo interno | Comportamento observável |
|---|---|---|
| `Proc_8_0_489B40` | `SenhaMes` | Monta contexto de senha mensal, consulta `_TabCod` e lê `Cd_Meta`/valor `ULTIMO`; calcula/atualiza referências mensais. |
| `Proc_8_1_48D1E0` | `CRIPTO` | Transformação caractere a caractere por XOR entre entrada e chave; chave padrão identificada como `CCLSW`. |
| `Proc_8_2_48D730` | `PedeSenha` | Exibe `frmSenhaMes`, verifica o resultado e encerra o processo após mais de três tentativas malsucedidas. |
| `Proc_8_3_48DDD0` | `GeraSenhaMetaNEW` | Constrói uma sequência derivada de data/entrada, aplica transformações e monta uma senha de saída. |
| `Proc_8_4_48F4B0` | `StrZero` | Formata um valor com preenchimento à esquerda, usando o caractere global recuperado. |
| `Proc_8_5_48F850` | `Modulo11` | Calcula dígito/verificador com pesos cíclicos e módulo 11; casos de resto 0, 1 ou maior que 9 usam caractere especial global. |
| `Proc_8_6_48FEA0` | `GetIdentKey` | Decodifica pares numéricos da constante `766578846583` em caracteres. |

A rotina principal faz referência à tabela `_TabCod`, à chave `Cd_Meta` e ao campo `ULTIMO`. O código decompilado sugere estado mensal e persistência do último valor por mês/ano; os nomes e a sequência de chamadas são evidência, mas o contrato exato de cada parâmetro ainda exige validação contra as outras variantes e o código de máquina.

### Limites da recuperação
- O arquivo é saída de decompilação, não o módulo VB6 original.
- Os nomes de variáveis locais foram reconstruídos e várias instruções mostram artefatos de descompilação.
- A rotina `GeraSenhaMetaNEW` contém operações aritméticas e indexações parcialmente degradadas; não é seguro reescrevê-la como algoritmo definitivo apenas com esta variante.
- A rotina principal contém operações de acesso a dados COM cujos ProgIDs e alguns membros ainda não foram identificados com segurança.
- Não executar a rotina de senha contra o banco original e não publicar valores secretos/credenciais recuperados.

## 4. Próximos testes necessários

1. Comparar as quatro variantes de `basSenhaMes.bas` por rotina e endereço, preservando o hash de cada fonte.
2. Resolver os argumentos de `SenhaMes`, `GeraSenhaMetaNEW`, `CRIPTO` e `Modulo11` com a variante mais completa e referências cruzadas.
3. Criar testes unitários offline para casos de mês/ano, virada de mês, ano bissexto, entrada inválida, comprimento e dígito verificador; usar apenas vetores sintéticos.
4. Confirmar, em cópia descartável com dados fictícios, o contrato de leitura/escrita de `_TabCod` e `ULTIMO`.
5. Obter as linhas reais de `DescSituacaoProgramacao` apenas de backup/cópia autorizada.
6. Resolver ProgIDs/TypeLibs ADO por evidência de metadados, sem registrar DLLs no host.
7. Integrar o módulo reconstruído somente após equivalência de vetores de teste e revisão do contrato de persistência.

## 5. Estado da sequência

**Concluído nesta auditoria:** rastreamento estático do ciclo de inicialização e leitura da variante de 625 linhas de `basSenhaMes`; contratos de IDs e consulta futura documentados.

**Ainda bloqueado:** prova dinâmica do fluxo; mapeamento integral de VCalls/ProgIDs; dados de situação; equivalência matemática integral de `GeraSenhaMetaNEW`; validação de persistência em banco descartável; build completo do executável devido às dependências Data Environment/ActiveX.

Nenhum banco original, executável original, Registro ou instalação foi alterado nesta sequência.
