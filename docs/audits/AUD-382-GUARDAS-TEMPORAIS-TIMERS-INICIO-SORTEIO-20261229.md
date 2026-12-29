# AUD-382 — Guardas temporais dos timers de início e sorteio

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Fonte:** `original/Loto/Decompiler/Sorteio/frmSorteioRandomico.frm`  
**Procedures:** `tmrIniSorteio_Timer` (VA `0x004B8C80`), `tmrSorteio_Timer` (VA `0x004B9E10`)  
**Método:** análise estática do código desassemblado, sem execução do programa.

## 1. tmrIniSorteio_Timer — guarda e cálculo de tempo

### Guarda de ativação

- `0x004B8D74–0x004B8D84`: lê o campo de 16 bits em `[arg_8+0x36]`; se zero, salta para o caminho de saída/erro `0x004B9B6B`. O significado simbólico do campo não é atribuído nesta auditoria.
- `0x004B8D8B–0x004B8DD6`: prepara uma chamada `rtcDateDiff` com unidade textual `"s"`, usando um descritor para o valor temporal em `arg_8+0x44` e o valor global em `0x004DC284`.
- `0x004B8DF3–0x004B8E24`: converte o resultado de segundos em quociente e resto por 60, gravando dois resultados de 16 bits em locais temporários.
- `0x004B8E28–0x004B8EE2`: formata os componentes em texto com separador `":"`; não atribuir significado de UI além da composição temporal observada.

### Comparação de proximidade temporal

- `0x004B8F20–0x004B8F6A`: repete `rtcDateDiff("s")` entre o valor em `arg_8+0x44` e os globais `0x004DC284/0x004DC288`.
- `0x004B8F74–0x004B8FA8`: compara o Variant resultante com o literal numérico 2 por `__vbaVarTstLt`. O ramo verdadeiro prossegue em `0x004B8FAE`; o ramo falso vai a `0x004B9946`.
- `0x004B8FB5–0x004B8FD0`: lê o campo 16-bit em `[arg_8+0x3A]`; se não zero, grava zero nesse mesmo campo.
- `0x004B8FD7–0x004B8FE9`: copia os DWORDs de `+0x44/+0x48` para `+0x4C/+0x50`.
- `0x004B8FF0–0x004B902A`: prepara `rtcDateAdd` com unidade `"s"` e valor double `30.0` (`0x403E0000`), depois converte o resultado para Date e grava em `[arg_8+0x44]`.

A sequência demonstra cálculo de diferença em segundos, comparação com limiar 2 e uma operação separada de adição de 30 segundos. Não prova, isoladamente, a regra de agendamento de negócio nem o nome dos campos.

### Saídas observadas

- `0x004B9ADD–0x004B9AE9`: passa o endereço `arg_8+0x70` a `0x004AB930`. AUD-383 identifica o comando ADO como `sp_AtuTempoRodada`, CommandType=4 (`adCmdStoredProc`) e parâmetro único `ID_Rodada`/adInteger/Input/size=4, conforme callsite e inventário `python_qt/ado_inventory.py`; os slots COM ainda não recebem nomes formais.
- O procedimento também executa múltiplas chamadas COM em slots do objeto de formulário; sem typelib/IID não são convertidas em nomes de métodos.

## 2. tmrSorteio_Timer — limite de 90 e caminho de apresentação

- `0x004B9E9A–0x004B9EA5`: compara o contador 16-bit `[arg_8+0x9C]` com `0x5A` (90).
- Se contador for menor que 90, o fluxo segue para `0x004BA008`.
- Se contador for igual ou maior que 90, segue pelo caminho `0x004B9EAB`; nesse ramo, `0x004B9F34–0x004B9F3D` zera o campo 16-bit `[arg_8+0x36]`. O código também consulta `[arg_8+0x6C]`, sem atribuir semântica ao campo.
- No ramo com contador menor que 90, `0x004BA02F` prepara a string literal `"Aguarde...Sorteando Bola"` e a passa a uma chamada COM de slot `+0x54` sobre um objeto obtido do formulário (`0x004BA008–0x004BA087`). A sequência seguinte chama outro slot do formulário em `0x004BA0C3) e depois `0x004BA123`; seus membros permanecem sem identificação simbólica.

## 3. Relação com o estado já mapeado

- `+0x9C` é `QtBolaSorteada`, contador 16-bit e limite observado 90 (AUD-369/AUD-370).
- `+0x36`, `+0x3A`, `+0x44`, `+0x48`, `+0x4C`, `+0x50` são offsets acessados pelos timers, mas ainda não têm nomes simbólicos confirmados.
- Os globais `0x004DC284/0x004DC288` são os dois DWORDs lidos como valor temporal global; a sua proveniência completa não é reaberta neste relatório.
- Os fluxos temporais não devem ser simplificados para um timer fixo de 30 segundos sem reconstruir todos os ramos, os contratos COM e a semântica de datas.

## 4. Consequência para C# e Python

Não adicionar ainda um agendador de negócio ou alterar o ritmo do sorteio com base somente nesses fragmentos. A próxima etapa deve recuperar os contratos de `0x004AB930`, dos slots COM usados nos timers e a origem/semântica dos campos temporais. A sequência de 90 bolas e o RNG permanecem componentes isolados; este relatório não autoriza ligar a lógica temporal a SQL ou à interface por suposição.

## 5. Segurança

Análise estática do fonte desassemblado. Não houve execução de `Sorteio.exe`, carregamento/registro de OCX, conexão ao banco ou execução SQL/DML. Nenhuma alteração foi feita em `main`.
