# AUD-473 — IDENTIFICACAO DA ROTINA AUXILIAR 0040C690 NO CONTEXTO DE cmdAtualizar

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: b2daddc51dc90d5764026e2fc189b91c4493771a

## 1. Objetivo

Resolver a natureza da chamada interna `0040C690` observada no contexto do callsite `__vbaLateIdSt` em `cmdAtualizar`, sem inferir significado funcional dos imediatos usados na preparação da pilha.

## 2. Evidencia estatica

- Executavel: `C:\\Loto\\Sorteio.exe`.
- SHA-256 de referencia: `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`.
- Ferramenta: radare2 6.2.6.
- Comando de analise: `aaa; s 0x40c690; pdf`.
- Resultado no endereco `0040C690`:
  - simbolo: `sub.MSVBVM60.DLL___vbaChkstk`;
  - instrucao: `jmp dword [sym.imp.MSVBVM60.DLL___vbaChkstk]`;
  - destino de import: `0040116C`.

O endereco `0040C690` e, portanto, um thunk de importacao para `__vbaChkstk`.

## 3. Contexto do chamador

No trecho de `cmdAtualizar` previamente extraido em `AUD_471_call_context.txt`:

- `0047BDAF`: `mov eax, 0x10`;
- `0047BDB4`: `call 0x40C690`;
- a sequencia subsequente continua a preparacao de variaveis/temporarios locais antes do callsite `0047BDFE`.

A identificacao do destino como `__vbaChkstk` impede tratar a chamada como metodo de negocio ou accessor COM. O valor `0x10` e passado no contexto do helper de verificacao/alocacao de pilha; nao e evidência de ordinal de controle, DISPID, indice de colecao ou propriedade.

O valor `0x0B` gravado em `[EBP-0x10C]` permanece sem interpretacao funcional nesta auditoria.

## 4. Conclusoes

1. `0040C690` e um thunk para `MSVBVM60.DLL___vbaChkstk`.
2. A chamada `0047BDB4` pertence ao suporte de pilha/temporarios do codigo VB6 compilado, nao a uma rotina de negocio identificada.
3. O imediato `0x10` nao deve ser reutilizado como evidência de identificador COM ou indice de controle.
4. A descoberta nao identifica o membro ou a propriedade associados aos callsites `__vbaLateIdSt` em `0047BD85` e `0047BDFE`.
5. A origem semantica de `Fl_ValorPremioFixo` continua sem prova suficiente.

## 5. Impacto na reconstrucao

Nenhuma alteracao funcional nos projetos VB6, C# ou Python. O resultado apenas refina a interpretacao do fluxo nativo e evita classificar uma rotina de suporte do runtime como regra de negocio.

## 6. Seguranca e limites

- Analise estatica somente; `Sorteio.exe` nao foi executado.
- Nenhuma DLL, OCX ou ActiveX foi carregada.
- Nenhum acesso a banco de producao ou alteracao de Registry.
- Nenhum build ou teste foi executado.
- Nenhuma alteracao em `main`; sem merge, promocao, reset ou force-push.

## 7. Proxima etapa

Prosseguir pela recuperacao estatica dos metadados de classe/interface e dos argumentos completos dos callsites de `__vbaLateIdSt`. Nao atribuir nome ou semantica aos membros COM sem evidencia independente.
