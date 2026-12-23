# Proveniência do argumento 4 e subobjeto +A0/+28 — revisão v69

Data: 2026-12-22  
PR: #22 — Draft  
Base: `MSVBVM60.DLL`, blob SHA-1 verificado pelo validador  
Auditoria: `validate_v69.py`

## Resultado estático

A cadeia foi estendida um nível acima de `66032196`:

1. Em `66068595`, `EAX=[EDI+30h]`.
2. O chamador prepara os argumentos para `66032156` a partir de campos de `EAX), incluindo `[EAX+2Ch]` e `[EAX+58h]`.
3. `66032156` encaminha os parâmetros para `66032196`.
4. Em `66032196`, `EAX=[EBP+14h]` (argumento 4) e `EDI=[EAX+A0h]`.
5. Em `66032391`, lê `EAX=[EDI+28h]`; em `66032394`, publica esse valor em `[EBX+74h]`.

Portanto, a proveniência imediata do receptor de `+28h` foi ampliada: o objeto-base é o argumento 4 da rotina de descritor, encaminhado pelo método pai `66068595). Isso ainda não identifica quem aloca ou inicializa o subobjeto em `+A0h), nem quem grava seu campo `+28h).

## Getter de +A0h

O alvo `66068516` aparece no slot `+1Ch` da tabela `6601AC20`. Seu CFG mostra:

- `EBX=ECX): receptor da chamada;
- `EAX=[EBX+A0h]`;
- o valor é escrito no ponteiro de saída recebido em `[EBP+8]`.

Isso é compatível com um getter de campo `+A0h`. A associação desse getter ao mesmo tipo concreto do argumento 4 permanece não provada.

## Busca de produtores

O validador v69 varre linearmente as seções PE marcadas como executáveis e lista instruções cujo operando de destino escreve em deslocamentos `+28h` ou `+A0h). Esses endereços são candidatos de busca, não prova de escritor válido: a varredura linear pode atravessar dados embutidos e cada candidato precisa de validação CFG e de identidade do receptor.

## Limites

Sem execução do binário, sem alteração dos PE originais, sem acesso a bancos de produção e sem reconstrução de credenciais. O relatório não declara propriedade, ciclo de vida, classe COM nem equivalência de objetos apenas pela coincidência de deslocamentos.
