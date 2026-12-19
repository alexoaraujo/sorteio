# AC-R49 — readback do workflow Ghidra corrigido

Data: 2026-12-19
Branch: decompiler
Commit analisado: 5606da89e974b6cc6904a96c8f33dbd5ed73951c
Workflow run: https://github.com/alexoaraujo/sorteio/actions/runs/50459360655
Job: 155695111384
Conclusão observada no GitHub: success

## Identidade e preservação

- Executável: decompiler/utilitários/AlteraConfig.exe
- SHA-256 do PE analisado: 1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1
- PE32 x86, ImageBase 0x400000
- Artefato: rea-alteraconfig-ghidra-50459360655-1
- Artifact ID: 17297544979
- Tamanho: 971803 bytes
- SHA-256 do ZIP: 28c984b4cb07d5773d59adca90deff6c8f49e48868c312e6c700cebeca88a348

O workflow executou análise estática Ghidra. O executável não foi executado nem modificado.

## Readback

- target-references.tsv: 149 linhas incluindo cabeçalho (148 registros exportados).
- pointer-hits.tsv: 145 linhas incluindo cabeçalho (144 registros exportados).
- Os grupos de referências para 00401D50, 00401D56 e 00401D5C são compatíveis com os stubs IUnknown importados:
  - 00401D50: 35 referências;
  - 00401D56: 35 referências;
  - 00401D5C: 35 referências.
- 00402D80: 26 referências diretas e 27 células candidatas em pointer-hits.
- 00402E00: 1 referência direta e 3 células candidatas.
- 0040E008: 2 referências diretas.
- 0040E038: 1 referência direta em 0040B589.

A referência 0040B589 prepara ECX com 0040E038 e a chamada em 0040B58E resolve para MSVBVM60.DLL::__vbaVarMove. Isso confirma o ponto de publicação/movimentação do Variant, não seu consumidor.

## Limitação do disassembly exportado

descriptor-disassembly.tsv contém apenas o cabeçalho. O script tentou obter instruções nos endereços de descritores, que podem apontar para dados. A ausência de linhas não prova ausência de código nem descreve o layout dos descritores.

O resultado de pointer-hits também é apenas uma lista de células contendo valores-alvo; sem classificar a propriedade da célula, o tipo de bloco e o uso pelo registro consumidor, não se deve atribuir identidade de controle ou evento.

## Estado AC-R49

CONCLUÍDO quanto à execução corrigida do workflow e à exportação dos xrefs/candidatos de ponteiro.
PARCIAL quanto à resolução semântica dos descritores 00402D80/00402E00 e de sua raiz de registro.
PENDENTE quanto ao consumidor indireto de 0040E038.

## Próximos passos

1. Corrigir o readback dos descritores para exportar bytes brutos, DWORDs por offset, bloco proprietário, referências às células e referências de cada valor; não tentar desassemblar dados como instruções.
2. Resolver 00402D80 e 00402E00 até a rotina/tabela de registro, sem inferir identidade por proximidade.
3. Continuar REV32-AD: ligar os seis campos aux+0x18 não nulos aos descritores/tabelas de EVENT_SINK do runtime.
4. Separar o caminho IPropertyNotifySink de qualquer conexão de eventos Click.
5. Manter pendentes os cookies individuais, Advise/Unadvise e sequência AddRef/Release dos 35 controles.
6. Continuar a busca por aliases/leitores indiretos de 0040E038.

## Segurança e limites

- Nenhuma execução de AlteraConfig.exe.
- Nenhuma ativação COM ou alteração do Registro.
- Nenhuma conexão SQL/ODBC.
- Nenhuma alteração do binário original.
- Equivalência semântica não certificada.
