# P0 — revisão residual de receptores
Fonte fixada: CFG run 49344050047, artifact 16786096518. 234/250 sites +14h alcançados, 7/32 controles por entrada de função, 32/32 ancorados.

## Achados estáticos (objdump sobre bytes originais)
- 660516EB: conversor código interno -> HRESULT. 7 -> 8007000E, -1 -> 80004005, demais OR 800A0000. Não é produtor de objeto. 660851EF chama 66074B39 e converte erro não nulo.
- 66084BEE: 66084C09 chama 6609871E(obj, &tmp); em sucesso 66084C19 grava tmp em obj+D0h, marca +70h bit 80h, atualiza +E8h/+E9h, chama 66084CA3. RET 4.
- 6609871E: HeapAlloc 660010D0, FC h bytes, flags 8. Limpa *arg2, grava heap no prefixo, ajusta +4, chama 66096912 em 6609874F. Em sucesso grava arg1 em [obj+E4h] em 6609875A, publica *arg2 em 66098760, retorna 1. Falha retorna 0. RET 8. Ownership não provado.
- 66084CA3: altera flags +24h/+26h conforme arg2.
- 66033098 e 66074B39: prefixos, não corpos completos.
- 66085131: referências brutas ao endereço em 6610DCCC e 6610DD0C; nenhuma ocorrência E8 rel32 na seção examinada. Não prova ausência de dispatch indireto.

Automação: revalida bytes, registra os 250 sites com contexto linear quando disponível, busca origem local em tabela indexada 6601A2C0 e +14h, distingue ancoragem de alcance CFG; reexecuta controles por entradas candidatas com janela de 8192 bytes e 10000 passos; discrimina valores das sete observações de descritores e preserva três contextos IStream. Não usa proximidade como prova. Novo checkpoint após CI. Preserva binários originais e histórico. 23 DSX continuam pendentes.
