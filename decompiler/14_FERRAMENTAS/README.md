# Ferramentas de análise COM/ActiveX

## analisar_typelib_msft.py

Extrai o recurso TYPELIB/MSFT dos dois OCXs e gera JSON com TypeInfos, IIDs, DISPIDs, VtableOffsets, ParamInfo, descritores de tipos, chamadas no listing do formulário e handlers privados UserControl_UnknownEvent_*.

### Execução

Na raiz do checkout:

\`\`\`bash
python decompiler/14_FERRAMENTAS/analisar_typelib_msft.py
\`\`\`

Para gravar um relatório:

\`\`\`bash
python decompiler/14_FERRAMENTAS/analisar_typelib_msft.py --out decompiler/14_FERRAMENTAS/relatorio_controles_com.json
\`\`\`

A ferramenta usa somente a biblioteca padrão do Python e não carrega/executa os OCXs. O parser preserva o descritor bruto; os aliases VB6/stdole conhecidos são aplicados aos dois controles recuperados. Os getters +039C e +03D0 são mapeamentos específicos deste formulário, confirmados pelos DISPIDs. A execução no ambiente de análise original continua recomendada.
