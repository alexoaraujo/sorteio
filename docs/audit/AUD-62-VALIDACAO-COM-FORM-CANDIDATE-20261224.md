# AUD-62 — Validação de ativação COM e resultado do candidato de formulário
Data: 2026-12-24

## Escopo
Complemento de leitura e teste de ativação COM em processo x86. Nenhuma chave COM foi modificada. O teste de ativação foi encerrado ao encontrar uma chamada que não retornou no prazo de observação.

## Ativação COM x86
Um script VBScript executado pelo `C:\\Windows\\SysWOW64\\cscript.exe` chamou `CreateObject`:
- `Threed.SSPanel`: HRESULT/Err.Number 0, ativação retornou.
- `Threed.SSCommand`: HRESULT/Err.Number 0, ativação retornou.
- A execução parou durante a tentativa seguinte `Apex.Time6.6`; o processo de teste foi terminado. Não há resultado conclusivo de ativação para os controles Apex, DataWidgets, Cartela15, Painel ou Grid.

Isso confirma que os servidores COM Threed conseguem ser ativados fora do designer VB6. Portanto, a falha do VB6 ao carregar os controles Threed não é explicada por ausência simples de registro COM. Persistem hipóteses de incompatibilidade de metadados de formulário/FRX, licença de design-time ou detalhes de referência da biblioteca.

## Candidato de formulário
O candidato isolado contém as referências TypeLib corrigidas, mas o log gerado em `forms_candidate\\frmDtIniSorteio.log` ainda informa que Threed.SSPanel, Threed.SSCommand, TDBTime6.TDBTime e TDBDate6.TDBDate não foram carregados como classes de controle. Logo, a normalização inicial das declarações não resolveu o carregamento. Não foi produzido executável.

## Próximas verificações
1. Inspecionar estrutura dos blocos OLEObjectBlob nos FRX e correlacionar CLSID persistido com a CoClass real.
2. Verificar licenças de design-time e metadados de versão das TypeLibs sem alterar o Registro.
3. Validar os controles em projeto VB6 mínimo e isolado, usando o instalador/ambiente de desenvolvimento apropriado.
4. Não aplicar alias ProgID, criar licenças ou editar registros manualmente no host.

## Estado
- Ativação COM Threed: PASS em processo x86.
- Carregamento Threed no designer VB6: FAIL.
- Candidato de normalização de FRM: FAIL; requer nova hipótese.
- DataEnvironment designer: ausente.
- Build integral: bloqueado.
- Originais preservados.
