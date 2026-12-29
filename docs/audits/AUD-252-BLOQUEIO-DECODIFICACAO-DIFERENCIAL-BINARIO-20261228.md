# AUD-252 — Verificação de disponibilidade dos bytes e bloqueio da decodificação diferencial

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Alvos de análise:** descriptor `frmImgBola` (`0040CF40`), sub-bloco `00417EC4`; descriptor citado para `frmConfigGeralRodada` (`00419C8C`); inventário `Sorteio/decompile/Sorteio.txt`.  
**Binário de referência documentado:** SHA-256 `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`.

## 1. Objetivo

Executar a próxima etapa de AUD-251: avançar da matriz documental para a leitura diferencial dos descriptors e sub-blocos de `frmImgBola` e `frmConfigGeralRodada`, sem usar novas sessões do computador remoto.

## 2. Fontes revalidadas

Foram recuperados da branch de auditoria os relatórios AUD-242, AUD-244, AUD-249 e AUD-251, além do inventário completo `Sorteio/decompile/Sorteio.txt`.

O inventário confirma:
- `frmImgBola.Form_Load` em `00489790`;
- `frmConfigGeralRodada.Form_Activate` em `0047D770`;
- `frmConfigGeralRodada` também possui handlers de controles em `0047B960`, `0047BCB0`, `0047D3E0`, `00480660`, `004809A0`, `00480CE0`, `00481000`, `00481340` e `00481680`.

Os relatórios anteriores sustentam:
- `frmImgBola`: descriptor `0040CF40`, sub-bloco `00417EC4`, bloco apontado em `0041CA8C` e pool `0041831C`;
- `frmConfigGeralRodada`: descriptor citado em `00419C8C`, mas sem dump integral do sub-bloco e de eventual bloco de eventos nos artefatos consultados;
- AUD-249: estruturas contíguas devem ser delimitadas por seus próprios ponteiros; não inferir campos atravessando o limite do sub-bloco.

## 3. Teste de acesso ao binário versionado

Foi solicitado ao GitHub o conteúdo de `Sorteio/Sorteio.exe` na branch `main`, em codificação Base64, para leitura local em memória sem criar uma sessão remota.

A resposta recebida continha uma string Base64 de 1.232.623 caracteres. Esse comprimento não é múltiplo de quatro, condição necessária para uma representação Base64 completa e válida. A resposta, portanto, está truncada ou incompleta para fins de decodificação binária. A inspeção preliminar mostrou cabeçalho DOS, mas o ponteiro para o cabeçalho PE e os bytes seguintes não puderam ser validados. **Nenhum valor de descriptor ou DWORD foi aceito a partir dessa resposta parcial.**

O SHA-1 de blob Git retornado pelo GitHub identifica o objeto Git, mas não substitui o SHA-256 do arquivo e não comprova identidade byte a byte com o executável local. Não se comparou o tamanho da resposta parcial com o tamanho histórico do binário para inferir uma divergência real do artefato.

## 4. Resultado

A leitura diferencial dos bytes de `0040CF40`, `00417EC4` e `00419C8C` não foi concluída nesta etapa. Não há nova evidência binária para ampliar as conclusões de AUD-248/AUD-251.

Estado dos itens:
- **Confirmado por documentação anterior:** os endereços de descriptor/sub-bloco de `frmImgBola` e a existência do descriptor citado para `frmConfigGeralRodada`.
- **Confirmado por inventário:** os entrypoints listados na seção 2.
- **Não obtido nesta etapa:** dump validado dos bytes dos descriptors/sub-blocos, limites exatos, novos nomes de metadata, associação nome↔VA, índice de evento ou estrutura de dispatch.
- **Não inferido:** nenhum vínculo entre `0041CA8C` e tabela de eventos; nenhum vínculo entre handlers de `frmConfigGeralRodada` e registros binários.

## 5. Próximo passo necessário

Para retomar a decodificação, obter uma fonte binária íntegra e verificável sem truncamento: cópia local automaticamente montada, artefato de análise já disponível no Project, ou coleta remota em janela autorizada. Antes de interpretar os bytes, confirmar tamanho e SHA-256 do arquivo completo contra a identidade de referência. Depois:
1. mapear VAs para offsets usando a tabela de seções PE validada;
2. extrair os descriptors e sub-blocos em janelas limitadas, registrando bytes e limites;
3. seguir apenas ponteiros contidos em cada estrutura;
4. comparar metadata nominal com os handlers do inventário e validar os entrypoints por prólogo;
5. registrar separadamente evidência positiva, ausência na amostra e pontos não decodificados.

Não repetir a tentativa de interpretar a resposta Base64 incompleta. Não contornar limites de quota do Remote Commander.

## 6. Segurança e integridade

Esta etapa foi somente leitura de arquivos versionados e tentativa de recuperação do binário. Não houve execução de `Sorteio.exe`, conexão do aplicativo ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment, modificação do executável ou promoção para `main`. A branch de auditoria permanece isolada.
