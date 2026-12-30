# AUD-505 — INSPECAO DO DESCRITOR COMPARTILHADO 00417D20

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: e05bd7a905aff8b37b3fd09b4441bf1069756677

## 1. Objetivo

Examinar o ponteiro comum `00417D20`, encontrado no campo +0x04 dos quatro descriptors passados a `MSVBVM60.DLL!__vbaNew2`, e documentar sua estrutura imediata sem atribuir nomes de campos nao comprovados.

## 2. Fonte e metodo

Fonte: `Sorteio/Sorteio.exe`, 909.312 bytes, blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`. Leitura estatica de DWORDs e bytes nos enderecos apontados. Nenhum executavel ou runtime foi iniciado/carregado.

## 3. Compartilhamento do ponteiro

Os quatro descriptors examinados possuem o mesmo DWORD no deslocamento +0x04:
- `0040D350 + 0x04 = 00417D20` (`frmFundo`);
- `0040CF40 + 0x04 = 00417D20` (`frmImgBola`);
- `0040D5F0 + 0x04 = 00417D20` (`frmSenhaMes`);
- `00411288 + 0x04 = 00417D20` (`frmProgramacao`).

Portanto, o segundo argumento de `__vbaNew2` em todos esses casos aponta para descriptors de modulo distintos, mas cada descriptor referencia o mesmo sub-bloco em `00417D20`.

## 4. Bytes observados em 00417D20

| Offset | VA | Valor |
|---:|---:|---|
| +0x00 | `00417D20` | `00000000` |
| +0x04 | `00417D24` | `004DC2B4` |
| +0x08 | `00417D28` | `00479ED8` |
| +0x0C | `00417D2C` | `FFFFFFFF` |
| +0x10 | `00417D30` | `00000000` |
| +0x14 | `00417D34` | `004DC2A4` |
| +0x18 | `00417D38` | bytes GUID `F8 13 0D C9 32 7C 7B 47 AC D8 5B 22 67 E3 C4 23` |
| +0x28 | `00417D48` | `0A 00 12 00 12 00 12 00` |

A sequencia de 16 bytes em +0x18, interpretada no formato GUID do Windows, e `{C90D13F8-7C32-477B-ACD8-5B2267E3C423}`.

## 5. Alvos imediatos

### 5.1 Enderecos 004DC2B4 e 004DC2A4

Os bytes estaticos nos enderecos `004DC2B4` e `004DC2A4` estao zerados no arquivo. Nao se atribui tipo aos slots nem se conclui que permaneçam nulos em runtime.

### 5.2 Endereco 00479ED8

O bloco em `00479ED8` inicia com:
- `00479ED8`: DWORD `00000000`;
- `00479EDC`: ponteiro `00417D20` (retorno ao bloco comum);
- `00479EE0`: `FFFFFFFF`;
- `00479EE4`: `00000000`;
- `00479EE8`: ponteiro `00479BEC`;
- `00479EEC..00479EF4`: DWORDs zerados;
- `00479EF8`: `FFFFFFFF`;
- `00479EFC`: zero;
- `00479F00`: ponteiro `0041864C`;
- `00479F04`: ponteiro `004185EC`.

O ponteiro de +0x08 do bloco comum leva a uma estrutura que contem back-pointer para o proprio `00417D20`. Essa relacao circular e observavel nos bytes, mas nao define o papel da estrutura.

## 6. Interpretacao controlada

1. `00417D20` e um sub-bloco compartilhado por pelo menos quatro descriptors de modulo.
2. O sub-bloco contem dois ponteiros para regioes zeradas, um ponteiro para metadata em `00479ED8`, um GUID e campos escalares.
3. `00479ED8` contem um back-pointer para `00417D20` e dois ponteiros adicionais.
4. O GUID e um candidato a identificador de interface/classe, mas nao foi correlacionado com CLSID/IID em TypeLib ou tabela COM. Nao se rotula como CLSID ou IID.
5. O ponteiro comum nao deve ser confundido com o endereco de armazenamento passado como primeiro argumento a `__vbaNew2`; a relacao entre os dois continua indireta e estrutural.

## 7. Relacao com __vbaNew2

AUD-503 identificou o helper e o padrao de argumentos. AUD-504 demonstrou que o primeiro argumento e igual ao ponteiro do campo +0x1C do descriptor acrescido de oito bytes. AUD-505 acrescenta que o segundo argumento dos quatro exemplos compartilha o sub-bloco `00417D20` via campo +0x04.

Ainda nao se demonstrou se `__vbaNew2` percorre `00417D20`, se usa o GUID, ou se o bloco `00479ED8` participa da criacao do objeto. Isso exige uma especificacao independente do formato ou xrefs/leitura do runtime.

## 8. Impacto na reconstrucao

Nenhuma alteracao funcional em VB6, C# ou Python. Registrar o sub-bloco `00417D20` como metadata compartilhada opaca com GUID candidato e back-pointer. Nao criar interfaces, CLSIDs, objetos COM ou contratos a partir do GUID isolado.

## 9. Proxima etapa

1. Comparar o GUID candidato com TypeLibs/CLSID/IID ja extraidos do executavel e dos OCXs, sem carregar componentes.
2. Examinar se `00479ED8` e apontado por outros descriptors ou estruturas de modulo.
3. Rastrear referencias absolutas para `00417D20`, `00479ED8`, `004DC2A4` e `004DC2B4`.
4. Separar os blocos compartilhados de metadata dos slots de saida +8 analisados em AUD-504.
5. Manter a investigacao de eventos em trilha independente da criacao de objetos.

## 10. Integridade e seguranca

- Somente leitura estatica do PE versionado.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso ao banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- Nenhuma alteracao funcional nos projetos VB6, C# ou Python.
- Nenhuma modificacao do binario.
- `main` permanece intocada.
