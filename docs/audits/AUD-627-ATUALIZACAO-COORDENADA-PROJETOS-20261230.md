# AUD-627 — Atualização coordenada dos projetos VB6, C# e Python
Data: 2026-12-30

## Escopo e segurança
Atualização coordenada dos três projetos de reconstrução, com foco em testes, rastreabilidade e limites arquiteturais. Branch autorizada: `docs/aud-242-form-descriptor-20261228`.
HEAD antes do relatório: `1b88312e0b762956af27f3b87d5f1e10193cee55`.
`main` observada: `3486c9400db51205f512681472efee71cd3ae342`.

Não foram executados SQL, procedures, DML ou conexão com banco. Nenhum executável legado, MSVBVM60.DLL, OCX ou ActiveX foi carregado. Registry e workflows não foram alterados.

## VB6 — shell preservado e documentação atualizada
- `reconstruction/sorteio_vb6/README.md`: blob `9b28438a9dc8a0453fed142d1e2ef30ec645c3bf`, 89 linhas.
- O README incorpora AUD-622/AUD-627 e reafirma que o projeto é um shell Standard EXE mínimo, sem controles/handlers/timers/COM inferidos.
- VBP, frmMain e cSorteioRandomicoState foram relidos; hashes permanecem `8ceaf48a551ca1380d3016d512ba69f6bfe5a6ab`, `7855ada17ebea70c2d98336af0543a89db4bf958` e `f6bb944f1dca2bc8d109785e49f3ab083cb7dd56`.
- Nenhuma lógica VB6 foi inventada. Compilação/IDE VB6 permanece pendente da recuperação do designer/FRX e contratos COM originais.

## C# — self-test ampliado
- `Sorteio.Frame4D0750/Program.cs`: commit `498d4f5e190926603ca9249450cb08f4315f446e`, blob final `bfcde2d3b2c9d0669e2120d3512847712e9d2fea`, 186 linhas.
- Adicionados três casos para `IniciaRoundContract.ShouldEnterExistingRoundPath`: IDs iguais em `int.MinValue`, IDs iguais em `int.MaxValue`, e IDs cruzados mínimo/máximo.
- A alteração só amplia o self-test; não altera a lógica do contrato nem o adapter SQL.
- `reconstruction/sorteio_csharp/README.md`: blob `90cb8460241264f7d8f81e23d7d3505d67de0036`, 85 linhas; documenta os novos casos e ressalva que a validação .NET 8 de AUD-616 antecede a extensão.
- O self-test C# não foi reexecutado após a alteração.

## Python headless — guardas da CLI
- `reconstruction/sorteio_python/tests/test_cli.py`: blob `b2a4271a19a7c0593ed42fa9eb0975ab47ce5ab6`, 65 linhas. Contém dois testes adicionados em AUD-624:
  - sem `--confirm-write`, `SorteioRepository` não é instanciado;
  - sem connection string, mesmo com confirmação, `SorteioRepository` não é instanciado.
- `reconstruction/sorteio_python/README.md`: blob `e11db82958ea30655404a221b264ae7c5f811968`, 91 linhas; esclarece que os 61 testes de AUD-619 são históricos em relação aos dois novos testes.
- Não houve mudança de runtime Python headless nesta etapa.
- A suíte Python não foi executada após AUD-624; não declarar os dois testes aprovados.

## Python Qt — integração documentada
- `python_qt/README.md`: blob `77d4db6f96fbc762c3bdb010c6903f9830b7f94f`, 42 linhas.
- Reafirma a separação GUI/domínio/repositories e que futuras integrações devem usar serviços sem efeitos colaterais na inicialização.
- Janela `window.py`: blob `4d0103aa6c709e539a8c47afdcb99244b57ebfb7`; testes `test_window.py`: blob `5ce4d79a7d982561f76088f80951a597f9c00b04`.
- Os testes Qt e instalação/inicialização PySide6 continuam sem execução confirmada.

## Verificação final
Todos os arquivos listados foram relidos pelo GitHub após as gravações. HEAD da branch antes do relatório: `1b88312e0b762956af27f3b87d5f1e10193cee55`. `main` permanece `3486c9400db51205f512681472efee71cd3ae342`.

## Resultado
Atualização aplicada aos três projetos:
- VB6: documentação alinhada, shell fonte preservado sem inventar UI ou COM.
- C#: cobertura de self-test ampliada para fronteiras Int32.
- Python: guardas CLI testadas por código-fonte e GUI Qt mantida isolada; execução dos novos testes pendente.

Não há alegação de aprovação de testes/build após as mudanças recentes. A próxima etapa deve executar a suíte Python headless, a suíte Qt offscreen e o self-test C# em ambientes compatíveis; VB6 só após obter ambiente IDE/compilador e dependências originais verificáveis.
