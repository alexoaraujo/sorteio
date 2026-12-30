# AUD-660 — Janelas hexadecimais de strings VDD e limites de inferência estrutural (2026-12-30)

## Fonte

- `Sorteio/decompile/Sorteio.vdd`
- Blob: `106a6ccb43e27048530cf7dbfcd9096cf6715b0e`
- Tamanho: 1.382.096 bytes.
- Janelas extraídas por offset absoluto; leitura binária passiva.

## Janelas de evidência

| Offset da string | Bytes imediatamente anteriores (hex) | String ASCII |
|---:|---|---|
| 16.125 | `41 41 46 46 41 7d 14 00` | `frmConfigGeralRodada` |
| 22.352 | `00 05 00 00 00 42 0a 00` | `Vl_Cartela` |
| 279.812 | `00 00 00 00 01 40 00 00 ff ff ff 00 00 42 0d 00` | `Qt_BolaMaxima` |
| 301.980 | `2d 39 37 33 41 35 33 32 33 34 44 43 42 46 42 41 7d 03 00 00 00 14 00` | `cmdOK_Unknown...` |
| 303.796 | `a5 fa d5 09 00 00 32 00` | `004188E8: cmdOK_Click` |
| 327.230 | `de 07 4c 2f 2d 6d c3 d8 7d 59 e8 6c 88 cd 61 87 e7 00 00 00 02 00 1b 00` | `txtVl_Linha_Unknown...` |
| 332.694 | `1a 5c 1b d4 9b d9 18 59 18 57 d2 d9 5e 54 1c 99 5c dc c3 42 8c ff ff ff` | `183F8: frmConfigGeralRodada` |
| 599.326 | `88 1d 1e 1d 15 9b 17 d0 9a 5b 99 db d7 d2 d9 5e 54 1c 99 5c ff ff ff` | `00418510: frmProgramacao` |
| 801.909 | `88 18 db 59 14 1c 9b d9 dc 98 5b 58 51 1a 58 57 d0 db ff ff ff` | `0041857C: frmSorteioRandomico` |

As strings de alguns registros são seguidas por bytes não ASCII e não foram reproduzidas integralmente na coluna de texto.

## Observações

1. O conteúdo imediatamente anterior às strings é heterogêneo: há bytes não imprimíveis, sequências de alta entropia, zeros, valores pequenos e, em alguns casos, pares como `0a 00`, `0d 00`, `14 00` e `1b 00`.
2. Esses pares podem ser compatíveis com comprimentos, contadores, IDs ou outros campos, mas as amostras isoladas não permitem determinar qual interpretação é correta.
3. A região de `frmConfigGeralRodada` contém referências próximas a `Vl_Cartela`; a região de `Qt_BolaMaxima` contém outras strings de campos e eventos.
4. Strings de endereços de código, como `004188E8: cmdOK_Click`, aparecem no VDD em forma textual, mas isso não demonstra que o contêiner seja uma simples cópia de `Sorteio.bas`.
5. A ocorrência de blocos aparentemente binários entre strings legíveis é consistente com um formato misto/serializado, porém não identifica o esquema.

## Hipóteses que permanecem abertas

- Prefixos de tamanho de string;
- tabelas de offsets e referências;
- registros de objetos/controles;
- blocos de código ou metadados do decompilador;
- payloads compactados, cifrados ou codificados.

Nenhuma hipótese foi elevada a conclusão. Em particular, não foi assumido que `0a 00` significa comprimento 10 ou que `14 00` seja comprimento 20: a relação entre prefixo e conteúdo não foi demonstrada para amostras suficientes.

## Próxima validação estrutural

Para aceitar qualquer hipótese de registro, exigir:
1. pelo menos três ocorrências independentes com a mesma estrutura;
2. comprimento calculado que alcance exatamente o fim do campo;
3. coerência entre registros de tamanhos diferentes;
4. validação cruzada com strings conhecidas e limites do arquivo;
5. teste sem escrita sobre o blob original.

## Segurança

Nenhum parser especulativo foi executado sobre o arquivo original; nenhum binário legado foi carregado; nenhuma DLL/OCX/ActiveX/typelib foi carregada; nenhuma alteração Registry; nenhum SQL ou banco; nenhum código-fonte foi alterado; nenhum build ou teste dinâmico alegado.
