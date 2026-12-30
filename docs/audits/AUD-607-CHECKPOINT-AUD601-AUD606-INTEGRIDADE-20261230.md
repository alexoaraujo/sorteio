# AUD-607 — Checkpoint AUD-601–AUD-606 e integridade da branch

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: dd829b5dddeab786025a391934dbff5cb30c969a

## Objetivo

Consolidar as revisões do projeto VB6 parcial, do vetor de bolas e dos vetores RNG. Confirmar presença dos relatórios, HEADs e isolamento da main.

## Relatórios

Os seis relatórios AUD-601 a AUD-606 estão presentes na pasta docs/audits, sem lacunas. Os blob SHAs foram consultados diretamente na árvore da branch.

## Conclusões técnicas

1. O projeto VB6 versionado é um shell Standard EXE mínimo: um VBP, um FRM vazio e um CLS DTO parcial; não há FRX ou designers originais (AUD-601).
2. Os três membros do DTO têm suporte estático: ID_Rodada (+0x70), QtBolaSorteada (+0x9C), NBolaAtual (+0xA0). O tipo Long de ID_Rodada é a representação compatível com o contrato ADO de 32 bits, não uma declaração fonte recuperada (AUD-602).
3. O descriptor/membro matBolasSorteadas (+0x84) é distinto do ponteiro de dados observado em +0x90. C#/Python modelam 90 strings sem reproduzir o layout COM; o DTO VB6 não contém o vetor (AUD-603).
4. O mapeamento de índice Fix(Single(i)*r)+1 está confirmado pela constante float32 1.0 em 004090DC e pela sequência FPFix + soma + conversão a Integer (AUD-604).
5. Os vetores sem Randomize e com Timer fixo são cenários diferentes e estão identificados corretamente nos testes e READMEs (AUD-605).
6. O self-test C# agora verifica que o contador permanece em 91 após a tentativa de 91ª leitura, alinhado ao teste Python (AUD-606).

## Alteração de código

Única alteração desta linha:
- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Program.cs
- commit 9931637e271be7a5351c9344bd42924db1f3d8ef
- blob a4fb5d706c24d5960d3491dbff1a3b2adaed9fe3
- 184 linhas
- readback integral confirmado.

A alteração reforça somente o self-test. Não modifica lógica de produção, RNG, persistência ou regras de negócio.

## Integridade Git

HEAD da branch autorizada:
- dd829b5dddeab786025a391934dbff5cb30c969a

HEAD main:
- 3486c9400db51205f512681472efee71cd3ae342

main permaneceu inalterada. Nenhum merge, promoção, reset ou force-push ocorreu.

## Pendências

- executar Python compileall/unittest e C# build/self-test em staging isolado autorizado;
- validar em runtime nativo .NET 8;
- obter fontes/designer/FRX originais VB6 ou evidência independente;
- obter evidência adicional para layout real do runtime VB6 e semântica de slots COM desconhecidos;
- manter Ghidra body ownership e origem de arg_C em HOLD até evidência primária.

## Decisão

Checkpoint íntegro. Não repetir análises já fechadas nem promover inferências. Próxima atividade de valor é revisar os projetos de teste e confirmar que os comandos de staging usam apenas fontes locais e não ativam adaptadores SQL; a execução permanece pendente de autorização.

## Segurança

Nenhum build/teste foi executado nesta etapa. Nenhum workflow foi disparado. Nenhum EXE/DLL/OCX/ActiveX foi iniciado/carregado. Nenhuma conexão SQL/Neon foi aberta. Nenhuma procedure/DML foi executada.

## Próxima etapa — AUD-608

Revisar configuração dos projetos Python/C# e a separação entre self-test e adaptadores SQL; verificar dependências e caminhos de import/restore, sem instalar pacotes, executar build ou iniciar processos.
