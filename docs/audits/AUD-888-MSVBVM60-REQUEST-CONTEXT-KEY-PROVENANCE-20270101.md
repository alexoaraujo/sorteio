# AUD-888 — Origem do campo request+0x14 e resolução do contexto
Date: 2027-01-01
Branch: `reconstruction/vb6-source-parser-20261230`
Binary: bundled `MSVBVM60.DLL`, SHA-256 `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`
ImageBase: `0x66000000`

## 1. Escopo e método

Continua AUD-887, delimitando a proveniência de `request+0x14` nos três callers conhecidos de `660CA95C` e a semântica efetiva do resolver `66007907`. Análise estática com Capstone 5.0.7 e pefile 2024.8.26 sobre a DLL bundled. Nenhum binário foi executado.

## 2. Layout da requisição

Em `660CAC71`, o construtor recebe os argumentos de requisição e, em `660CACB5–660CACBE`, grava:
- arg2 em `request+0x08`;
- arg4 em `request+0x14`;
- arg3 em `request+0x0C`.

O campo relevante, portanto, não é calculado dentro do resolver: é copiado diretamente do quarto argumento do caller de `660CA95C`. Em `66068D85`, `push [request+0x14]` precede a chamada `66007907`.

## 3. Callers diretos e valores-fonte

### 3.1 Caller `660CBC35`

No caller cujo bloco contém `660CBC35`:
- `ESI=[EBP+8]` identifica a estrutura de entrada;
- `660CBB76` zera `[ESI+0x18]`;
- `660CBBE6` grava em `[EBP-4]` o endereço armazenado em `[ESI+0x18]`;
- `660CBC29` passa `[EBP-4]) como quarto argumento de `660CA95C`.

Assim, nesta rota, `request+0x14` recebe o valor do campo `[ESI+0x18]` da estrutura de entrada, inicialmente zerado e sujeito à atualização posterior por rotinas que ainda precisam ser rastreadas. O bloco também compara esse valor com o resultado de `660CC845` aplicado ao objeto em `[EBX+0x1C]`, mas essa comparação não demonstra por si só a origem comum com o construtor do contexto.

### 3.2 Caller `660CE556`

Em `660CE54F–660CE556`, a ordem de pushes mostra que o quarto argumento de `660CA95C` é `EDI`. Logo, nessa rota, `request+0x14=EDI). A rotina compara antes `[EBP+0x18]` com o resultado de `660CC845`, mas ainda falta provar a proveniência de EDI e sua equivalência com a chave entregue a `66007BDA`.

### 3.3 Caller `660E37C9`

Em `660E37BB–660E37C9`, o quarto argumento é `ESI`; portanto `request+0x14=ESI). Essa rota deriva ESI de `[EBP+0x0C]` no início do caller. Não há evidência suficiente, neste bloco isolado, para igualar esse valor à chave de criação do contexto.

## 4. Semântica do resolver

`66007907`:
1. recebe a chave como argumento em `[EBP+8]`;
2. consulta o mecanismo de busca associado ao holder em `0x6610E460), por meio de `6600355B`;
3. obtém o objeto retornado pelo helper de coleção;
4. compara a chave recebida com `[candidate+0x1C]` em `6600794E–66007951`;
5. retorna o candidato quando a comparação é satisfeita.

O helper `6600355B` apenas lê `[ECX+8]`; `6600355F` chama o método de liberação do objeto guardado em `[ECX]). Isso confirma que `66007907` procura um contexto registrado e valida a chave em `candidate+0x1C`, mas não prova que o candidato seja o mesmo endereço do contexto guardado em `parser+0x10`.

## 5. Relação com o construtor de contexto

Em `66007BDA`, a chamada a `66007C30` encaminha os argumentos e, no construtor, `66007CC1–66007CD8` grava:
- o campo `context+0x10` a partir do argumento correspondente ao header;
- `context+0x1C` a partir do terceiro argumento encaminhado.

Isso estabelece a origem estrutural de `candidate+0x1C`, mas não a identidade entre esse argumento e os valores dos callers de `660CA95C`. É necessário rastrear os callers de `66007BDA` e a inicialização dos valores de `[ESI+0x18]`, EDI e ESI nas três rotas.

## 6. Conclusões e limites

**Confirmado:** `request+0x14` é cópia direta do quarto argumento de `660CA95C`; `66068D85` usa esse campo como chave para `66007907`; o resolver compara a chave com `candidate+0x1C`; o construtor de contexto grava `context+0x1C` a partir do terceiro argumento encaminhado por `66007BDA`.

**Ainda não confirmado:** identidade de ponteiro entre o contexto obtido pelo resolver e `parser+0x10); equivalência da chave nos callers de `660CA95C) com o terceiro argumento de `66007BDA); ausência de manager/proxy intermediário; igualdade/proveniência do CLSID aninhado usado por `CoGetClassObject` com o GUID do descritor de startup.

Não fechar a questão de identidade do contexto nem marcar objetivos 6/7 como concluídos com base nesta auditoria.

## 7. Próximas verificações

1. Enumerar callers diretos e indiretos de `66007BDA`, reconstruindo a origem do terceiro argumento.
2. Rastrear a escrita de `[ESI+0x18]` na rota `660CBC35`, além da origem de EDI em `660CE556` e ESI em `660E37C9`.
3. Seguir a publicação e aquisição do holder `0x6610E460+8` até provar (ou refutar) a identidade do objeto.
4. Comparar a origem do CLSID lido por `6606E3BC` com o GUID `3D5C6BF2-69A3-11D0-B393-00A0C9055D8E` do descritor, byte a byte e por fluxo de dados.

## 7. Caller direto identificado de `66007BDA`

A busca de chamadas E8 relativas na DLL encontrou um caller direto em `66007ABC`, dentro de `66007A6B`. O caller executa:
- zera o DWORD apontado pelo terceiro argumento da própria `66007A6B` (`66007A70–66007A7C`);
- chama `66007B1F` para tentar obter um contexto existente e guarda o retorno em `[EBP-8]`;
- se não houver contexto, passa `ESI` (arg1), `[EBP+0x0C]` (arg2) e `&[EBP-8]` (arg3) a `66007BDA` (`66007AB4–66007ABC`);
- ao retornar com sucesso, publica o contexto em `*[EBP+0x10]` (`66007B0E–66007B14`).

Pela passagem de argumentos em `66007BDA`, o terceiro argumento original é encaminhado a `66007C30`; o construtor grava esse valor em `context+0x1C` (`66007CC1–66007CD8`). Portanto, nesta rota de criação, `context+0x1C` é o endereço do slot local `[EBP-8]` do caller `66007A6B`, usado como variável de saída do próprio contexto. Isso é evidência mais específica que a descrição genérica da seção 5, mas não prova que esse slot seja igual aos valores passados como quarto argumento nos callers de `660CA95C`. A busca de chamadas E8 diretas encontrou este caller; chamadas indiretas ou wrappers adicionais não foram excluídos.

## 8. Próximas verificações

1. Rastrear a escrita de `[ESI+0x18]` na rota `660CBC35`, além da origem de EDI em `660CE556` e ESI em `660E37C9`; comparar cada valor com o slot local de saída usado em `66007A6B`.
2. Seguir a publicação e aquisição do holder `0x6610E460+8` até provar (ou refutar) a identidade do objeto.
3. Comparar a origem do CLSID lido por `6606E3BC` com o GUID `3D5C6BF2-69A3-11D0-B393-00A0C9055D8E` do descritor, byte a byte e por fluxo de dados.
