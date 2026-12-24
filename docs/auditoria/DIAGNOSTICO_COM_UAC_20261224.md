# Diagnóstico COM / UAC — 2026-12-24

## Resultado verificado

- Identidade do processo remoto: `desktop-c84fval\alex`.
- Grupo local Administradores aparece como **“grupo usado apenas para negar”** no token consultado.
- Nível de integridade: **Médio** (`S-1-16-8192`), não elevado.
- Política UAC: `EnableLUA=1`, `ConsentPromptBehaviorAdmin=5`, `PromptOnSecureDesktop=1`.
- Consulta de leitura a `HKCR\CLSID\{C0E45035-5775-11D0-B388-00A0C9055D8E}`: chave não encontrada.
- TypeLib `{3D5C6BF0-69A3-11D0-B393-00A0C9055D8E}` continua registrada e aponta para a cópia histórica de `MSDERUN.DLL`.
- `MSDE.DLL` é identificado como Microsoft Data Environment 1.0, versão 6.00.3005.

## Interpretação

A sessão atual não está elevada, apesar da conta pertencer ao grupo Administradores. Isso é consistente com UAC e explica por que a tentativa de registro pode ter sido bloqueada por privilégio, mas **não prova isoladamente a causa** do código de saída 1 da tentativa anterior.

A classe COM do designer permanece ausente. O registro do TypeLib não substitui o registro da classe do designer.

## Próxima ação segura

1. Não repetir `regsvr32` na sessão de integridade média.
2. Obter uma sessão administrativa elevada autorizada ou executar o instalador/reparo oficial do componente VB6/Data Environment.
3. Antes de qualquer nova tentativa, confirmar origem, arquitetura x86 e dependências da DLL.
4. Após instalação oficial, verificar em leitura o CLSID e refazer build apenas em staging.
5. Não criar chaves COM manualmente, não copiar DLLs para diretórios de sistema e não registrar `MSDERUN.DLL` isoladamente.

## Gate

**Data Environment / COM: BLOCKED.** Nenhuma alteração no Registro foi realizada nesta etapa de diagnóstico. O executável original e o banco original permaneceram intocados.
