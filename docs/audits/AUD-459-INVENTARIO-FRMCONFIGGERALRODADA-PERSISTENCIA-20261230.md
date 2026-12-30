# AUD-459 — Inventário estático de frmConfigGeralRodada

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`

## Evidência de origem

Arquivo: `Sorteio/decompile/Sorteio.bas`  
Blob: `633dd994a7db6d281533b3d517be53262a5ba8e3`  
Seção `Object: frmConfigGeralRodada`: 1.447 linhas na listagem.

Handlers identificados:
- `Form_Activate` VA `0047D770`
- `txtVl_Linha_UnknownEvent_11` VA `00481000`
- `txtVl_Serie_UnknownEvent_11` VA `00481340`
- `cboTipoRodada_UnknownEvent_10` VA `0047B960`
- `cmdAtualizar_UnknownEvent_9` VA `0047BCB0`
- `cmdFechar_UnknownEvent_9` VA `0047D3E0`
- `txtVl_Cartela_UnknownEvent_11` VA `00480CE0`
- `txtVl_Bingo_UnknownEvent_11` VA `004809A0`
- `txtVl_Acumulado_UnknownEvent_11` VA `00480660`
- `txtVl_SuperBingo_UnknownEvent_11` VA `00481680`

O procedimento de atualização contém montagem textual de instruções com `UPDATE Rodada_Config` e referências aos campos `Vl_Cartela`, `Vl_Serie`, `Vl_Linha`, `Vl_Bingo`, `Vl_Acumulado`, `Vl_SuperBingo` e `Qt_BolaMaxima`. Há também referências a `Qt_CartJogador` e `TipoSerie` nos procedimentos de ativação/handlers.

## Limites de interpretação

1. A listagem é pseudocódigo decompilado; os nomes dos handlers com `UnknownEvent` não provam evento Click/Change/KeyPress original. Alguns blocos contêm strings com nomes de eventos KeyPress, mas isso não recupera o designer nem o contrato de cada controle.
2. A montagem de SQL textual é evidência de implementação histórica, não recomendação para copiar o padrão. Não foi obtido DDL, constraints, schema autorizado, transação ou regras atuais que validem esses campos.
3. Não atribuir tipos, limites, defaults, obrigatoriedade ou semântica aos valores somente com base nos nomes.
4. Não criar CRUD administrativo no C#/Python nem executar os comandos extraídos. O fluxo deve ser reconstruído apenas após confirmação independente do schema e requisitos.

## Atualizações nos projetos

Os READMEs de VB6, C# e Python foram atualizados para registrar o inventário e a decisão de não implementar a tela/SQL administrativo nesta etapa:

- VB6 `reconstruction/sorteio_vb6/README.md`: commit `a7131654f1fa071b84156bb6e17880b0abfdf2ae`, blob `b3220f45d9b89c77a2f15967a201e9c58345eb5c`, 50 linhas.
- C# `reconstruction/sorteio_csharp/README.md`: commit `0c8a6b021da434c748cdb97e6e9b14174b82eee4`, blob `9cc4b278a00ebbf22156ea33f39c5c0ee2c26bef`, 37 linhas.
- Python `reconstruction/sorteio_python/README.md`: commit `021b1edfa7ad93ef4b22137caa37cd811562a45f`, blob `6ee053c6602f233902dcb23468a285f4bfaf006b`, 43 linhas.

## Próximas dependências

- Recuperar `.frm/.frx` original de `frmConfigGeralRodada` e o projeto VB6 original.
- Obter DDL/documentação aprovada do objeto `Rodada_Config` e confirmar permissões/regras de atualização em clone isolado.
- Só então modelar validação e operações de configuração nos três projetos, mantendo a camada de banco responsável pelas regras.

## Segurança e validação

Leitura estática e commits documentais na branch de auditoria. Nenhuma instrução SQL foi executada; nenhuma conexão com banco, build, teste ou execução de binário foi realizada. `main` permanece intacta; nenhum merge.
