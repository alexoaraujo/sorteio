# AUD-642 — Releitura da diferença entre binder ADO e adapters de dbo.sp_SORTEIO
Data: 2026-12-30

## Identidade
Repositório: `alexoaraujo/sorteio`
Branch autorizada: `docs/aud-242-form-descriptor-20261228`
HEAD verificado antes da errata: `df99eef7d633426b28c1dfff9c4c121e02384b4c`

## Motivo da releitura
A comparação inicial dos arquivos atuais identificou diferenças literais entre o inventário do binder ADO e os adapters. Antes de classificá-las como defeitos, foram relidos os relatórios primários AUD-365 e AUD-570, que já reconciliam as três camadas. Esta errata substitui qualquer interpretação de que as diferenças, por si só, provem incompatibilidade.

## Evidências
1. AUD-365 recupera o binder ADO no VA `0x0049EF10`, com sete argumentos e a ordem:
   `ID_Rodada`, `BolaSorteada`, `Fl_Cancelar`, `Cd_Jogada`, `Qt_JogadoresParaBater`, `Cartela`, `FimRodada`.
2. AUD-365 registra `Fl_Cancelar` como adInteger/Input e `FimRodada` como adInteger/Output.
3. AUD-365 também compara o binder com a assinatura SQL exportada e registra a correspondência posicional `Fl_Cancelar` ↔ `@Cancelar int`, bem como `FimRodada adInteger` ↔ `@FimRodada smallint OUTPUT`.
4. AUD-570 separa explicitamente binder ADO, assinatura SQL e copyback VB6. Conclui que os adapters novos usam o tipo SQL observado, enquanto o copyback converte `FimRodada` a Boolean via `__vbaBoolVar`.
5. O C# e Python usam `@Cancelar` na chamada SQL e `smallint` para `@FimRodada`, em alinhamento com a assinatura SQL exportada, não com a representação ADO de nível cliente.

## Conclusão corrigida
- A diferença de nome `Fl_Cancelar` versus `@Cancelar` é uma diferença entre o nome ADO do binder e o nome formal SQL, já correlacionada posicionalmente em AUD-365/AUD-570. Não é evidência isolada de defeito nos adapters.
- A diferença `adInteger` versus `smallint` em `FimRodada` pertence a camadas distintas: metadado ADO legado, tipo formal SQL e conversão VB6 de copyback. Os adapters usam o tipo formal SQL e a conversão Boolean observada.
- Os testes AUD-640 validam a implementação atual do comando SQL, mas não substituem a evidência independente de AUD-365/AUD-570 nem demonstram execução real no provider.
- Portanto, esta revisão não recomenda alteração de nomes ou tipos no código. O achado é uma advertência de rastreabilidade e de como interpretar os testes, não um bug novo.

## Próxima ação
Manter os contratos em três camadas separados nos testes e documentos. Se houver teste adicional, ele deve afirmar explicitamente se verifica o binder ADO, a assinatura SQL ou o copyback VB6. A validação dinâmica de compatibilidade provider/servidor permanece pendente em ambiente isolado, conforme AUD-570.

## Segurança
Somente leitura estática de arquivos e relatórios versionados. Nenhuma conexão ou execução SQL, nenhum binário legado/DLL/OCX/ActiveX, nenhuma alteração de Registry. Nenhum código de produção alterado.
