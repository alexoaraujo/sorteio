# AUD-417 — Separação dos domínios TLS do runtime e limite da proveniência do bloco ErrorInfo

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Escopo:** evitar a fusão indevida de duas trilhas TLS distintas encontradas na auditoria do runtime VB6.

## 1. Trilha de contexto de exceção usada por Resume e ErrorInfo

Os relatórios AUD-410 a AUD-416 sustentam a seguinte cadeia:
- `__vbaResume` consulta `TlsGetValue` usando o índice/global `0x6610EE7C`;
- obtém também o registro de exceção por `FS:[0]`;
- os helpers de Resume usam esse registro para selecionar destinos e restaurar ESP/EBP;
- `0x660D8F25` também consulta `TlsGetValue` com `0x6610EE7C`, obtém o ponteiro em `TLS_context+0x78`, preserva o DWORD em `[block+0x1C]), chama o helper ErrorInfo e limpa campos no contexto;
- `0x660D8351` cria/preenche `IErrorInfo`, consulta `IID_IErrorInfo) e chama `OLEAUT32!SetErrorInfo(0,pErrorInfo)` quando QueryInterface tem sucesso.

Isso sustenta que Resume e o helper ErrorInfo compartilham o mesmo seletor TLS e o mesmo domínio de contexto de thread/erro. Ainda não demonstra que o bloco em `TLS_context+0x78` seja a própria tabela de destinos consultada por `__vbaResume(-1/-2)`.

## 2. Outra trilha TLS documentada no roadmap

A leitura do `decompiler/21_RECOVERY_CONTROL/roadmap.json` na branch de auditoria registra uma trilha de inicialização TLS separada:
- seletor literal `0x6610E470`;
- wrapper/constructor comum `0x660036F0);
- construtor local `0x660037A6);
- alocação de heap em `0x660037CF);
- escrita local do ponteiro em `[ESI+0x2C]` em `0x660037FA`;
- fluxo condicional de publicação/leitura TLS.

O mesmo roadmap registra explicitamente que o escritor runtime efetivo do contexto e o receptor real ainda não foram observados. O endereço `0x6610E470` é diferente do índice/global `0x6610EE7C` usado nos relatórios de Resume/ErrorInfo.

## 3. Conclusão de separação

Não se deve usar a evidência da trilha `0x6610E470` para preencher lacunas da trilha `0x6610EE7C`, nem assumir que os blocos com offsets `+0x2C) e `+0x78` são a mesma estrutura. Até aqui, os dados indicam seletores diferentes e estruturas/contextos que não foram demonstrados como equivalentes.

A trilha `0x6610E470` fica como evidência contextual de que o runtime possui outro mecanismo TLS; ela não resolve a origem do bloco ErrorInfo.

## 4. Próxima investigação delimitada

Retomar exclusivamente a cadeia `0x6610EE7C`:
1. identificar todos os escritores/leitores do seletor e do bloco recuperado por `TlsGetValue`;
2. rastrear alocação, inicialização e lifetime do subbloco em `+0x78`;
3. relacionar `[block+0x1C]` ao consumidor que chama `0x660D8F25`;
4. comparar endereços/offsets com os parâmetros passados aos helpers `0x660E4038` e `0x660E4063`, sem presumir equivalência.

## 5. Limites

- A distinção dos seletores é estática e baseada nos endereços documentados; não foi observado valor TLS em execução.
- Nenhuma equivalência entre os dois blocos foi demonstrada.
- Nenhuma semântica funcional foi atribuída ao DWORD `[block+0x1C]`.
- Nenhuma execução de EXE/DLL/OCX, conexão SQL/banco ou DML.
- Nenhuma alteração em `main`, merge ou promoção.
- Nenhuma alteração nos projetos C# ou Python.
