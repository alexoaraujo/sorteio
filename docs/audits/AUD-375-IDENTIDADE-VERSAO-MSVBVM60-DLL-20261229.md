# AUD-375 — Identidade das cópias MSVBVM60.DLL disponíveis para análise estática

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Escopo:** identificar a versão do runtime VB6 preservada junto ao material original e distingui-la do runtime instalado no Windows.

## 1. Inventário estático

Foram obtidos tamanho, versão de arquivo/produto e SHA-256 das seguintes cópias:

| Caminho | Tamanho | Versão | SHA-256 |
|---|---:|---|---|
| C:\Windows\SysWOW64\msvbvm60.dll | 1.436.032 | 6.00.9848 | 898288BD3B21D0E7D5F406DF2E0B69A5BBFA4F241BAF29A2CDF8A3CF4D4619F2 |
| D:\PROJETO-AUDITORIA\original\Loto\Decompiler\Sorteio\MSVBVM60.DLL | 1.386.496 | 6.00.9782 | 3EF32E0152CC3FA07C417E6AADF9EAD83A17B5FDEE73799044E1BD7564725D6E |
| D:\PROJETO-AUDITORIA\novo-projeto\decompiler-original\Loto\Sorteio\MSVBVM60.DLL | 1.386.496 | 6.00.9782 | 3EF32E0152CC3FA07C417E6AADF9EAD83A17B5FDEE73799044E1BD7564725D6E |
| D:\PROJETO-AUDITORIA\AUDITORIA\PEOS_SORTEIO\evidencias\cab_extraido\MSVBVM60.DLL | 1.386.496 | 6.00.9782 | 3EF32E0152CC3FA07C417E6AADF9EAD83A17B5FDEE73799044E1BD7564725D6E |

## 2. Conclusões

- As três cópias preservadas com o material do projeto são idênticas entre si por tamanho e SHA-256 e identificam a versão 6.00.9782.
- A cópia instalada em SysWOW64 é versão 6.00.9848, com tamanho e SHA-256 diferentes.
- A versão 6.00.9782 é, portanto, o candidato prioritário para análise estática do comportamento do runtime associado ao pacote legado.
- A presença de uma cópia local não prova qual caminho o Windows efetivamente carregaria em execução. Nenhum processo foi iniciado para resolver isso.
- Não transferir automaticamente conclusões de uma versão de runtime para outra.

## 3. Próxima investigação

Analisar estaticamente a cópia 6.00.9782:
1. validar cabeçalhos PE, arquitetura, importações e exports;
2. localizar o export/ordinal associado a rtcRandomNext e rtcRandomize;
3. mapear os stubs/entrypoints até a implementação interna, quando o código estiver disponível;
4. determinar a transformação do Timer para o estado interno e o algoritmo de geração;
5. confrontar a versão 6.00.9848 apenas como comparação, nunca como substituta silenciosa.

A análise deve permanecer sem execução da DLL, sem carregamento no processo, sem registro e sem chamadas ao runtime.

## 4. Segurança

Somente leitura de metadados e hash de arquivos. MSVBVM60.DLL não foi executada nem carregada. Sorteio.exe não foi executado. Nenhum ActiveX foi registrado, nenhum banco foi conectado e nenhuma stored procedure/DML foi executada. Nenhum arquivo de main foi alterado.
