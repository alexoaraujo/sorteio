# Revisão COM VBGuard e inventário estrutural restante

Base 180074a30a940aec42158dd03ea402e7b2266d3b. PE main Sorteio/Sorteio.exe blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49, image base 00400000. GUIDs e 12 recortes de seis bytes lidos diretamente. Referências externas: https://sandsprite.com/blogs/index.php?pid=498&uid=7&year=all (runtime App vtable) e https://gist.github.com/wqweto/2ed92644768663e3e218333747d4ae1a (TypeLib resource ID 3 de MSVBVM60.DLL). Não é extração da TypeLib instalada nesta máquina.

## Contratos por receptor
- 00419C7C IID FCFB3D22-A0FA-1068-A738-08002B3371B5 VBGlobal; 00419C8C COMDEF, não IID. +14 App.get.
- 0041A7A0 IID 33AD4F79-6699-11CF-B70C-00AA0060D393 _App: +E8 LegalCopyright.get, +50 Path.get, +58 EXEName.get.
- 0041CDB0 IID 33AD4EE1-6699-11CF-B70C-00AA0060D393 _TextBox: +A0 Text.get, +A4 Text.put.
- 0042360C IID 33AD4EF1-6699-11CF-B70C-00AA0060D393 _CommandButton: +8C Enabled.put, +174 ToolTipText.put.
- _Form IID de referência 33AD4F39-6699-11CF-B70C-00AA0060D393, +2B8 (índice 174) PrintForm. No PE 00422B7C é IID próprio D49C70ED-68CA-4721-9266-53697EED70A8; chamada em 004DA9A3 é compatível com prefixo _Form, mas layout custom não validado diretamente. Não confundir a identidade do IID próprio com _Form.
- Accessors do formulário +314 (004D9D20/004DA8DD) candidato TxtErro, +30C (004D9D6B) candidato TxtCondErro, +304 (004DAA9B) candidato cmdEmail. Tipos e uso fortemente corroborados; nomes específicos ainda dependem de tabela de controles/accessors própria. Sem resolução definitiva destes três.

## 004D96F0
Primeira aquisição +14/+E8 em 004D9787/004D97AB, comparação com vazio 004D97D2 e salto 004D97FB. Segunda aquisição independente 004D9827/004D984B; Split usa a segunda string. Modelo injeta duas strings e contador de leituras; não consulta App real nem valores do executável. Mantém parser genérico anterior e não certifica mudança concorrente ou HRESULT. 004D9C99 agora associado a App.EXEName, 004DA3B4 a App.Path. Testes de nomes são verificações de contrato declarativo, não prova dinâmica do ABI.

## Inventário estrutural
CSV 00_INVENTARIO/INVENTARIO_ESTRUTURAL_SENHA.csv cobre os dez endereços restantes. Export basSenhaMes blob 0d729dbdc92e46d1cf0e4c05b6d4474af10c273c e frmSenhaMes blob e38dec5408b03b7ed44fd5655a95d02c7be34db7. Contagens do listing, não de instruções verificadas byte a byte. Stack cleanup inclui Me quando aplicável; observed_arg_slots é contagem de nomes arg_ distintos, não número de parâmetros de alto nível. 0048F850 tem cleanup 12 e dois slots nomeados observados; assinatura permanece indeterminada. Mantidos nomes exportados e status rastreado_sem_traducao. Não foi recuperada lógica de autenticação, segredos ou implementação de chaves; inventário não aumenta cobertura funcional.

15 novas verificações previstas. Nenhuma execução COM, compilação VB6, PE, autenticação ou efeito externo. Status dos 142 preservado, 132 abordados, 10 inventariados estruturalmente sem tradução.
