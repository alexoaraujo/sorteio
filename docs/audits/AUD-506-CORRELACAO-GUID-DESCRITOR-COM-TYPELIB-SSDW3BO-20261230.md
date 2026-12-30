# AUD-506 — CORRELACAO DO GUID DO DESCRITOR COM A TYPELIB SSDW3BO

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 3574489bfe6ac4e734ff2ed2af653e85e4425afe

## 1. Objetivo

Comparar o GUID candidato observado em AUD-505 no sub-bloco compartilhado `00417D20` com as identidades COM/TypeLib da biblioteca `Sorteio/ssdw3bo.ocx` já extraídas em AUD-480 e AUD-481. O objetivo é eliminar coincidências diretas, sem classificar o GUID por inferência.

## 2. GUID candidato

AUD-505 registrou os 16 bytes em `00417D38`:

`F8 13 0D C9 32 7C 7B 47 AC D8 5B 22 67 E3 C4 23`

Interpretados segundo a representação binária GUID do Windows:

`{C90D13F8-7C32-477B-ACD8-5B2267E3C423}`

A origem e o contexto estrutural permanecem: campo +0x18 do sub-bloco comum apontado em +0x04 pelos quatro descriptors examinados. O local, isoladamente, não determina se o identificador é CLSID, IID, LIBID ou outra identidade.

## 3. Comparação com identidades extraídas da TypeLib

AUD-481 decodificou a TypeLib embutida em `ssdw3bo.ocx`, com LIBID `4A4AA691-3E6F-11D2-822F-00104B9E07A1`, e os seguintes TYPEINFO relevantes:

| Papel conhecido na TypeLib | Nome | GUID |
|---|---|---|
| LIBID | `SSDataWidgets_B_OLEDB` | `4A4AA691-3E6F-11D2-822F-00104B9E07A1` |
| Interface dispatch | `_DSSDBCombo` | `4A4AA698-3E6F-11D2-822F-00104B9E07A1` |
| Interface dispatch | `_DSSDBComboEvents` | `4A4AA699-3E6F-11D2-822F-00104B9E07A1` |
| Coclass | `SSOleDBCombo` | `4A4AA69A-3E6F-11D2-822F-00104B9E07A1` |

O GUID candidato `C90D13F8-7C32-477B-ACD8-5B2267E3C423` não coincide com nenhuma das quatro identidades acima.

## 4. Conclusão limitada

1. O GUID em `00417D38` não é a LIBID conhecida de `SSDataWidgets_B_OLEDB`.
2. Não é o IID conhecido de `_DSSDBCombo` nem de `_DSSDBComboEvents`.
3. Não é o CLSID conhecido da coclass `SSOleDBCombo`.
4. Portanto, a TypeLib SSDW3BO, nas identidades explicitamente decodificadas em AUD-481, não explica diretamente esse GUID.
5. Não há base para rotular o GUID como CLSID/IID de outra biblioteca ou componente.

## 5. Limites da comparação

A conclusão não equivale a uma busca exaustiva de todos os GUIDs presentes no executável e em todos os OCXs. AUD-481 reporta 92 TYPEINFOs, mas o inventário aqui comparado contém somente a LIBID e os três TYPEINFOs relevantes listados acima. Também não foi demonstrado que o GUID de `00417D38` seja consumido pelo helper `MSVBVM60.DLL!__vbaNew2`.

A interface GitHub usada nesta etapa não disponibilizou o conteúdo binário PE como texto UTF-8 para uma nova varredura integral de bytes; por isso, não se declara novo censo de ocorrências ou de GUIDs no executável/OCXs. A comparação limita-se aos valores documentados nas auditorias anteriores.

## 6. Próxima investigação

- Obter inventário integral e verificável de GUIDs dos recursos TypeLib dos OCXs relevantes e comparar com o candidato.
- Localizar referências/xrefs do bloco `00417D20` e do ponteiro `00479ED8` usando artefatos estáticos que permitam inspeção binária reproduzível.
- Manter a investigação do contrato `__vbaNew2` separada da investigação de event dispatch.
- Não implementar COM, callbacks ou eventos com base nesse GUID isolado.

## 7. Impacto e segurança

Nenhuma alteração funcional em VB6, C# ou Python. Nenhum campo de descriptor recebeu nome semântico novo.

- Somente comparação de valores documentados em AUD-480, AUD-481 e AUD-505.
- Nenhum executável iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteração de Registry.
- Nenhum acesso ao banco/Neon e nenhuma execução SQL/DML.
- Nenhum build ou teste executado.
- Nenhuma alteração do binário.
- `main` intocada; sem merge, promoção, reset ou force-push.
