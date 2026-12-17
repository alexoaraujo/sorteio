# REV29-H — assinatura SEH de __vbaEnd e reconhecimento pelo runtime

Data: 2026-12-17  
Branch-base: `decompiler`  
HEAD-base verificado: `defd32b15178bc5a50b3b57d778de6f48334a217`  
Runtime: `decompiler/sorteio_original/MSVBVM60.DLL`  
SHA-256 PE: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`  
Artefato consultado: `recovery-MSVBVM60.DLL-disassembly`, artifact ID `17092240276`, checkpoint vinculado ao SHA-256 acima.

## 1. Descoberta central

A rotina que levanta a exceção no caminho de `__vbaEnd` e os filtros do runtime usam uma assinatura idêntica e deliberada:

- ExceptionCode: `0xC000008F`;
- NumberOfArguments: `2`;
- ExceptionInformation[0]: `0xDEADCAFE`;
- ExceptionInformation[1]: `0xDEADCAFE`.

O filtro em `0x660E4121` compara os quatro elementos (código, quantidade e dois argumentos). O filtro em `0x660E415C` repete a validação e acrescenta uma comparação do estado de contexto TLS: `[contexto+0x94] == 0x800A9C68`.

Esse último marcador se relaciona ao valor `0x9C68` usado pela chamada `__vbaEnd -> FUN_660CDDB3` identificada em REV29-F. A combinação da assinatura de exceção e do marcador contextual fornece evidência forte de que o runtime distingue especificamente essa exceção interna, e não apenas uma exceção genérica com o mesmo código.

## 2. Emissor exato — FUN_660D092E

Disassembly em `0x660D092E`:

```asm
660D092E  call 0x660FD000
660D933  push ebp
660D938  mov eax, 0xDEADCAFE
660D93D  mov [ebp-8], eax
660D940  mov [ebp-4], eax
660D943  lea eax, [ebp-8]
660D946  push eax
660D947  push 2
660D949  push 1
660D94B  push 0xC000008F
660D950  call dword ptr [0x66001028]
```

A IAT `0x66001028` é identificada em `imports.csv` como `KERNEL32!RaiseException`. O ponteiro passado aponta para os dois valores `0xDEADCAFE`.

## 3. Filtro 1 — VA 0x660E4121

O filtro:
1. compara `ExceptionRecord->ExceptionCode` com `0xC000008F`;
2. compara `NumberParameters` com 2;
3. compara os dois parâmetros com `0xDEADCAFE`;
4. se a assinatura não corresponder, encaminha o registro para `FUN_660E3C15`, que classifica outras exceções;
5. retorna 1 quando a assinatura específica é reconhecida.

Esse retorno positivo é evidência de reconhecimento da exceção privada do runtime.

## 4. Filtro 2 — VA 0x660E415C

O segundo filtro repete as mesmas quatro comparações. Em seguida:
- obtém o contexto atual pelo TLS `[0x6610EE7C]`;
- consulta o accessor indireto `[0x660010B8]`;
- compara `[contexto+0x94]` com `0x800A9C68`;
- retorna 1 somente se a assinatura e o marcador de contexto coincidirem.

A condição contextual diferencia o caso associado ao marcador `0x9C68` do uso genérico da mesma assinatura.

## 5. Integração na rotina de tratamento — região 0x660E3D3A

A região iniciada em `0x660E3D3A`:
- avalia flags do registro de exceção e do contexto de dispatch;
- chama `FUN_660E415C`;
- chama `FUN_660E4121`;
- só prossegue pelo ramo de tratamento quando o filtro de assinatura reconhece a exceção;
- chama `FUN_66103DBF` e `FUN_660CDE2E`;
- em um ramo contextual, obtém estado TLS, chama `FUN_6600A11F`, `FUN_660CE3F5`, `FUN_6600AE08` com marcador `0x13`, consulta `FUN_660CC5D6` e chama `FUN_660CDDB3` com `0x9C68`.

A região é parte do mecanismo de classificação/dispatch de exceções do runtime. O fato de ela chamar ambos os filtros e continuar no ramo de tratamento quando a assinatura coincide confirma que o código de exceção produzido em REV29-F tem um consumidor explícito no runtime.

**Limite:** a disassembly recuperada ainda não prova que esse ramo chama diretamente `FUN_6600A9E9`, `EbResetProject` ou `EbResetProjectNormal`. O ramo contextual executa helpers internos e retorna ao mecanismo de dispatch; a semântica completa dos helpers ainda precisa ser estabelecida.

## 6. Registro da cadeia SEH — handler 0x660E3B6B

A rotina `FUN_660FD00A` constrói um registro de exceção:
- grava o handler em `[registro+4]`;
- salva os dados de contexto nos campos seguintes;
- lê o antigo `FS:[0]`;
- grava o antigo topo em `[registro]`;
- instala o novo registro em `FS:[0]`.

A rotina `FUN_660FD04F` seleciona o endereço `0x660E3B6B` como handler e salta para o construtor comum `0x660FD01A`. Em `FUN_6600AC19`, o runtime percorre a cadeia `FS:[0]` e identifica especificamente registros cujo handler é `0x660E3B6B`.

O handler em `0x660E3B6B` chama os filtros `0x660E4121` e `0x660E415C` em ramos de classificação de exceção. Isso conecta o handler registrado à assinatura privada reconhecida pelos filtros.

Não foi possível, com a disassembly linear disponível, provar qual instância exata desse registro estava no topo de `FS:[0]` no instante de cada chamada de `RaiseException`. O mecanismo e o handler foram identificados; o encadeamento dinâmico exato ainda exige CFG e contexto de chamada mais completos.

## 7. Cadeia de evidência atualizada

```text
Sorteio.exe:
  proc 004ACC40
    -> __vbaEnd IAT 0x00401048
       (ramo selecionado por Connection.State)

Runtime exato:
  __vbaEnd 0x660CBDA8
    -> FUN_660CDDB3 (marcador 0x9C68)
    -> FUN_660CDD35
    -> FUN_660D092E
       -> RaiseException(
            code = 0xC000008F,
            flags = 1,
            nArgs = 2,
            args = [0xDEADCAFE, 0xDEADCAFE]
          )

  SEH/runtime:
    registro instalado em FS:[0]
      -> handler 0x660E3B6B
         -> filtros 0x660E4121 / 0x660E415C
            -> reconhecem código + quantidade + sentinelas
            -> filtro contextual exige [TLS_context+0x94] = 0x800A9C68

  dispatch:
    região 0x660E3D3A
      -> filtros reconhecem assinatura
      -> helpers de tratamento
      -> FUN_660CDDB3(0x9C68) em ramo contextual
```

## 8. Situação do ADO global do Sorteio.exe

| Questão | Estado |
|---|---|
| Emissão da exceção privada pelo caminho __vbaEnd | comprovada |
| Assinatura exata de RaiseException | comprovada |
| Filtros que reconhecem a assinatura | comprovados |
| Filtro contextual que exige marcador 0x800A9C68 | comprovado |
| Handler 0x660E3B6B instalado via FS:[0] | mecanismo de instalação comprovado |
| Dispatch que reconhece a exceção interna | comprovado estaticamente |
| Chamada a EbResetProject/EbResetProjectNormal nesse ramo | não demonstrada |
| Enumeração de variáveis module-level/static | pendente |
| Release do global ADO Main 0x004DC0A8 | não demonstrado |

## 9. Próximo marco — REV29-I

1. Validar limites de função e CFG da região `0x660E3B6B`, `0x660E3C15`, `0x660E3D3A` e `0x660E3E62`; separar filtros, handler e unwind.
2. Rastrear os helpers do ramo contextual: `FUN_6600A11F`, `FUN_660CE3F5`, `FUN_6600AE08`, `FUN_660CC5D6`, além de `FUN_660CDE2E` e `FUN_66103DBF`.
3. Verificar se algum helper converge para `FUN_6600A9E9`, `FUN_6600AB41` ou para a rotina de enumeração/limpeza de dados estáticos.
4. Desassemblar e tipar `FUN_6600AB41` e `FUN_6600AC67`, incluindo a estrutura que percorrem e os métodos virtuais chamados.
5. Somente depois mapear a estrutura do projeto de Sorteio.exe e seu descriptor `0x00419654` ao enumerador de globals, para determinar se o slot ADO `0x004DC0A8` é alcançado.

## 10. Limites

Análise estática do artefato de disassembly produzido contra o runtime de SHA-256 declarado. O artefato tem fronteiras lineares não validadas e não substitui um CFG/SEH plenamente recuperado. Nenhum executável foi iniciado, DLL carregada, COM ativado, Registro alterado ou banco acessado. Não se conclui ainda que a exceção resulta em liberação do objeto ADO global.
