# REV32-U — ProjectInfo, área global do projeto e limites dos accessors

**Branch:** `decompiler`  
**Base:** `bea290ef7be8458502ecbb9c76d0b9d979444808` (REV32-T)  
**Binário:** `AlteraConfig.exe`, PE32 x86, 65.536 bytes, ImageBase `0x00400000`.  
**Fontes correlacionadas:** `VB6_METADATA.json`, `frmConfigura.frm`, `MARCO05_REV8_VTABLES.json`, REV32-R/S/T e PE bruto.  
**Preservação:** nenhum executável, fonte recuperado ou `modPersistencia.bas` foi alterado.

## 1. Escopo e método

Esta revisão reabriu o PE original da branch `decompiler` em Base64, decodificou-o e validou os offsets por seção antes de ler os campos. A análise foi limitada a:
- ProjectInfo em `004024A4`;
- ObjectInfo dos três objetos descritos na tabela VB6;
- bloco de dados associado a `frmConfigura`;
- referências ao endereço `0040E038`;
- descriptor passado ao runtime na inicialização de `0040E3CC`;
- evidência disponível para os accessors `+0x300` e `+0x304`.

Não se atribuiu nome semântico a campos cujo contrato não esteja documentado por instrução ou metadado inequívoco.

## 2. ProjectInfo e a área de dados

O cabeçalho VB6 já inventariado aponta para:
- ProjectInfo: VA `004024A4`;
- campo que contém o ObjectTable: VA `004024A8`, valor `00403C94`;
- campo `ProjectInfo +0x18`: valor `0040E008`.

A leitura direta do ObjectInfo de `frmConfigura` (VA `00402D80`) mostra:
- `ObjectInfo +0x18 = 00403CE8` (descriptor de `frmConfigura`);
- `ObjectInfo +0x1C = 0040E008`.

A mesma posição `+0x1C` dos outros ObjectInfo aponta para bases diferentes:
| Objeto | ObjectInfo | Campo +0x1C |
|---|---:|---:|
| frmConfigura | `00402D80` | `0040E008` |
| modVBGuard | `004022A8` | `0040E01C` |
| frmVBGuard | `004026E0` | `0040E04C` |

Isso confirma que `0040E008` é um endereço-base de dados associado à estrutura do projeto/objeto `frmConfigura`; a classificação mais específica como bloco de armazenamento estático do projeto é uma inferência ABI consistente com os demais ObjectInfo, não uma declaração nominal recuperada.

### 2.1 Relação com o array publicado

A aritmética é direta e confirmada:

```text
0040E008 + 0x30 = 0040E038
```

O produtor `Proc_0_6_40B130` (VA `0040B130`, slot `+0x710`) publica em `0040E038` o Variant SAFEARRAY de 20 elementos, organizado como dez pares nome/referência, conforme REV32-Q/R/T.

Portanto, o array não é um global sem contexto: seu endereço está dentro da região iniciada em `0040E008`, que também é referenciada por ProjectInfo e pelo ObjectInfo de `frmConfigura`.

**Limite:** a relação estrutural não prova como o runtime ou outro procedimento consome o array. A pesquisa no PE continua mostrando apenas uma referência absoluta a `0040E038`, no operando da instrução de publicação do produtor. Não foi localizado leitor direto. Um consumidor que obtenha a base por ProjectInfo/ObjectInfo e calcule `+0x30` permanece hipótese sem call-site/leitura demonstrada.

## 3. Verificação de referências e limites de leitura

No PE bruto:
- `0040E038`: um operando absoluto encontrado, correspondente à atribuição do produtor em `0040B58A`;
- `0040E008`: duas referências absolutas de dados, em `004024BC` e `00402D9C`;
- nenhuma dessas duas referências é, por si só, uma instrução consumidora do SAFEARRAY;
- a região `.data` inicia em RVA `0xE000`; `0040E008` está em RVA `0xE008`, e `0040E038` em RVA `0xE038`.

O estado correto é: **base e deslocamento confirmados; produtor/formato confirmados; consumidor não localizado**. Não declarar ausência absoluta de consumidor externo ou de leitura indireta.

## 4. Accessors +0x300 e +0x304

A releitura do .frm e do PE não forneceu uma tabela nominal independente que associe os dois slots aos nomes dos controles. Os nomes UTF-16 dos OptionButtons aparecem no binário, mas a presença das strings, sem uma ligação estrutural inequívoca entre cada string, o registro do controle e o slot, não fecha a associação.

Mantém-se a matriz:
| Slot | Estado | Conclusão permitida |
|---|---|---|
| `+0x300` | Inferência de alta confiança | Retorna o OptionButton cujo `Value` é lido em `+0xE0`; a identificação como `optLotoMania` é coerente com a ordem declarada e com o fluxo de perfil, mas não está provada por tabela nominal independente. |
| `+0x304` | Inferência | Provável accessor de `optLoto`, baseado na posição sequencial; nenhum call-site direto ou vínculo nominal independente foi localizado. |

O fluxo funcional permanece confirmado: o Boolean lido do objeto obtido por `+0x300` escolhe `LOTOMANIA` quando True e `LOTO` quando False. A atribuição nominal do objeto continua no nível de inferência.

## 5. Descriptor usado na criação do objeto 0040E3CC

A instrução de inicialização já correlacionada em `Form_Load` verifica o global `0040E3CC` e, quando necessário, chama o runtime com o descriptor em `00404534`.

A leitura do descriptor em bytes mostra:
- campos iniciais com ponteiros para estruturas próximas (`00404514` e `00404524`);
- GUID `{33AD4F79-6699-11CF-B70C-00AA0060D393}`;
- campos numéricos e texto UTF-16 adjacente, incluindo o nome `RecuperaRegistro` em região próxima.

Foram localizadas referências ao endereço `00404534` em vários call-sites do código. Contudo, a presença de um GUID e de uma string próxima não identifica por si só a coclasse concreta nem demonstra que a string seja o nome da classe instanciada. Não foi encontrada typelib privada declarada no `Project.vbp` que permita fechar a identidade.

Assim, permanecem confirmados:
- o global consultado: `0040E3CC`;
- o descriptor passado ao runtime: `00404534`;
- a cadeia posterior de chamadas em `Form_Load`, incluindo os slots `+0x14`, `+0xB8`, `+0xC0` e `+0xC8`.

Permanecem pendentes:
- nome da coclasse;
- interface/contrato nominal dos slots;
- significado dos três resultados de 16 bits usados na Caption.

Não rotular o objeto como componente de versão/identificação confirmado; essa descrição continua hipótese funcional.

## 6. Matriz de evidência atualizada

| Achado | Estado | Base |
|---|---|---|
| ProjectInfo em `004024A4` | Confirmado | VB6_METADATA e PE bruto |
| ProjectInfo `+0x18 → 0040E008` | Confirmado | Dword no PE |
| frmConfigura ObjectInfo `+0x1C → 0040E008` | Confirmado | Dword no PE |
| Outros ObjectInfo têm bases `0040E01C` e `0040E04C` | Confirmado | Dwords no PE |
| `0040E038 = 0040E008 + 0x30` | Confirmado | Aritmética de VA |
| `0040E038` recebe o SAFEARRAY do produtor | Confirmado | REV32-Q/R/T e PE |
| Consumidor de `0040E038` | Pendente | Nenhuma leitura comprovada |
| `+0x300 → optLotoMania` | Inferência alta | Fluxo + ordem .frm, sem tabela nominal independente |
| `+0x304 → optLoto` | Inferência | Ordem .frm, sem call-site |
| Descriptor `00404534` usado na criação de `0040E3CC` | Confirmado | Call-site em Form_Load |
| Coclass/slots de `0040E3CC` | Pendente | Descriptor ainda sem resolução nominal |

## 7. Impacto na reconstrução e preservação

- REV32-U corrige a descrição do array: `0040E038` está no bloco iniciado em `0040E008`, apontado por ProjectInfo e pelo ObjectInfo de `frmConfigura`.
- A descoberta não altera o contrato conhecido dos dez pares publicados.
- Nenhuma alteração foi feita em `modPersistencia.bas`.
- Não há equivalência comportamental diferencial demonstrada com o runtime VB6.

## 8. Próximo marco — REV32-V

1. Decodificar a árvore de recursos VB6 e os registros de controles do PE, tentando ligar os registros nominais dos OptionButtons aos accessors `+0x300` e `+0x304`.
2. Desmontar os consumidores de ProjectInfo/ObjectInfo e procurar cálculos de ponteiro que usem a base `0040E008`; só declarar consumidor de `0040E038` se uma leitura do Variant ou do SAFEARRAY for demonstrada.
3. Resolver o descriptor `00404534` contra as estruturas de classe/interface e verificar os call-sites dos slots `+0x14`, `+0xB8`, `+0xC0` e `+0xC8`.
4. Continuar os procedimentos e eventos restantes, mantendo `modPersistencia.bas` intocado até a equivalência integral.
