# Continuidade técnica — SORTEIO / REA

Data: 2026-12-18  
Branch: `decompiler`  
HEAD observado antes deste registro: `15d7b5fd9ebc886c73e3f64955bbdc69d6935e4c`

## Escopo

Engenharia reversa, auditoria técnica, análise de software legado, contratos COM/ActiveX, ADO/SQL Server e reconstrução. Não abrange infraestrutura eleitoral, votação ou apuração.

## 1. AlteraConfig.exe — readback de artefatos

Alvo: `decompiler/utilitários/AlteraConfig.exe`  
SHA-256 do binário: `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`  
Tamanho: 65.536 bytes.

Artefatos Actions recuperados:
- Run [50129726218](https://github.com/alexoaraujo/sorteio/actions/runs/50129726218), disassembly.
- Artefato 17152480828: inventário PE, imports, disassembly Capstone/objdump, grafo e SQLite de recuperação.
- Artefato 17151024123: pseudocódigo Ghidra.
- Artefato 17152410969: contratos/imports PE.

Resultados verificados:
- 24 funções inventariadas; 5 funções com pseudocódigo exportado (5/24 = 20,83% de cobertura de pseudocódigo).
- 116 imports e 5 recursos PE.
- 18.779 instruções no inventário Capstone.
- Pseudocódigo candidato em RVAs 0x71F0, 0x8BA0, 0x1D68, 0xCE80 e 0xD5C0.
- O fluxo VB6 usa SaveSetting/GetSetting para persistir parâmetros de conexão; a análise deste executável não prova abertura direta de conexão SQL Server.
- A reconstrução existente em `decompiler/33_ALTERACONFIG/reconstruido/` e os relatórios REV32 permanecem como referência; não foram sobrescritos.

Critério: 5/24 mede pseudocódigo nativo exportado, não fonte VB6 recuperado. O Marco 06 continua BLOCKED para compilação/runtime/equivalência por ausência de compilador VB6 licenciado e VM isolada verificados.

## 2. VideoBingo.dll — readback de artefatos

Alvo: `decompiler/utilitários/VideoBingo.dll`  
SHA-256: `741ff9d6247b87ced999b6730138b294e3585c69029d1c113ac00c4e619f2afd`  
Tamanho: 430.080 bytes; PE32 x86.

Artefatos Actions recuperados:
- Run [50160459190](https://github.com/alexoaraujo/sorteio/actions/runs/50160459190), execução Ghidra/REA concluída.
- Artefato 17166481078: cópia imutável do alvo, pseudocódigos, índice, journal e seis dossiers de fluxo.
- Run [50162057018](https://github.com/alexoaraujo/sorteio/actions/runs/50162057018) falhou no preflight “Preserve target identity”; as etapas de análise foram ignoradas. Não invalida a execução bem-sucedida anterior.

Resultados:
- 328 funções inventariadas; 215 pseudocódigos escritos; 113 externas/sem corpo exportável; 0 falhas de descompilação registradas no relatório anterior.
- Cobertura de pseudocódigo: 215/328 = 65,55%; não equivale a recuperação de fonte VB6.
- 887 strings e 6 segmentos observados.
- Quatro exports COM: DllGetClassObject, DllCanUnloadNow, DllRegisterServer e DllUnregisterServer; os corpos observados encaminham para ordinais do runtime MSVBVM60.
- O relatório pré-existente `decompiler/analysis/VideoBingo-REA-Analysis.md` documenta a Type Library MSFT (13.148 bytes), interfaces e parâmetros, além dos seis dossiers ampliados sem truncamento de value-flow do run 50156872365.
- A análise confirma SQLOLEDB, ConnectionString, consultas a Jogador, SessaoJogo, Maquina e TransFinan, além de procedures de sessão e transação financeira.
- Em 0x110348F0 foi recuperado o uso de `sp_InsereTransFinan`, com parâmetros Cd_Transacao (ReturnValue), Cd_Jogador, Valor, Cd_CanalGerador e Cd_Usuario; a mesma rotina monta SELECT com LEFT JOIN entre TransFinan, CadConta e Jogador.
- Em 0x11016CD0 foi identificada consulta parametrizada de Jogador por Apelido e por Cd_Jogador.
- Não foi encontrado corpo T-SQL das procedures no artefato da DLL.

Referência detalhada: `decompiler/analysis/VideoBingo-REA-Analysis.md`. O binário original não foi modificado.

## 3. Próximo componente — Sorteio.exe

O checkpoint existente foi recuperado; não reiniciar o inventário nem reextrair fontes históricas.

Estado documentado:
- SHA-256 de referência do executável: `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.
- 142 rotinas mapeadas; 132 com cobertura estrutural; 10 rastreadas sem tradução.
- 34 comandos DSX e 79 parâmetros inventariados.
- 15 call sites DSX corroborados em 6 procedimentos, com 9 IDs de comando distintos.
- 23 comandos DSX permanecem inconclusivos por falta de receptor/fluxo de chamada corroborado.
- 1.470 verificações VB6 planejadas, 0 executadas; equivalência certificada: 0.
- Dois MethodLinks pendentes.
- 23 DSX P0 continuam pendentes; ver `decompiler/15_SORTEIO_EXE/00_INVENTARIO/PROGRESSO_RECONSTRUCAO.csv` e `decompiler/15_SORTEIO_EXE/02_CODIGO/DATAENVIRONMENT/REVISAO_DSX_COMPLETO.md`.

Readback focal:
- O DSX `sp_NovaRodada` tem DISPID `0x000003F3`, sem recordset declarado, com RETURN_VALUE e dois parâmetros de entrada `Dt_IniRodada` e `Dt_IniSorteio`.
- Existe também um binder manual em VA `0x004A11E0` que define CommandText `sp_NovaRodada` e cria `Cd_Rodada` e `Dt_IniSorteio`. Não equiparar automaticamente esse binder ao objeto DSX DISPID 0x3F3: o catálogo de calls corroboradas não registra call site para 0x3F3.
- O próximo trabalho deve provar separadamente a identidade do objeto/receptor DSX, os call sites e o relacionamento (ou ausência de relacionamento) com o binder manual. Preservar os 23 estados inconclusivos até surgir evidência direta.
- Para `sp_BolaSorteada`, o catálogo registra DISPID `0x3F9` e parâmetros RETURN_VALUE, Id_Rodada, @BolaSorteada e Cancelar; a chamada no executável continua não corroborada.

## Integridade e limites

- Os quatro ZIPs Actions usados nesta recuperação foram baixados e seus SHA-256 calculados localmente; os binários extraídos foram analisados em cópias temporárias.
- Nenhum binário original foi sobrescrito.
- Nenhuma conexão com banco real foi aberta; nenhum SQL foi executado; nenhum dado foi alterado.
- A recuperação estática não comprova comportamento dinâmico, semântica integral, nem equivalência compilável.
- Próxima prioridade: rastrear os 23 comandos DSX P0 por identidade do objeto, fluxo de dados e receptor COM, sem repetir os 15 call sites já corroborados.
