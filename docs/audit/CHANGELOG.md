[object Object]

## 2026-12-12 — Evidência H: estado interno e inventário SQL

- Proc_15_48_4D7D70 mapeia propriedades Fl_AguardandoInicio, Fl_RodadaEmAndamento, Fl_SorteioEmAndamento, Dt_IniProxSorteio, matBolasSorteadas, QtBolaSorteada, NBolaAtual, qryAtu_DtHrSorteio e sp_Creditos.
- Flags de tipo descompiladas: matBolasSorteadas &H6008, QtBolaSorteada &H4002, NBolaAtual &H4008, objetos ADO &H4009. A interpretação VARTYPE é provisória.
- Proc_15_39_4D1A90 contém apenas o rótulo de erro SortearBolaOLD e saída; Proc_15_44_4D5EC0 manipula o rótulo lblProxSorteio, não comprovando geração da bola.
- Call site de Proc_15_20 em Proc_15_19 (linha 17.433) recuperado; argumentos descompilados preservados, sem interpretação semântica.
- Inventário ampliado para 62 objetos SQL nomeados em SQL-OBJECTS.csv, incluindo rsqry, rssp, rs, qry e sp_*.
- Atualizados SORTEIO-ALGORITHM.md, SQL-SCHEMAS.md, PEOS-MATRIX.md, EVIDENCE-REGISTER.csv, README.md e NEXT-STEPS.md.


## 2026-12-12 — Evidência I: ambiguidade de argumentos do descompilador

- Sorteio.bas apresenta Randomize(10) e Rnd(10) na Proc_15_20.
- Gerencial.bas apresenta Date(8) em código descompilado, embora Date seja intrinsic VB6 sem argumento.
- Portanto, argumentos numéricos exibidos pelo descompilador podem ser artefatos/metadata da chamada; não se declara semente fixa 10.
- Semente, inicialização PRNG e determinismo continuam pendentes de confirmação em assembly/metadata.
- Atualizados SORTEIO-ALGORITHM.md, PEOS-MATRIX.md e EVIDENCE-REGISTER.csv.
