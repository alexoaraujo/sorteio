# AUD-245 — Identidade binária e correção do entrypoint Form_Load

Data: 2026-12-28

## Resultado executivo

**A divergência de AUD-244 foi resolvida.** O executável versionado no repositório e o executável original local são byte a byte idênticos pelo SHA-256. A desmontagem x86 confirma que `0x004B4F50` é início de rotina (prólogo VB6) e que `0x004B6CC4` é uma instrução interna, não um entrypoint.

Assim, o endereço correto de `frmSorteioRandomico.Form_Load` no binário de referência é **VA `0x004B4F50`**. A associação anterior a `0x004B6CC4` em AUD-239/AUD-242 está corrigida por esta errata; os relatórios históricos permanecem preservados.

## 1. Identidade do executável — comparação concluída

Arquivo original local:
`D:\Ghidra_Loto\_analysis_runtime_receiver_20261223\decompiler\sorteio_original\Sorteio.exe`

Arquivo versionado:
`Sorteio/Sorteio.exe`, commit-base `da1a82736cd1b1a81e65693f03c0a767b848a64c`.

O arquivo versionado foi baixado para arquivo temporário e ambos foram hasheados no mesmo host:

| Arquivo | Bytes | SHA-256 |
|---|---:|---|
| Original local | 909.312 | `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3` |
| GitHub | 909.312 | `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3` |

**Conclusão:** identidade byte a byte confirmada pelo mesmo tamanho e SHA-256 idêntico. O blob Git SHA-1 `5019e05de395fb5f3878bb2cc6ec959b7fc03f49` é identificador Git e não foi confundido com SHA-256 do conteúdo.

## 2. Formato PE e mapeamento

- PE32 x86, ImageBase `0x00400000`.
- `.text`: RVA `0x1000`, VirtualSize `0xDAB48`, RawSize `0xDB000`, PointerToRawData `0x1000`.
- VA para offset foi calculado por RVA e mapeamento da seção PE; a desmontagem foi feita sobre bytes do executável cujo SHA-256 foi confirmado.

## 3. Prova do entrypoint `0x004B4F50`

Bytes iniciais desmontados:

```asm
004B4F50  push ebp
004B4F51  mov  ebp, esp
004B4F53  sub  esp, 18h
004B4F56  push 0040C696
004B4F5B  mov  eax, fs:[0]
004B4F61  push eax
004B4F62  mov  fs:[0], esp
004B4F69  mov  eax, 240h
004B4F6E  call 0040C690
004B4F73  push ebx
004B4F74  push esi
004B4F75  push edi
```

A sequência contém prólogo de função x86, instalação de frame de exceção VB6 e inicialização do frame local. O inventário de procedimentos do projeto lista explicitamente sob `Object: frmSorteioRandomico` o `Form_Load()` em `0x004B4F50`. A combinação do inventário com o prólogo no binário de hash idêntico ancora o entrypoint.

## 4. Prova de que `0x004B6CC4` é endereço interno

Desmontagem linear do bloco no mesmo executável:

```asm
004B6CAF  lea  ecx, [ebp-50h]
004B6CB2  call [004013AC]
004B6CB8  jmp  004B6ECF
004B6CBD  mov  [ebp-4], 5Fh
004B6CC4  mov  edx, 00418908
004B6CC9  lea  ecx, [ebp-28h]
004B6CCC  call [004012B8]
004B6CD2  mov  edx, 0041857C
004B6CD7  lea  ecx, [ebp-24h]
004B6CDA  call [004012B8]
004B6CE0  lea  eax, [ebp-28h]
004B6CE3  push eax
004B6CE4  lea  ecx, [ebp-24h]
004B6CE7  push ecx
004B6CE8  call 004D89D0
```

Em `0x004B6CC4` não há prólogo de função; a instrução é `mov edx, 0x00418908`, dentro do corpo que começou em `0x004B4F50`. O fluxo próximo também contém o salto de bloco `0x004B6CB8 -> 0x004B6ECF` e um bloco interno que prepara nome de procedimento/módulo e chama `0x004D89D0`, coerente com a rotina de diagnóstico descrita em AUD-239/240. Isso explica a associação equivocada do endereço ao evento: `0x004B6CC4` pertence a um trecho interno de tratamento/diagnóstico do corpo, não ao início de `Form_Load`.

## 5. Revalidação dos endereços de controle

No mesmo binário, os endereços conhecidos abaixo exibem prólogos de rotina independentes:

- `0x004B9E10` — `tmrSorteio_Timer`: `push ebp; mov ebp,esp; sub esp,18h`.
- `0x004B6F90` — `Form_Unload`: prólogo de rotina independente.
- `0x004B0420` — evento Cancelar: prólogo de rotina independente.

O endereço `0x004B4F50` também começa com o prólogo independente esperado. Não houve alteração dos endereços de timer, unload ou cancelar.

## 6. Errata e impacto sobre a cadeia de análise

1. **Corrigido:** `frmSorteioRandomico.Form_Load = 0x004B4F50`.
2. **Revogado:** associação de `Form_Load` a `0x004B6CC4` em referências de AUD-239/AUD-242.
3. A busca anterior por CALL rel32 para `0x004B6CC4` não é evidência sobre invocação de `Form_Load`; o alvo estava incorreto. A ausência de CALL direto para o entrypoint correto `0x004B4F50` ainda é compatível com dispatch de evento pelo runtime VB6, mas deve ser refeita especificamente para o endereço corrigido.
4. A conclusão de AUD-242 sobre descriptor `0x0040CDF0`, registro `0x0041805C` e ausência de chamada direta `push descriptor; call __vbaNew2` não depende da identificação anterior de `Form_Load` e permanece.
5. O próximo alvo é correlacionar o descriptor e metadata com o entrypoint correto `0x004B4F50`, então rastrear criação/materialização da instância e o receptor de `+0x7A8`. A identidade da instância e o destino de `+0x7A8` continuam não resolvidos.

## Segurança e execução

Foi realizada leitura/hash do executável original e download temporário do mesmo artefato versionado; análise PE e desmontagem estática local. Não houve execução do aplicativo Sorteio, conexão a banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção de binário. O arquivo original não foi modificado.
