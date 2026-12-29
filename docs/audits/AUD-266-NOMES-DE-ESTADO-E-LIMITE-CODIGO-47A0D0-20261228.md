# AUD-266 — Nomes de estado e limite entre dados e código em 0047A0D0

Data: 2026-12-28  
Repositório: `alexoaraujo/sorteio`  
Branch: `docs/aud-242-form-descriptor-20261228`  
Binário: `Sorteio/Sorteio.exe`, ref `main`, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Escopo

Continuação da AUD-265. Foram examinados os alvos de nomes em `00479FF0`, `0047A004`, `0047A01C`, `0047A04C`, `0047A058`, `0047A05C`, `0047A068` e `0047A090`, bem como os bytes próximos a `0047A0D0`. A análise permanece estática e limitada aos bytes do arquivo.

## 2. Cadeias nominais verificadas

Os destinos contêm as seguintes cadeias ANSI terminadas em zero:

| VA | Cadeia |
|---|---|
| 00479FF0 | `Fl_AguardandoInicio` |
| 0047A004 | `Fl_RodadaEmAndamento` |
| 0047A01C | `Fl_SorteioEmAndamento` |
| 0047A034 | `pID_Rodada` |
| 0047A04C | `Fl_Cancelou` |
| 0047A058 | `Dt` |
| 0047A05C | `Cd_Rodada` |
| 0047A068 | `ID_Programacao` |
| 0047A090 | `Tentativa` |
| 0047A0B4 | `data` |

Os nomes `Fl_AguardandoInicio`, `Fl_RodadaEmAndamento` e `Fl_SorteioEmAndamento` são claramente identificadores nominais relacionados a estados/flags pelo próprio prefixo e conteúdo textual. Isso é uma classificação lexical, não prova de que estejam ativos ou de como são atualizados. `pID_Rodada`, `Cd_Rodada`, `ID_Programacao` e `Tentativa` são identificadores nominais; não se infere tipo ou correspondência com coluna de banco.

## 3. Cadeia de referências com os registros

As referências reversas confirmam:

- `004797FC` → `00479FF0` (`Fl_AguardandoInicio`);
- `004797E0` → `0047A004` (`Fl_RodadaEmAndamento`);
- `004797C4` → `0047A01C` (`Fl_SorteioEmAndamento`);
- `0047978C` → `0047A04C` (`Fl_Cancelou`);
- `004797A8` → `0047A058` (`Dt`);
- `00479834` → `0047A05C` (`Cd_Rodada`);
- `00479850` → `0047A068` (`ID_Programacao`);
- `00479818` → `0047A090` (`Tentativa`).

Esses vínculos demonstram que os registros da região `0047978C–00479850` apontam para os nomes. Não provam se os registros descrevem controles, campos, propriedades, bindings, variáveis ou outra classe de metadados.

## 4. Dados intercalados à região nominal

Depois de `ID_Programacao` (`0047A068`) aparecem DWORDs alinhados com os valores `0041CA74`, `004DCC20` e `00418808`. Depois de `Tentativa` (`0047A090`) aparecem `00418808`, `00422BF8`, `004DCC28` e `00422C10`, antes da cadeia `data` em `0047A0B4`.

Isso confirma que a região é mista: strings ANSI, alinhamento/terminadores e DWORDs que parecem ponteiros para dentro da imagem. Não é correto interpretar todos os bytes após uma string como texto contíguo.

## 5. Limite entre dados e código

A sequência em `0047A0C0) contém bytes de preenchimento `E9 E9 E9 E9` e `CC CC CC CC CC CC CC CC`. Em `0047A0D0` começam os bytes:

```asm
0047A0D0  55                push ebp
0047A0D1  8B EC             mov ebp, esp
0047A0D3  83 EC 18          sub esp, 18h
0047A0D6  68 96 C6 40 00    push 0040C696
0047A0DB  64 A1 00 00 00 00 mov eax, fs:[0]
0047A0E1  50                push eax
0047A0E2  64 89 25 00 00 00 00 mov fs:[0], esp
```

A sequência é compatível com prólogo x86 e instalação de frame de tratamento de exceção. O padrão fornece evidência de que `0047A0D0` é início de código, enquanto os nomes e ponteiros anteriores pertencem à região de dados. Não se atribui nome de rotina a esse entrypoint nem se estabelece relação funcional com os registros sem desassemblagem integral e correlação adicional.

## 6. Conclusões

1. Foram confirmadas dez cadeias nominais, incluindo três nomes com prefixo `Fl_` que lexicalmente sugerem flags/estados.
2. Oito registros possuem referências diretas verificadas para esses nomes.
3. A região nominal contém DWORDs/ponteiros intercalados; não é uma lista plana de strings.
4. `0047A0D0` apresenta prólogo x86 e início de frame SEH, distinguindo código dos dados que o antecedem.
5. Não foi provada associação com controles VB6, eventos, handlers, campos de banco ou semântica de runtime.

## 7. Próxima sequência prioritária

- Desassemblar estaticamente o bloco iniciado em `0047A0D0` com limites de função conservadores e identificar apenas chamadas/operandos cujo contexto esteja completo.
- Seguir os ponteiros `0041CA74`, `004DCC20`, `00418808`, `00422BF8`, `004DCC28` e `00422C10`, sem presumir sua natureza.
- Comparar os nomes `Fl_*` com outras ocorrências exatas no binário e inventário de decompilação.
- Preservar `main` e continuar na branch de auditoria.

## 8. Integridade

Binário de referência: blob Git `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. Análise estática, sem execução dinâmica ou alteração do original.
