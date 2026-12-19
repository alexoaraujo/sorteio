# AC-R50 — readback bruto dos descritores (Ghidra)

Data: 2026-12-19  
Branch: `decompiler`  
Executável: `decompiler/utilitários/AlteraConfig.exe`  
SHA-256 preservado: `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`

## Execução e integridade

- Workflow: [REA AlteraConfig Ghidra](https://github.com/alexoaraujo/sorteio/actions/runs/50461314221)
- Run: `50461314221` — conclusão `success`.
- Job: `155701322230`.
- Artefato: `rea-alteraconfig-ghidra-50461314221-1.zip` (973.581 bytes).
- SHA-256 do ZIP: `ba9472c676445d82badad4d22064d8c08057ee54e210973f4505160e77816c3c`.
- O script ACReadback50 exportou os quatro arquivos esperados; o passo não desassemblou os descritores como código.
- O PE original não foi executado nem modificado.

## Resultado observado

### Bloco 00402D80

- Bloco proprietário reportado: `.text`.
- Foram exportados 0x60 bytes (96 bytes) e 24 DWORDs alinhados.
- O DWORD em +0x00 é `0x00000001`.
- O DWORD em +0x04 contém `0x00403C94`.
- O DWORD em +0x0C contém `0x00406F94`.
- O DWORD em +0x18 contém `0x00403CE8`.
- O DWORD em +0x1C contém `0x0040E008`.
- Outros campos contêm valores escalares, zeros e ponteiros candidatos; a tabela completa está em `ac-r50/descriptor-dwords.tsv` dentro do artefato.
- Foram observadas 27 referências DATA para a célula `00402D80`, originadas em endereços de dados entre `0040320C` e `00403CE8`.

### Bloco 00402E00

- Bloco proprietário reportado: `.text`.
- Foram exportados 0x60 bytes (96 bytes) e 24 DWORDs alinhados.
- A região contém padrões repetidos de DWORDs que incluem ponteiros candidatos para `00403E88`, `00403E98`, `00403F1C`, `00403F2C`, `00403204` e `00403264`, além de constantes como `0x00120040`, `0x001F12B0`, `0x001F12C0` e valores compactos `0x00030016`, `0x00030008`, `0x00030017`.
- Foi observada uma referência DATA para a célula `00402E00`, em `00403208`.

## Interpretação e limites

Os dados sustentam que `00402D80` e `00402E00` são regiões estruturadas referenciadas por tabelas/endereços de dados. Ainda não demonstram, por si, o tipo C/VB6 de cada campo, a identidade dos objetos ActiveX, o significado das constantes, nem o fluxo de registro que consome essas regiões.

O script registra referências à célula e a valores DWORD; a ausência de referência cruzada em um campo não prova que o campo não seja lido (pode haver indexação, aritmética de ponteiros ou acesso indireto). Os endereços `00403E88`, `00403E98`, `00403F1C` e `00403F2C` permanecem ponteiros candidatos, não funções/handlers confirmados.

## Próximos passos

1. Rastrear o caminho de registro a partir de `00403208`, `0040320C`, `00403268`, `0040326C` e das referências ao bloco `00402D80`.
2. Inspecionar os alvos `00403C94`, `00406F94`, `00403CE8`, `00403E88`, `00403E98`, `00403F1C` e `00403F2C` com referências de entrada/saída e contexto de chamada.
3. Continuar REV32-AD: conectar os seis slots callback não nulos `aux+0x18` aos descritores/tabelas EVENT_SINK e demonstrar criação, Advise, cookies e Unadvise.
4. Manter separada a investigação de `IPropertyNotifySink` e o consumidor do Variant global `0040E038`.

**Estado:** readback bruto concluído; layout/semântica e raiz de registro ainda parciais/não resolvidos.