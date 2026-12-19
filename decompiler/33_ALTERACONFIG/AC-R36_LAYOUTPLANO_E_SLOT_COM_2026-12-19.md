# AC-R36 — rastreamento de LayOutPlano (+0x54) e distinção de slot COM

Data: 2026-12-19  
Branch: decompiler  
Binário: `decompiler/utilitários/AlteraConfig.exe`  
Blob Git do PE: `4d85f6841e39be69c224c310b01ce9cf9d3063e3`  
Fonte: `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmConfigura.frm`

## 1. Campo de configuração no construtor

Em `Proc_0_6_40B130`:
- EBX recebe `arg_8` em `0x0040B210`;
- `LayOutPlano` é gravado como nome do elemento 16 em `0x0040B4B7`;
- `0x0040B4DF`: `lea edx, [ebx+0x54]`;
- `0x0040B4ED`: descritor `0x4008`;
- o elemento 17 do SAFEARRAY contém a referência ByRef ao campo `arg_8+0x54`.

Portanto, o campo de configuração `LayOutPlano` em `[EBX+0x54]` está confirmado estruturalmente.

## 2. Colisão aparente com chamada COM em +0x54

Em outro trecho, `0x00408855–0x0040885E`:
- `mov edx, arg_8`;
- `mov eax, [edx]`;
- `push arg_8`;
- `call [eax+0x54]`.

Nesse contexto, EAX é carregado do primeiro DWORD do objeto apontado por arg_8 e usado como base da chamada indireta. Logo, `[EAX+0x54]` é um slot de vtable (deslocamento dentro da tabela apontada pelo primeiro DWORD), e não o campo `[EBX+0x54]` do objeto de configuração construído em AC-R33.

As duas expressões têm o mesmo deslocamento numérico, mas bases e semânticas distintas:
- `[EBX+0x54]`: endereço de campo no objeto de configuração, dentro do construtor;
- `[EAX+0x54]`: entrada de vtable usada como destino de chamada COM, em outro procedimento.

Não há evidência que permita fundir esses dois objetos ou atribuir a chamada COM ao campo LayOutPlano.

## 3. Busca textual

A busca por `LayOutPlano` no arquivo desassemblado retornou uma ocorrência, no descritor do construtor. Não foi encontrado leitor/escritor independente identificado por nome. A busca textual não exclui acessos por offset, indireção, dispatch ou módulos externos.

## 4. Estado

| Questão | Estado |
|---|---|
| Campo `arg_8+0x54` no construtor | Confirmado |
| Associação com `LayOutPlano` | Confirmada |
| Slot COM `[EAX+0x54]` no trecho 0040885E | Confirmado como chamada indireta via vtable |
| Identidade/interface do receptor COM | Pendente |
| Leitor/escritor independente de LayOutPlano | Pendente |
| Relação entre o objeto de configuração e receptor COM | Não demonstrada |
| Consumidor do Variant global | Pendente |

Estado: `PARTIAL`.

## 5. Próxima etapa

AC-R37 — cruzar os quatro campos (+0x48, +0x4C, +0x50, +0x54) com descritores, dispatchers e runtime, preservando a distinção entre campos do objeto e slots de vtable. Continuar a identificação do invocador de `Proc_0_6_40B130` e do consumidor do Variant `0x0040E038`.

Preservação: somente leitura. Nenhum binário/DLL foi modificado, executado ou compilado; Registro do Windows não foi acessado.
