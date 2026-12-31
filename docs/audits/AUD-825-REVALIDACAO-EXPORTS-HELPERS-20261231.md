# AUD-825 — Revalidação dos exports e bytes de entrada dos helpers VB6 — 2026-12-31

## Escopo

Revalidar na tabela de exports de `MSVBVM60.DLL` os endereços associados a `__vbaLateIdCallLd` e `__vbaVarCat`, e registrar os bytes iniciais obtidos por leitura estática do arquivo. Não carregar nem executar a DLL.

## Proveniência e identidade

- Repositório: `alexoaraujo/sorteio`
- Ref de origem: `decompiler`
- Caminho: `decompiler/utilitários/MSVBVM60.DLL`
- Git blob SHA-1: `794c35890febf980e4d86402a72bb58d83139110`
- SHA-256: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`
- Tamanho PE: 1,386,496 bytes
- PE32 / OptionalHeader magic: `0x10B`
- ImageBase: `0x66000000`
- Export Directory RVA: `0x23000`
- Ordinal base: 100
- NumberOfFunctions: 1,911
- NumberOfNames: 635
- Seção que contém ambos os endereços: `.text`, RVA/raw base `0x1000`; os RVAs examinados mapeiam diretamente para os mesmos offsets raw.

## Revalidação dos exports

| Nome | Ordinal | RVA | VA calculada | Forwarder |
|---|---:|---:|---:|---|
| `__vbaLateIdCallLd` | 283 | `0x108B65` | `0x66108B65` | Não |
| `__vbaVarCat` | 452 | `0x0E5E41` | `0x660E5E41` | Não |

Cálculo: `VA = ImageBase + RVA`. Os nomes foram correlacionados pela tabela AddressOfNames/AddressOfNameOrdinals com a tabela AddressOfFunctions, não inferidos de callsites.

## Bytes de entrada observados

Os primeiros 96 bytes em cada endereço exportado estão registrados em `DE_RUNTIME_HELPER_EXPORT_ENTRY_BYTES.csv`.

### __vbaLateIdCallLd

Prefixo decodificado diretamente dos bytes:

```asm
66108B65  push ebp
66108B66  mov ebp, esp
66108B68  push dword ptr [ebp+08h]
66108B6B  lea eax, [ebp+18h]
66108B6E  push dword ptr [ebp+14h]
66108B71  push eax
66108B72  push 3
66108B74  push dword ptr [ebp+10h]
66108B77  push dword ptr [ebp+0Ch]
66108B7A  call 66107922
66108B7F  mov eax, [ebp+08h]
66108B82  pop ebp
66108B83  ret
```

O prefixo demonstra uma chamada interna com valores derivados dos argumentos de pilha e retorno simples neste caminho de entrada. Não basta, isoladamente, para definir a semântica de todos os argumentos ou o comportamento de todas as entradas auxiliares adjacentes.

### __vbaVarCat

Os bytes começam com prólogo x86, alocação local de 0x20 bytes, salvamento de registradores e uma chamada interna. O fluxo completo ainda não foi desmontado. Não atribuir tipo, direção ByRef/ByVal ou semântica de escrita aos argumentos com base apenas nesse prefixo.

## Estado da ABI

| Questão | __vbaLateIdCallLd | __vbaVarCat |
|---|---|---|
| Nome/ordinal/RVA/VA | Confirmado | Confirmado |
| Forwarder | Não | Não |
| Bytes de entrada | Extraídos | Extraídos |
| Prefixo de instruções | Parcialmente decodificado | Apenas bytes registrados |
| Convenção completa de argumentos | Pendente | Pendente |
| Ret N / limpeza da pilha | Não demonstrado; entrada observada termina em RET simples | Pendente |
| Destinos de escrita / slots VARIANT | Não inferir ainda | Não inferir ainda |

## Limitação operacional

A ferramenta de acesso remoto informou que a cota mensal do Desktop Commander foi atingida e que chamadas estão pausadas. Não houve tentativa de reconexão nem execução alternativa do binário. A desmontagem integral deve aguardar ferramenta estática disponível e autorizada.

## Próximos passos

1. Obter desmontagem estática integral dos dois exports, mantendo a DLL como dado inerte.
2. Seguir os destinos das chamadas internas e identificar todos os caminhos de retorno.
3. Confirmar limpeza de pilha, convenção de chamada e offsets de argumentos.
4. Só então atualizar a matriz de 253 slots e classificar argumentos como entrada, saída ou in/out.
5. Correlacionar a ABI comprovada com os 20 CALLs de `__vbaVarCat` e 53 CALLs de `__vbaLateIdCallLd` do AUD-824.

## Conclusão

AUD-825 fecha a revalidação da identidade dos dois exports e registra evidência reproduzível dos bytes iniciais. **Não fecha a ABI completa** e não altera classificações dos slots VARIANT. Nenhuma conclusão operacional foi acrescentada.
