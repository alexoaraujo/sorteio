# AUD-966 — Separação entre o UPDATE direto de frmConfigGeralRodada e os comandos DSX de configuração

Data: 2027-01-02
Branch: `reconstruction/vb6-source-parser-20261230`
Base: AUD-964/AUD-965; `Sorteio/Sorteio.exe` SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`
Escopo: análise estática, sem execução de SQL/COM/aplicação.

## 1. Caminho efetivamente observado no handler

O listing recuperado de `frmConfigGeralRodada.cmdAtualizar_UnknownEvent_9`, entrada VA `0047BCB0`, mostra:

- O BSTR do comando começa com `UPDATE Rodada_Config SET Vl_Cartela =` (literal VA `00419374`).
- Fragmentos concatenados identificam 13 atribuições: `Vl_Cartela`, `Vl_Serie`, `Vl_Linha`, `Vl_Bingo`, `Vl_Acumulado`, `Vl_SuperBingo`, `Qt_BolaMaxima`, `TipoSerie`, `Qt_CartJogador`, `Fl_ValorPremioFixo`, `TipoRodada`, `Fl_HabilitarPreVenda` e `Dt_ProxTurno`.
- `Dt_ProxTurno` tem ramos estáticos distintos: `NULL` ou texto data/hora (`dd/mm/yyyy` e `hh:mm:ss`).
- O BSTR global/intermediário em `004DC094` é passado ao `Connection15.Execute` em `0047CC08`, slot `+0x40`, com confirmação HRESULT em `0047CC31`. O receiver/interface e a semântica do método são documentados na auditoria binária AUD-313.
- O trecho não mostra `Command15.Parameters` nem o uso de um Command DSX; é SQL construído dinamicamente por concatenação e enviado a `Connection.Execute`.
- Não há `WHERE` literal recuperado nesse UPDATE. Não concluir que a tabela é singleton nem que todas as linhas são necessariamente afetadas; o escopo de linhas permanece aberto.

## 2. Crosswalk com os quatro comandos DSX AUD-964/965

| CommDispId | Comando DSX | Tabela/colunas DSX | Relação com handler `cmdAtualizar` |
|---|---|---|---|
| `0x4E8` | `qryAtuConfigGeralRodada` | `Rodada_Config`; 11 placeholders para `Vl_Cartela` ... `TipoRodada` | Mesma tabela e 11 campos em comum, mas o handler concatena 13 atribuições, incluindo `Fl_HabilitarPreVenda` e `Dt_ProxTurno`. Nenhum callsite DSX corroborado; não afirmar que o handler invoca este Command. |
| `0x556` | `qryAtuConfigRodada` | `Rodadas`; 12 SET fields + `ID_Rodada` no WHERE (13 parâmetros) | Tabela e assinatura SQL distintas do UPDATE do handler. |
| `0x46D` | `qryAtuConfigRodadRES` | `Rodadas`; 9 SET fields + `ID_Rodada` no WHERE (10 parâmetros) | Tabela e assinatura SQL distintas do UPDATE do handler. |
| `0x4E6` | `qryAtuConfigGeralPreVenda` | `PreVenda_Config`; 9 SET fields, sem WHERE no SQL extraído | Tabela e assinatura SQL distintas do UPDATE do handler. |

A coincidência parcial de tabela e de 11 nomes de coluna entre `cmdAtualizar` e `qryAtuConfigGeralRodada` é evidência de sobreposição funcional/estrutural, não evidência de identidade de caminho de execução. O handler estático já possui um caminho `Connection.Execute` independente. A tabela DSX contém comando separado, mas nenhum callsite nativo foi atribuído a ele no corpus atual.

## 3. Estado do binder/callsite

- `DSX_INDIRETAS_BINDERS.csv` tem cinco correlações indiretas (`0x478`, `0x3F3`, `0x46F`, dois `0x57A`), nenhuma correspondente aos CommDispIds `0x4E8` ou `0x556`; `0x46D` e `0x4E6` também não aparecem.
- `DSX_COMANDOS_XREF_CANDIDATOS.csv` classifica os registros das quatro consultas de configuração como ocorrências textuais, sem chamada designer/native verificada.
- Os IDs/endereços de texto (`0x4E8` -> string `0042A7A9`, `0x556` -> `0042B6F1`, `0x4E6` -> `0042A3BB`) são localização de metadados SQL, não VAs de callsite.
- O caminho de `cmdAtualizar` não deve ser usado como callsite substituto para os comandos DSX.

## 4. Próximas perguntas técnicas

1. Encontrar quem instancia/usa os comandos DSX `0x4E8`, `0x556`, `0x46D` e `0x4E6`, especialmente por designer/event sink ou dispatch indireto.
2. Rastrear os produtores dos 13 valores do handler e o receiver global de conexão, sem converter candidatos de form accessor em nomes de propriedades não confirmados.
3. Resolver o escopo real do UPDATE `Rodada_Config` usando DDL/snapshot de origem confiável e evidência do SQL final; não executar DML.
4. Comparar outros handlers/formulários de configuração para identificar se os comandos DSX servem a uma variante ou caminho distinto.

## 5. Limitações e segurança

O listing `frmConfigGeralRodada.frm` no working tree é um artefato não rastreado e foi apenas lido; não foi adicionado ao commit. As conclusões acima são sustentadas pelo listing e por AUD-313/AUD-464, mais os CSVs DSX da branch `origin/decompiler`. O projeto não foi executado; não houve ativação COM, acesso ao banco, execução SQL/DML, registro de OCX, alteração de arquivos não rastreados ou modificação do executável.
