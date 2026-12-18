# REV32-AT — argumentos do produtor TLS e contrato de cleanup

**Escopo:** análise estática do disassembly MSVBVM60.DLL preservado em recovery-MSVBVM60-DLL-disassembly.zip.  
**Branch:** decompiler.  
**Preservação:** modPersistencia.bas não foi alterado.

## 1. Callsite direto de 0x660D3F63

A busca integral por chamadas diretas encontrou um único callsite: 0x660D3B7C.

A sequência imediatamente anterior empilha, nesta ordem, ESI, [EBP+0x10] e [EBP-8]. Pela convenção de chamada confirmada pelo callee (ret 0x0C) e pelas gravações em 0x660D3FF1..0x660D4001, os argumentos são:

| Argumento | Origem no caller | Destino no slot | Conclusão |
|---|---|---|---|
| 1 | [EBP-8] | entry+4 | DWORD chave opaca; sem nome semântico confirmado |
| 2 | [EBP+0x10] | entry+0 (WORD) | identificador/índice WORD |
| 3 | ESI | entry+8 | ponteiro para registro alocado antes do call |

O produtor não cria o objeto do terceiro argumento. O bloco já existe quando 0x660D3F63 é chamado.

## 2. Proveniência do objeto em entry+8

No caller, 0x660D3B59 solicita um bloco ao alocador privado 0x6600544A. O tamanho solicitado é calculado a partir do comprimento do buffer temporário, de um argumento WORD assinado e de 0x3C bytes de cabeçalho.

O ponteiro retornado é mantido em ESI e passado como terceiro argumento a 0x660D3F63.

Depois do registro, o caller inicializa o bloco apontado por ESI:

- +0x00: DWORD proveniente de [EBP+0x14];
- +0x04: DWORD obtido anteriormente em [EBP+8];
- +0x08 e +0x0C: zero;
- +0x10: 1;
- +0x18: 0x7FFFFFFF, com ajuste em um ramo;
- +0x1C: zero;
- +0x20: comprimento calculado;
- +0x24, +0x28, +0x2C, +0x30 e +0x34: zero;
- +0x38: cópia do buffer temporário.

Portanto, entry+8 aponta para um registro de tamanho variável que contém cabeçalho e payload iniciado em +0x38. Não há evidência para classificá-lo como objeto COM ou wrapper EVENT_SINK.

## 3. Contrato de 0x660D4B5C

A rotina 0x660D4B5C recebe um registro e parâmetros associados ao payload. O fluxo usa:

- record+4 como chave/identificador passado às rotinas de registro;
- record+0x0C como estado/contador associado ao recurso;
- record+0x1C como flag que indica a existência de associação a desfazer;
- ponteiro para o payload em record+0x38;
- comprimento/posição em record+0x24.

Quando record+0x1C está ativo, chama 0x660D623E para desfazer a associação previamente registrada. Se a remoção não retorna o resultado esperado, consulta 0x660D400B para obter um código de erro. Em seguida chama 0x660D6227 para a operação complementar de remoção/atualização e ajusta record+0x0C conforme o retorno. Se a quantidade removida não corresponde ao parâmetro solicitado, marca record+0x1C = 1 como estado de cleanup incompleto.

Os wrappers são finos e encaminham para rotinas internas distintas:

- 0x660D6227 → 0x660ECB25;
- 0x660D623E → 0x660ECDA0;
- 0x660D6268 → 0x660ECE92.

O disassembly disponível permite afirmar que são operações internas de registro/remoção e liberação de identificador. Não permite, sem abrir e reconstruir as três rotinas finais, atribuir-lhes nomes de API Win32/COM ou afirmar que o recurso é um connection point.

## 4. Callers adicionais de 0x660D4B5C

| Callsite | Contexto observado |
|---|---|
| 0x66020259 | teardown de slots do array TLS; usa record+0x24, record+0x38 e o registro |
| 0x660207B8 | atualização/limpeza de registro cujo tipo em record+0 é 2 ou 8 |
| 0x660C91E9 | operação sobre entrada retornada por 0x6600B240, com dois argumentos adicionais do chamador |
| 0x660E4A05 | limpeza/ajuste de registros dos tipos 2 ou 8 |
| 0x660E4B3A | limpeza de registro dos tipos 2 ou 8 antes de nova operação de registro |

Os callsites em 0x660D4A50 e 0x660D4A6C pertencem ao parser/atualizador de payload interno a 0x660D4A4E; usam a mesma rotina para substituir/realocar regiões do registro. Esses usos corroboram que 0x660D4B5C é um helper de manutenção/desassociação de recurso e buffer, não um destrutor genérico de COM.

## 5. Relação com EVENT_SINK

A comparação não fecha identidade entre as estruturas:

- o array TLS tem slots de 12 bytes;
- entry+8 aponta para o registro variável descrito acima;
- o wrapper EVENT_SINK de 0x660C957F tem 24 bytes e guarda a interface original em +0x10;
- a tabela de dispatch EVENT_SINK usa entradas de 8 bytes;
- o registro TLS variável usa payload a partir de +0x38 e estado próprio em +0x1C.

Não foi encontrado neste caminho o IID privado DF0B3D60-548F-101B-8E65-082B2BD11904, chamada FindConnectionPoint, Advise ou retorno de cookie. Logo, não associar o recurso de 0x660D4B5C aos cookies dos 35 controles nem aos seis callbacks.

## 6. Próximo marco — REV32-AU

1. Desmontar 0x660ECB25, 0x660ECDA0 e 0x660ECE92 para identificar o contrato dos identificadores e o recurso efetivamente registrado.
2. Rastrear a origem de [EBP-8] e [EBP+0x10] no caller 0x660D3B7C, nomeando-os apenas quando os produtores confirmarem a semântica.
3. Comparar os parâmetros e as interfaces usados por esses wrappers com o caminho de conexão do IID EVENT_SINK privado, sem inferir identidade por offsets.
4. Manter pendente a ligação callback → descritor → Advise/cookie → Unadvise até localizar a cadeia específica.

**Conclusão REV32-AT:** o único callsite de 0x660D3F63 foi identificado; os três campos gravados no slot foram ligados aos três argumentos; a origem e o layout mínimo do registro apontado por entry+8 foram reconstruídos. O recurso desfeito por 0x660D4B5C foi delimitado como associação interna de registro/payload, mas sua semântica final depende da análise dos wrappers 0x660ECB25, 0x660ECDA0 e 0x660ECE92. A relação com EVENT_SINK continua não demonstrada.
