# AUD-881 — Transferências COM no parser de stream do MSVBVM60

**Data:** 2027-01-01  
**Escopo:** análise estática do código nativo `MSVBVM60.DLL`, sem execução/ativação COM.  
**Imagem:** `C:\Windows\SysWOW64\MSVBVM60.DLL`  
**SHA-256:** `898288BD3B21D0E7D5F406DF2E0B69A5BBFA4F241BAF29A2CDF8A3CF4D4619F2`  
**ImageBase:** `0x66000000`; seção `.text` inicia em RVA `0x1000`.

## 1. Resultado

Foi decodificado o caminho nativo em `0x6606DA42–0x6606DA77`. Em `0x6606DA4D–0x6606DA50`, o código carrega a vtable do objeto apontado por `[ESI+4]`, prepara três argumentos no formato buffer/quantidade/ponteiro-de-contagem e chama o slot de byte offset `0x10`:

```asm
6606DA42  mov eax, [esi+4]
6606DA45  lea edx, [ebp+0Ch]
6606DA48  push edx                 ; pTransferred = &[EBP+0Ch]
6606DA49  push edi                 ; cb esperado
6606DA4A  push [ebp+0Ch]           ; pv (buffer)
6606DA4D  mov ecx, [eax]
6606DA4F  push eax                 ; this
6606DA50  call dword ptr [ecx+10h]
6606DA53  test eax, eax
6606DA55  jl 66062B0A              ; HRESULT negativo -> caminho de erro
6606DA5B  cmp [ebp+0Ch], edi       ; compara a contagem transferida com cb esperado
6606DA5E  je 66062B48              ; contagem integral -> caminho de sucesso
6606DA64  add esi, 2Ch
6606DA67  push esi
6606DA68  push 0C364h
6606DA6D  call 660411F0            ; constrói/propaga erro de transferência parcial
6606DA72  mov eax, 800AC364h
6606DA77  jmp 66062B0A
```

O contrato COM de `IStream` herda `IUnknown` (slots 0–2) e `ISequentialStream` (`Read` no slot 3, byte offset `3 * 4 = 0x0C` se a contagem incluir `IUnknown`). **Atenção:** o offset observado aqui é `0x10`, slot 4, que corresponde a `Write` nessa contagem padrão, não `Read`. O nome do método não pode ser atribuído apenas pelo offset.

A assinatura de argumentos preparada, entretanto, é compatível com a forma `Write(pv, cb, pcbWritten)` ou `Read(pv, cb, pcbRead)`. A distinção semântica exige identificar a interface concreta e o contrato do receptor. Assim, esta auditoria registra um **COM vtable call no offset 0x10**, com buffer, quantidade e ponteiro de contagem, verificação de HRESULT e comparação de quantidade; não o promove a `IStream::Read`.

## 2. Evidência adjacente

- `0x6606DA5B`: comparação do valor escrito pelo método COM (`[EBP+0Ch]`) com a quantidade solicitada (`EDI`).
- `0x6606DA64–0x6606DA77`: caminho de erro parcial usa código `0x800AC364` e auxiliar `0x660411F0`.
- `0x6606D92D–0x6606D93E`, no mesmo bloco de parser, há outra chamada via vtable em offset `0x0C`, seguida de teste de HRESULT e comparação de contagem. Esse offset é compatível com `ISequentialStream::Read` na vtable padrão; ainda assim, o receptor/interface concreta não foi provado neste recorte.

## 3. Limites e conclusão

1. A evidência confirma duas chamadas COM indiretas distintas no fluxo de parser: uma em `+0x0C` e outra em `+0x10`.
2. A chamada em `+0x0C` é estruturalmente compatível com `ISequentialStream::Read`; a chamada em `+0x10` é estruturalmente compatível com `IStream::Write` quando o receptor implementa `IStream`.
3. O caminho `+0x10` exige sucesso do HRESULT e quantidade transferida igual à solicitada; caso contrário, emite erro de leitura/transferência parcial (`0x800AC364`). A mensagem/categoria exata do erro não foi decodificada aqui.
4. Não foi provada a identidade do objeto em `[ESI+4]`, a interface consultada, nem que esse caminho seja atingido pela instância real do Sorteio.
5. Esta análise não altera a contagem dos 23 comandos DSX pendentes e não fecha os objetivos originais 6 ou 7.

**Status:** evidência estática local adicional; receptor e semântica final do slot `+0x10` permanecem condicionais.

