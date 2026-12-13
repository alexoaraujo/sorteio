# Revisão — runtime VB6, Recordset e parâmetros DSX

Data: 2026-12-13. Escopo: análise estática, testes offline preparados e validação estrutural.

## Ambiente e compilação

Ambiente disponível Linux x86-64, sem vb6, Wine, Wine64, twinBASIC ou dotnet encontrados no PATH. Clonagem Git direta falhou por DNS; conector GitHub funcionou. Não se instalou runtime/OCX, não se executou Sorteio.exe, SQL nem o projeto VB6.

## Runtime e binders

[RUNTIME_VARIANT_RESUME.md](../02_CODIGO/ADO/RUNTIME_VARIANT_RESUME.md) documenta a desmontagem independente via GNU objdump de janelas extraídas do DLL original MSVBVM60.DLL. __vbaChkstk (ordinal 182, RVA F576A) zera a área alocada via REP STOSD. Para o prólogo de 004A5D70, alocação 0x170 e dois pushes SEH, são 92 DWORDs de EBP-190h até EBP-21h; inclui os 16 bytes de var_30/2C/28/24. Inicialização VT_EMPTY comprovada estaticamente para esse runtime; retorno normal Empty fortemente sustentado, não certificação de ausência de aliases ou todos os caminhos de erro. __vbaResume (-2) seleciona entrada atual em 660E4082; (-1) seleciona próxima em 660E4057. Sem execução ou garantia de segurança de repetição de operações. Testes de linguagem preparados em basEquivRuntimeProbes.bas.

## DSX

79 registros candidatos com prefixo de 48 bytes imediatamente antes do nome UTF-16LE. Campos DWORD relativos ao início: +0 direção candidata, +4 bruto, +8 tamanho bruto, +12 tipo candidato, +16 bruto, +20 marcador 015C7154, +24..39 zeros, +40 comprimento do nome em bytes, +44 palavra bruta não interpretada. Associação por posição entre nomes dos comandos já localizados no DSX; não é parser genérico do formato nem validação de provider.
[DSX_PARAMETROS_REGISTROS.csv](../03_CONTRATOS/DSX_PARAMETROS_REGISTROS.csv) e [VALIDACAO_DSX_PARAMETROS.json](../05_TESTES/VALIDACAO_DSX_PARAMETROS.json): 79 offsets únicos, zero divergências ao reler os campos catalogados. O texto exato de sp_AtuConfigRodadaEmVenda em offset 15202 é "{? = CALL dbo.sp_AtuConfigRodadaEmVenda }", corrigido no CSV de comandos; RETURN_VALUE em 15332, tipo candidato 3, direção 4. Agora 79 placeholders catalogados e contagens concordam em 34/34 comandos. A matriz XREF anterior permanece histórica (78 placeholders). O DSX de sp_NovaRodada tem RETURN_VALUE, Dt_IniRodada e Dt_IniSorteio; o de sp_AtuInfoRodada_Config tem RETURN_VALUE e Dt (tipo 135/direção 3), distintos dos wrappers nativos. Não copiar metadados entre designer e binder. O script extrair_parametros_dsx.py reproduz o algoritmo de extração, ainda não executado como arquivo Python nesta revisão; a extração e a releitura de bytes foram efetivamente executadas por JS.

## Bancada e Recordsets

clsAdoFieldMock, clsAdoFieldsMock, clsAdoRecordsetMock e a fábrica atualizada fornecem fixtures sem provider: Open, BOF/EOF, Fields, MoveNext, Requery, Clone com cursores independentes e linhas compartilhadas, falhas de leitura/Open/Requery/Clone. Não emulam locking, atualização, filtros, transações ou reexecução SQL. Requery volta à primeira linha da fixture; Clone compartilha os objetos Fields, por decisão explícita de teste, não certificação de semântica ADO. Item numérico dos mocks Fields e Parameters usa base zero, corrigido da versão anterior de Parameters; as asserções dependentes e seus hashes foram atualizados.

basEquivRecordset.bas prepara testes para 004A1DE0, 004A25E0, 004A7190, 004A7BA0, 004A8C20 e 004AC310. 25 sites, 29 avaliações previstas devido ao laço de três VAs. Inclui Null, identidade, clone, cursor, reuso, leitura com copyback parcial de Dt e erro Requery. basEquivRuntimeProbes.bas acrescenta três controles de linguagem. A bancada passa a 29 BAS (23 fontes recuperadas, seis da bancada), oito classes, 14 suítes, 260 sites e 314 avaliações previstas. VALIDACAO_HARNESS_RECORDSET.json confere caminhos, blobs, wrappers, contagens e pins. Compilação e runtime pendentes; não confundir com as 320 comparações executadas no modelo Currency anterior.

## Interfaces e manifesto

O export frmSorteioRandomico.frm declara SSOleDBCombo cboProgramacao e SSCheck chkEnviarEmail. Os próprios eventos cboProgramacao em 004AFC20 e 004B00D0 chamam +3A0 em 004AFD91/004B017E. Essa associação ficou fortemente corroborada; +3AC aparece em 004D29AB, mas a identificação definitiva por accessor/instância ainda não foi feita. Não promover contratos COM. VALIDACAO_EVIDENCIAS_142.json confere a presença de cada VA nos 16 relatórios apontados pelo manifesto: 142/142, zero ausentes. Classificações mantidas: 65 parciais, 20 adaptadores, cinco sem corpo de negócio, seis contratos, 46 rastreados. Não houve novas traduções integrais de formulários, SQL servidor, nem certificação diferencial. Priorizar agora compilação externa em VM licenciada, comparação dos probes com runtime original isolado, ligação de receptores COM, correlação dos registros DSX com chamadas reais, revisão dos 46 rastreados e dos três fluxos principais. Binários e Project.vbp original preservados.
