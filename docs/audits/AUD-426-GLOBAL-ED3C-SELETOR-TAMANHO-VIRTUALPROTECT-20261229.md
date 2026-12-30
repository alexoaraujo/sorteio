# AUD-426 — Semântica parcial do global 0x6610ED3C no cálculo de VirtualProtect

Data: 2026-12-29  
Branch: `docs/aud-242-form-descriptor-20261228`.

## Referências diretas confirmadas

A varredura estática da seção executável encontrou, entre outras, estas referências ao global `0x6610ED3C`:

- `0x66004F1D`: zera DWORD em `[0x6610ED3C]` e também zera `[0x6610ED40]`.
- `0x66020359`: grava DWORD 1 em `[0x6610ED3C]` e `[0x6610ED40]`, no caminho condicionado por comparação de AL com 4.
- `0x660E4009`: o callback `0x660E3FD3` lê o global para calcular `dwSize` de `VirtualProtect`.

## Cálculo de dwSize

No callback:

```asm
mov eax, [0x6610ED3C]
neg eax
sbb eax, eax
and ax, 0xFEFD
add eax, 0x104
```

A aritmética de 32 bits produz:

- global zero: `dwSize = 0x104`;
- global não zero: `dwSize = 0x1`.

A distinção resulta do `SBB EAX,EAX` gerar 0 ou FFFFFFFF; o AND é sobre AX e preserva a metade alta antes da soma, com wrap de 32 bits.

## Conclusão limitada

O global é usado como seletor binário de tamanho para a chamada de proteção de memória: 0x104 quando zero e 1 byte quando não zero. As referências mostram pelo menos um caminho que o zera e outro que o define como 1, sempre junto com a atualização de `0x6610ED40`.

Ainda não está provado o significado funcional desses dois estados, nem se o segundo global participa do mesmo mecanismo. Não atribuir nome de configuração, modo de depuração, arquitetura, estado de pilha ou política de segurança sem rastrear os callers e leitores adicionais.

## Próxima prioridade

1. Decodificar a função em torno de `0x66004F1D` e identificar seus callers.
2. Decodificar o caminho `0x66020348–0x66020363` e o teste que decide gravar 1.
3. Rastrear leituras/escritas de `0x6610ED40`.
4. Localizar escritores de `TLS+0x44` para determinar a região protegida.

## Segurança

Análise estática apenas. Nenhum binário executado/carregado, nenhum banco ou SQL, nenhum DML. Nenhuma alteração em `main`, merge ou promoção.
