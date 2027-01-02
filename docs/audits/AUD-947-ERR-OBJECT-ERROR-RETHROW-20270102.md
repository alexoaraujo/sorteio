# AUD-947 — _ErrObject.Number e _ErrObject.Raise

**Data:** 2027-01-02  
**Branch:** `reconstruction/vb6-source-parser-20261230`  
**Executável:** `Sorteio/Sorteio.exe` — SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`  
**TypeLib:** Visual Basic for Applications 6.0, `vba6.dll` — SHA-256 `a5253ed1dfd8a1affd26fa5eaddf0c6c1c93d9faf5155b23f308ea7d349d2a34`

## 1. Identidade da interface

O GUID gravado no executável em `004188D4` é `A4C466B8-499F-101B-BB78-00AA00383CBB`. O registro COM identifica esse IID como `_ErrObject`, associado à TypeLib `{000204EF-0000-0000-C000-000000000046}`, Visual Basic for Applications 6.0.

A extração estática de `vba6.dll` confirma o TypeInfo `_ErrObject` (13 métodos, vtable de 80 bytes) e as assinaturas:

| Slot | Membro | Assinatura |
|---:|---|---|
| 0x1C | Number | PROPERTYGET, saída `ByRef I4` |
| 0x44 | Raise | FUNC, Number I4 + quatro parâmetros VARIANT opcionais |
| 0x48 | Clear | FUNC |
| 0x4C | LastDllError | PROPERTYGET, saída `ByRef I4` |

## 2. Correlação nativa

A rotina solicita o objeto Err através de `rtcErrObj` em `004D051C` e `004D056E`. Os objetos são guardados com `__vbaObjSetAddref`.

### Leitura de Err.Number

Em `004D059B`, o receiver executa slot `0x1C`. O código passa `[EBP-0xCC]` como parâmetro de saída, exatamente como exige a assinatura TypeLib de `Number`.

### Reexecução com Err.Raise

Em `004D0605`, o receiver executa slot `0x44`. A chamada recebe:

1. Number = valor recuperado em `[EBP-0xCC]`;
2. Source = ausente;
3. Description = ausente;
4. HelpFile = ausente;
5. HelpContext = ausente.

Os quatro argumentos opcionais são construídos como VARIANT `VT_ERROR (10)`, com `scode=0x80020004` (`DISP_E_PARAMNOTFOUND`). O HRESULT de ambas as chamadas é verificado com o IID `_ErrObject`.

## 3. Interpretação

Os dois callsites antes classificados apenas como “sem correspondência no catálogo ADO” agora estão identificados como chamadas do runtime VB6:

- `004D059B`: `Err.Number`;
- `004D0605`: `Err.Raise`.

O caminho recupera o número do erro atual e o relança. Os quatro argumentos opcionais não são explicitamente preservados; os valores Source, Description, HelpFile e HelpContext ficam a cargo dos defaults do runtime.

### Reconciliação dos 12 callsites da rotina

| Classificação | Quantidade |
|---|---:|
| ADO exato por VA e slot | 1 |
| Runtime VB6 `_ErrObject` mapeado | 2 |
| Ainda não classificados | 9 |
| **Total** | **12** |

**Atualização posterior (AUD-949):** os nove callsites que ainda estavam sem classificação na data desta auditoria foram resolvidos por receiver def-use e TypeLib. O mapa consolidado atual classifica os 12/12 calls: oito Recordset15, Fields15.Item, Field20.Value, _ErrObject.Number e _ErrObject.Raise. Somente Recordset15.Open tem join exato por VA no catálogo ADO histórico.

## 4. Pendências

- Mapear os nove callsites restantes por receiver, interface e assinatura.
- Reconstruir o restante do fluxo de cleanup/resume após `Err.Raise`.
- Recuperar os valores Source/Description que o runtime produz quando os argumentos opcionais são omitidos.
