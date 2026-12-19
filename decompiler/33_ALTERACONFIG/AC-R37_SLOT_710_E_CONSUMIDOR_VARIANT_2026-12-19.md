# AC-R37 — correlação dos campos, slot VB6 +0x710 e fronteiras do Variant global

Data: 2026-12-19  
Branch: decompiler  
PE: `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/AlteraConfig.exe`  
Git blob: `4d85f6841e39be69c224c310b01ce9cf9d3063e3`  
Fontes: `frmConfigura.frm`, `frmVBGuard.frm`, `modVBGuard.bas`, `ANALISE_FORENSE.md`, `Project.vbp`.

## 1. Nova correlação: slot +0x710

A análise forense do projeto já registra a tabela de slots customizados de `frmConfigura` e resolve:
- `+0x6F8` → `CRIPTO`, VA `0x0040A5B0`;
- `+0x6FC` → `cmdOk_Click`, VA `0x004071F0`;
- `+0x700` → `Form_Load`, VA `0x00408430`;
- `+0x704` → `RecuperaRegistro`, VA `0x00408BA0`;
- `+0x708` → `optLoto_Click`, VA `0x0040AB30`;
- `+0x70C` → `optLotoMania_Click`, VA `0x0040AE30`;
- `+0x710` → corpo `0x0040B130`, rótulo recuperado `Proc_0_6_40B130`.

Portanto, a associação de `Proc_0_6_40B130` ao slot de classe `frmConfigura+0x710` está resolvida estaticamente. O nome Proc_0_6_40B130 é um rótulo gerado por endereço, não um nome-fonte original certificado.

Isso corrige a interpretação anterior de “invocador desconhecido”: o membro e sua posição na tabela de slots são conhecidos. Ainda não está identificado o chamador concreto que solicita esse membro, nem a sequência runtime de dispatch que o alcança.

## 2. Matriz reconciliada dos dez pares

O produtor em `0x0040B130` monta 20 elementos (índices 0–19) em pares nome/referência. Os endereços dos campos são relativos à instância recebida em `arg_8`, copiada para EBX em `0x0040B210`.

| Índices | Chave | Offset | Tipo do descritor |
|---:|---|---:|---|
| 0–1 | Nm_Server | +0x34 | 0x4008 |
| 2–3 | Nm_Database | +0x38 | 0x4008 |
| 4–5 | User | +0x3C | 0x4008 |
| 6–7 | Password | +0x40 | 0x4008 |
| 8–9 | StrConexao | +0x44 | 0x4008 |
| 10–11 | AbreDialogoImpressao | +0x48 | 0x4008 |
| 12–13 | ImprimeNotaAbaixoColorida | +0x4C | 0x4008 |
| 14–15 | PathFotos | +0x50 | 0x4008 |
| 16–17 | LayOutPlano | +0x54 | 0x4008 |
| 18–19 | Cd_Cliente | +0x58 | 0x4002 |

Os quatro offsets de parâmetros adicionais estão materializados no construtor em:
- +0x48: `0x0040B3C8`;
- +0x4C: `0x0040B422`;
- +0x50: `0x0040B482`;
- +0x54: `0x0040B4DF`.

Os quatro campos adicionais são descritos por BYREF BSTR (0x4008) no mapa, enquanto `Cd_Cliente` usa 0x4002. O tipo do descritor indica o tipo referenciado; não autoriza concluir que esses valores sejam todos usados como texto na interface ou persistidos em Registro.

## 3. Limite do consumidor global

A sequência final do produtor:
- `0x0040B575`: `rtcArray`;
- `0x0040B586`: endereço do Variant local;
- `0x0040B589`: endereço global `0x0040E038`;
- `0x0040B58E`: `__vbaVarMove`.

A busca literal anterior encontrou uma ocorrência absoluta do endereço global, no produtor. O documento forense também declara zero consumidores globais confirmados na varredura linear documentada.

Isso não demonstra ausência de consumidores indiretos: um dispatcher genérico pode obter o Variant por estado/estrutura, ou o runtime pode processar o membro via metadados. Nenhum consumidor concreto de `0x0040E038` foi demonstrado nesta etapa.

## 4. Separação dos caminhos de frmVBGuard

A evidência forense distingue:
- global `0x0040E054`: referência ao objeto `frmVBGuard` usada por caminhos de `SetProgrammerData`, `ErrDetails` e outros membros;
- global `0x0040E038`: Variant array publicado por `frmConfigura+0x710`.

O chamador em `modVBGuard.Proc_1_0_40B5D0` constrói um array local e chama `frmVBGuard.SetProgrammerData` pelo slot `+0x6F8`. O corpo de SetProgrammerData usa duas posições do array recebido e copia valores para campos internos +0x34/+0x38. O relatório forense explicita que esse caminho não lê `0x0040E038`.

Assim, não confundir:
1. o array local enviado a SetProgrammerData;
2. o global de referência de frmVBGuard (`0x0040E054`);
3. o Variant de dez pares de frmConfigura (`0x0040E038)).

## 5. Persistência dos quatro parâmetros adicionais

A análise forense informa que os campos +0x48/+0x4C/+0x50/+0x54 aparecem como campos da instância no produtor, mas não como leituras/gravações nos caminhos `cmdOk_Click` ou `RecuperaRegistro`. O Form_Load e os eventos de seleção chamam RecuperaRegistro; a rotina recupera os cinco campos de conexão e campos de EMail, não os quatro parâmetros adicionais. `cmdOk_Click` persiste conexão, EMail e metadados, não esses quatro campos.

O mesmo documento delimita que o consumidor `IniVarConexao` no Sorteio.exe não foi provado consumidor de `0x0040E038` nem dos quatro parâmetros adicionais. Portanto, não atribuir a esses quatro campos um efeito funcional final ainda não observado.

## 6. Estado por questão

| Questão | Estado AC-R37 |
|---|---|
| Estrutura do array (20 elementos) | Confirmada |
| Dez pares nome/campo | Confirmados estruturalmente |
| Slot de classe `frmConfigura+0x710` → `0x0040B130` | Resolvido estaticamente |
| Publicação em `0x0040E038` | Confirmada |
| Consumidor concreto de `0x0040E038` | Pendente |
| Chamador concreto do slot +0x710 | Pendente |
| Uso funcional dos quatro parâmetros adicionais | Pendente |
| Relação com EVENT_SINK | Não demonstrada |
| Equivalência runtime | Não certificada |

Estado: `PARTIAL`.

## 7. Próxima etapa

AC-R38 — consolidar frmConfigura com trilha explícita de evidência e separar:
- caminho de Registro VB6 (Conexao/EMail);
- método de classe `frmConfigura+0x710` e mapa Variant;
- objeto/dispatch COM e EVENT_SINK;
- parâmetros adicionais sem consumidor funcional identificado.

Depois, abrir AC-R39 para busca de dispatch genérico/runtime e de eventuais consumidores externos sem pressupor que o consumidor seja Sorteio.exe ou frmVBGuard.

Preservação: leitura de arquivos versionados e documentação. Nenhum PE/DLL foi modificado, executado ou compilado; Registro do Windows não foi acessado.
