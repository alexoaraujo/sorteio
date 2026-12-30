# AUD-638 — Inventário final de fontes VB6 versionados e lacunas do designer
Data: 2026-12-30

## Identidade
Repositório: `alexoaraujo/sorteio`
Branch: `docs/aud-242-form-descriptor-20261228`
HEAD verificado antes da escrita: `924df14f1e664104cf656decaeba76b14663dab6`
`main` esperada: `3486c9400db51205f512681472efee71cd3ae342`

## Método
Leitura da árvore Git recursiva no commit indicado, filtrando extensões de fonte/projeto VB6. A inspeção não executou o conteúdo dos arquivos nem carregou runtime legado.

## Arquivos encontrados
Fontes decompiladas/inventariadas:
- `Sorteio/decompile/Probe_Format_VB6_REV77.bas`, blob `4ac6b014e9502ec5caaa52089905391709ce1ce6`, 1.092 bytes.
- `Sorteio/decompile/Sorteio.bas`, blob `633dd994a7db6d281533b3d517be53262a5ba8e3`, 976.972 bytes.
- `Sorteio/decompile/Sorteio_inventariado_REV32_AN.bas`, blob `6d35f00ad2f341f3465159695195844a362f8d86`, 981.264 bytes.
- `Sorteio/decompile/Sorteio_inventariado_REV32_AO.bas`, blob `a3ab2aa6d170aa7345e71d2c6a63dec2b810dd0a`, 984.577 bytes.
- `Sorteio/decompile/Sorteio_reconstruido_REV32_AP.bas`, blob `852e5029c1d375b76fdedec2264be141956a926e`, 988.937 bytes.
- `Sorteio/decompile/Sorteio_reconstruido_REV32_AQ.bas`, blob `9ce69a0ca503c17f12af5dd7d2d695f462d77e68`, 994.791 bytes.

Projeto VB6 substituto:
- `reconstruction/sorteio_vb6/SorteioReconstrucao.vbp`, blob `8ceaf48a551ca1380d3016d512ba69f6bfe5a6ab`, 437 bytes.
- `reconstruction/sorteio_vb6/cSorteioRandomicoState.cls`, blob `f6bb944f1dca2bc8d109785e49f3ab083cb7dd56`, 1.252 bytes.
- `reconstruction/sorteio_vb6/frmMain.frm`, blob `7855ada17ebea70c2d98336af0543a89db4bf958`, 575 bytes.

## Lacunas objetivas
1. A árvore não contém arquivo `.frx`.
2. O único `.vbp` é o projeto substituto `SorteioReconstrucao.vbp`; não foi localizado um VBP original do aplicativo.
3. O único `.frm` é `frmMain.frm`, formulário neutro do shell substituto. Não foi localizado o designer original de `frmSorteioRandomico` ou `frmConfigGeralRodada`.
4. O único `.cls` é a classe parcial de estado substituta; não foi localizado um conjunto de classes originais recuperadas.
5. As seis listagens `.bas` são artefatos decompilados/inventariados, não equivalem a fontes canônicos de projeto nem recuperam por si só a estrutura visual, referências, typelib e identidade dos componentes.

## Conclusão e próximos passos
A árvore versionada sustenta auditoria estática das listagens e manutenção do shell substituto. Não sustenta restauração integral do projeto VB6 original nem compilação fiel do formulário. Para avançar, é necessário obter uma cópia legítima e verificável do projeto original, designers/FRX e referências/typelib correspondentes; então comparar os hashes e validar em ambiente VB6 isolado, sem executar o binário legado.

## Segurança
Nenhum executável legado, DLL, OCX ou ActiveX foi carregado. Nenhuma alteração de Registry, workflow, `main` ou `decompiler`. Nenhuma conexão SQL ou operação de banco. Nenhum código de produção foi alterado nesta auditoria.
