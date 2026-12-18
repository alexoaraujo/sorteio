# Interface profissional — protótipo SORTEIO

Data: 18/12/2026  
Branch: `decompiler`  
Commit do protótipo: `24893184fc4749a9413dc7ef74a4db123601774e`

## Objetivo

Apresentar uma camada visual desktop mais organizada, inspirada em aplicações profissionais do Windows, sem modificar a lógica reconstruída, binários, checkpoints, formulários originais ou persistência.

## Artefato

- [Protótipo HTML navegável](prototipo-interface-profissional.html)
- Arquivo autocontido: HTML, CSS e JavaScript nativo; sem dependências externas.
- Layout adaptável a desktop e telas menores.
- Menus superiores, navegação lateral com ícones, barra de ferramentas, abas, painéis, indicadores, tabelas, filtros locais, botões e barra de status.
- Páginas conceituais: Visão geral, Rodadas, Programação, Cartelas, Premiação, Configurações e Auditoria.

## Correspondência com evidências recuperadas

| Área do protótipo | Evidência existente | Tratamento |
|---|---|---|
| Configurações | `frmConfigGeralRodada.frm` | Agrupa valores de cartela, série, linha, bingo, acumulado, bola máxima e tipos em painéis. |
| Programação | `frmProgramacao.frm` | Organiza período, horários, parâmetros, grade de registros e indicadores em uma tela tabular. |
| Cartelas | Inventário de formulários e rotinas recuperadas | Tela conceitual; campos e estados de exemplo não são contrato confirmado. |
| Premiação | Documentação funcional e rotinas recuperadas | Exibição conceitual; não implementa nem altera cálculo de prêmio. |
| Auditoria | Documentos AUD e inventário de evidências | Separação visual de histórico; registros da tela são fictícios. |

## Limites e segurança

- Todos os números, datas, valores e linhas de tabela apresentados são **dados fictícios**.
- Nenhum botão inicia rodada, sorteia bola, marca cartela, calcula prêmio, grava configuração ou altera estado de negócio.
- Nenhuma conexão SQL, chamada COM/ActiveX, acesso ao Registro ou leitura de credenciais é feita.
- Os filtros e navegação operam apenas no conteúdo estático já renderizado.
- O protótipo não é um formulário VB6 compilável nem substitui os formulários originais.
- Não há certificação de equivalência funcional ou visual com o sistema legado.

## Próxima etapa técnica

1. Revisar a arquitetura visual e aprovar a hierarquia de navegação.
2. Para cada tela, construir matriz de controles: nome visual, controle legado correlato, fonte de evidência, estado de reconstrução e ação autorizada.
3. Implementar adaptadores de apresentação desacoplados das rotinas de negócio.
4. Somente depois de contratos e testes sintéticos, avaliar a implementação nativa ou a camada moderna definitiva.

**Regra de preservação:** não substituir os arquivos `.frm`, `.frx`, executáveis, DLLs ou checkpoints existentes nesta etapa.
