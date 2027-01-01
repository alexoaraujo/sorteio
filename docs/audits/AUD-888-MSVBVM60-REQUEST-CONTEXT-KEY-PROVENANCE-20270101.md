# AUD-888 — Origem do campo request+0x14 e resolução do contexto
Date: 2027-01-01
Branch: `reconstruction/vb6-source-parser-20261230`
Binary: bundled `MSVBVM60.DLL`, SHA-256 `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`
ImageBase: `0x66000000`

## 1. Escopo e método

Continua AUD-887, delimitando a proveniência de `request+0x14), os callers conhecidos de `660CA95C), o resolver `66007907) e o caller direto identificado de `66007BDA). Análise estática com Capstone 5.0.7 e pefile 2024.8.26. Nenhum binário foi executado.

## 2. Layout da requisição

Em `660CAC71), o construtor recebe os argumentos de requisição e, em `660CACB5–660CACBE), grava:
- arg2 em `request+0x08`;
- arg4 em `request+0x14`;
- arg3 em `request+0x0C`.

O campo relevante é copiado diretamente do quarto argumento do caller de `660CA95C). Em `66068D85), `push [request+0x14]` precede a chamada a `66007907).

## 3. Callers diretos de `660CA95C`

### 3.1 Caller `660CBC35`

No caller cujo bloco contém `660CBC35):
- `ESI=[EBP+8]` identifica a estrutura de entrada;
- `660CBB86–660CBB8F` carrega o ponteiro de `[ESI+0x18]` e zera o DWORD apontado por ele (não o próprio campo);
- `660CBBE6` grava em `[EBP-4]` esse mesmo ponteiro, isto é, o endereço do slot de saída;
- `660CBC29` passa `[EBP-4]` como quarto argumento de `660CA95C).

Assim, nesta rota, `request+0x14) recebe o ponteiro contido em `[ESI+0x18]). A comparação com o resultado de `660CC845) aplicado ao objeto em `[EBX+0x1C]) não demonstra, por si só, origem comum com o construtor do contexto.

### 3.2 Caller `660CE556`

Em `660CE54F–660CE556), a ordem de pushes mostra que o quarto argumento de `660CA95C) é `EDI). Logo, nessa rota, `request+0x14=EDI). A origem de EDI e sua equivalência com a chave entregue a `66007BDA) ainda não foram demonstradas.

### 3.3 Caller `660E37C9`

Em `660E37BB–660E37C9), o quarto argumento é `ESI); portanto, `request+0x14=ESI). Essa rota deriva ESI de `[EBP+0x0C]) no início do caller. Não há evidência suficiente, nesse bloco isolado, para igualar esse valor à chave de criação do contexto.

## 4. Semântica do resolver

`66007907):
1. recebe a chave como argumento em `[EBP+8]`;
2. consulta o holder associado a `0x6610E460), por meio de `6600355B`;
3. obtém o objeto retornado pelo helper de coleção;
4. compara a chave recebida com `[candidate+0x1C]) em `6600794E–66007951`;
5. retorna o candidato quando a comparação é satisfeita.

O helper `6600355B) lê `[ECX+8]); `6600355F) chama o método de liberação do objeto guardado em `[ECX]). Isso confirma que `66007907) procura um contexto registrado e valida a chave em `candidate+0x1C), mas não prova que o candidato seja o mesmo endereço do contexto guardado em `parser+0x10).

## 5. Relação com o construtor e caller de `66007BDA)

Em `66007BDA), os argumentos são encaminhados a `66007C30); no construtor, `66007CC1–66007CD8) grava o terceiro argumento encaminhado em `context+0x1C).

A busca de chamadas E8 relativas encontrou um caller direto em `66007ABC), dentro de `66007A6B). Nesse caller:
- o DWORD apontado pelo terceiro argumento da própria `66007A6B) é zerado em `66007A70–66007A7C);
- `66007B1F) é chamado para tentar obter um contexto existente, com retorno em `[EBP-8]`;
- se não houver contexto, `ESI), `[EBP+0x0C]) e `&[EBP-8]) são passados como args 1, 2 e 3 a `66007BDA) em `66007AB4–66007ABC);
- ao retornar com sucesso, o contexto é publicado em `*[EBP+0x10]) em `66007B0E–66007B14).

Portanto, nessa rota de criação, `context+0x1C) recebe o endereço do slot local `[EBP-8]) do caller `66007A6B), usado como variável de saída do próprio contexto. A busca de chamadas E8 diretas encontrou esse caller; chamadas indiretas ou wrappers adicionais não foram excluídos.

## 6. Conclusões e limites

**Confirmado:** `request+0x14) é cópia direta do quarto argumento de `660CA95C); `66068D85) usa esse campo como chave para `66007907); o resolver compara a chave com `candidate+0x1C); o construtor grava em `context+0x1C) o terceiro argumento encaminhado por `66007BDA); no caller direto identificado, esse terceiro argumento é o endereço de um slot local de saída.

**Ainda não confirmado:** identidade de ponteiro entre o contexto obtido pelo resolver e `parser+0x10); equivalência dos valores passados como quarto argumento nos callers de `660CA95C) com o slot local usado pelo caller de `66007BDA); ausência de manager/proxy intermediário; igualdade/proveniência do CLSID aninhado usado por `CoGetClassObject) com o GUID do descritor de startup.

Não fechar a questão de identidade do contexto nem marcar objetivos 6/7 como concluídos com base nesta auditoria.

## 7. Próximas verificações

1. Rastrear a escrita de `[ESI+0x18]) na rota `660CBC35), além da origem de EDI em `660CE556) e ESI em `660E37C9); comparar cada valor com o slot local de saída usado em `66007A6B`.
2. Seguir a publicação e aquisição do holder `0x6610E460+8) até provar (ou refutar) a identidade do objeto.
3. Comparar a origem do CLSID lido por `6606E3BC) com o GUID `3D5C6BF2-69A3-11D0-B393-00A0C9055D8E) do descritor, byte a byte e por fluxo de dados.
