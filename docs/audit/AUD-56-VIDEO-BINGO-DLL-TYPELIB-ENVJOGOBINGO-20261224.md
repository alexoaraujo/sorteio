# AUD-56 — VideoBingo.dll: inventário COM e relação com envJogoBingo.dsr

Data: 2026-12-24  
Escopo: inspeção estática/read-only no host DESKTOP-C84FVAL e comparação de artefatos do workspace. Nenhum registro COM, instalação, arquivo original ou banco foi alterado.

## 1. Localização e identidade da DLL

Arquivo localizado no repositório/workspace:

`D:\Ghidra_Loto\_analysis_sql_serialization_20261223\decompiler\utilitários\VideoBingo.dll`

- Tamanho: 430.080 bytes.
- Versão de arquivo: 1.02.0003; versão de produto: 1.2.0.3.
- Fabricante indicado nos metadados: Meta Sistemas.
- PE Machine: `0x014C` (x86/32 bits).
- SHA-256: `741FF9D6247B87CED999B6730138B294E3585C69029D1C113AC00C4E619F2AFD`.
- Authenticode: sem assinatura digital válida identificada.
- Exports COM: `DllCanUnloadNow`, `DllGetClassObject`, `DllRegisterServer`, `DllUnregisterServer`.

A busca adicional em `D:\projeto_new` não encontrou outra cópia durante a janela de pesquisa executada. A DLL encontrada no workspace é evidência real; não se afirma que seja a única cópia existente em todo o volume D:.

## 2. TypeLib incorporada

A biblioteca de tipos foi aberta por `pythoncom.LoadTypeLib`. Nome retornado: `VideoBingo`. Foram enumeradas 12 entradas, organizadas em seis pares de interfaces/classes:

| Par | Interface | Classe |
|---|---|---|
| Login | `_Login` — `{5EF97DBE-1C66-467D-A290-95AB7897A867}` | `Login` — `{80EE046F-5182-481F-92DA-261F47CE9FD1}` |
| Premiacao | `_Premiacao` — `{73B02D4F-5DF3-4FEC-86C4-911DA29F38BE}` | `Premiacao` — `{7DCD8D27-448D-4008-86DA-5F57FF590552}` |
| SessaoJogo | `_SessaoJogo` — `{152A5CAF-8707-446B-91C0-AB62CBEDC23D}` | `SessaoJogo` — `{603C0D08-25D7-4B32-9B22-D668E10ADC78}` |
| TransFinan | `_TransFinan` — `{8C6B7E65-9BC5-4CC3-9664-6500579A6A43}` | `TransFinan` — `{2876268D-911B-4DA4-8026-EB5968EFAEC2}` |
| Maquina | `_Maquina` — `{9A82FF9F-6C35-4DCD-A9DA-3C1AB42D6A48}` | `Maquina` — `{7BBDEF52-0E9A-4EF5-8DD7-299A16FAFDD8}` |
| Cadastro | `_Cadastro` — `{31DD07DB-75E2-4932-9D82-FEAAD185CF8C}` | `Cadastro` — `{85B907C3-C9EF-4A77-801A-9921729C6857}` |

A enumeração de nomes e GUIDs é confirmada. A extração completa dos membros, parâmetros e DISPIDs ainda não foi concluída: o wrapper pywin32 retorna `TYPE_E_ELEMENTNOTFOUND` ao consultar os descritores de membros de parte das entradas. Não inferir assinaturas de métodos a partir dos nomes das classes.

Strings internas também incluem `DadosTransacao` e `ValidarDados`, além de referências a VideoBingo. Isso justifica investigação complementar do contrato financeiro, mas não prova vínculo com o designer Data Environment.

## 3. Comparação com envJogoBingo

Foram comparadas cinco cópias de `envJogoBingo.dsx` encontradas em `Nova pasta`, `sorteio`, `_build_validation_20261224\project`, `decompiler\02_CODIGO_RECUPERADO` e `decompiler\vb decompiler`.

Todas as cinco têm 15.356 bytes e SHA-256 idêntico:

`0587959b2880ef7e93d983af7755fbd980b35a993e50648d4f4f213fed36fb81`

A estrutura serializada contém configuração ADO/SQL, incluindo provider SQLOLEDB, catálogo DBBingo, origem de dados e nomes de stored procedures. Os valores de conexão não são reproduzidos neste relatório.

## 4. Relação com o CLSID do designer

O designer `envJogoBingo.dsr` declara CLSID:

`{C0E45035-5775-11D0-B388-00A0C9055D8E}`

Esse identificador não coincide com nenhum dos 12 GUIDs de interface/classe enumerados na TypeLib de VideoBingo.dll. A DLL VideoBingo, portanto, não é a evidência que falta para resolver diretamente a classe designer.

A trilha já documentada em `DATAENVIRONMENT_DIAGNOSTICO_20261224.md` é mais forte e específica:
- TypeLib Microsoft Data Environment: `{3D5C6BF0-69A3-11D0-B393-00A0C9055D8E}`.
- Designer CLSID: `{C0E45035-5775-11D0-B388-00A0C9055D8E}`.
- `MSDE.DLL` contém strings de registro da classe designer e o Instance CLSID `{3D5C6BF2-69A3-11D0-B393-00A0C9055D8E}`.
- As consultas de Registro previamente documentadas não encontraram a chave do designer CLSID; o build em staging falha ao carregar `envJogoBingo.dsr`.

A hipótese técnica mais consistente permanece: reparar/instalar legitimamente o componente Microsoft Data Environment x86 e seu registro COM, não registrar VideoBingo.dll para tentar resolver o DSR.

## 5. Conclusão e gates

1. DLL VideoBingo encontrada e identificada como servidor COM x86 com TypeLib incorporada.
2. TypeLib enumera interfaces/classes relacionadas a Login, Premiação, Sessão de Jogo, Transações Financeiras, Máquina e Cadastro.
3. Cinco cópias DSX são byte-a-byte idênticas por SHA-256.
4. Não há correspondência entre os GUIDs enumerados da VideoBingo.dll e o CLSID do designer Data Environment.
5. Nenhum registro, instalação, build ou alteração de banco foi executado nesta etapa.
6. Próximo gate para VideoBingo: recuperar descritores de membros da TypeLib por parser independente compatível com MSFT typelib e correlacionar com o binário consumidor.
7. Próximo gate para o DSR: validar mídia/proveniência e mecanismo de reparo suportado do Microsoft Data Environment x86; após reparo em ambiente controlado, testar build em staging.

**Estado:** VideoBingo.dll localizada e analisada estruturalmente; não é a solução direta do CLSID de envJogoBingo.dsr. Build permanece bloqueado até resolver a classe Data Environment.
