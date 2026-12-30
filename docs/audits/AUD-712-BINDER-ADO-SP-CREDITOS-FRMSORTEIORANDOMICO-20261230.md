# AUD-712 — Binder ADO de sp_Creditos em frmSorteioRandomico

<badge>Corrigida por AUD-714</badge>

Data: 2026-12-30  
Branch: docs/aud-242-form-descriptor-20261228  
Fonte recuperada: `audit/dbbingo-origem-2004-20261215:decompiler/02_CODIGO_RECUPERADO/frmSorteioRandomico.frm`  
Blob SHA: `325dc3fa76db877deacc3b7f3f4dc51d362e2840`

## Correção

A descrição original do binder ADO estava substancialmente correta quanto ao bloco de Form_Load VA `004B4F50`: o campo `+0xA8` recebe um objeto COM, o comando recebe CommandType numérico 4 e CommandText `sp_Creditos`, e são criados seis parâmetros nomeados. A lacuna era a mistura desse bloco com a rotina distinta `Proc_15_48_4D7D70` VA `004D7D70`, que constrói metadados/descritores e contém outra ocorrência da mesma string.

A sequência ADO correta é detalhada em AUD-714, com VAs:
- CommandType setter: `004B5A0E`;
- CommandText setter: `004B5A67`;
- CreateParameter: `004B5B81`, `004B5D0C`, `004B5E97`, `004B6022`, `004B61B3`, `004B6341`;
- parâmetros: Cd_Jogador, Qt, Valor, ID, Obs, Cd_Usuario, respectivamente.

A tabela numérica anteriormente publicada corresponde ao bloco ADO de Form_Load, mas os valores finais dos parâmetros e a chamada Execute não foram encontrados. Não interpretar a ocorrência VA `004D872F` como binder: ela pertence ao vetor de descritores. AUD-714 é a referência completa e atual; esta nota preserva o histórico e corrige a distinção.
