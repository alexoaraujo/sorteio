# AUD-492 — VALIDACAO DOS CAMPOS DE COMPRIMENTO NOME E CLASSE

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 32bf62e050a3215fe0f0e9dd07c9f2dd2d0070e4

## 1. Objetivo

Aprofundar a delimitacao do registro de controle iniciada em AUD-491, verificando se os bytes posteriores ao nome codificam um marcador e o comprimento da string da classe.

## 2. Metodo

Foram usados os bytes estaticos lidos diretamente do PE nos offsets de controles de `frmConfigGeralRodada`. Para cada exemplo:
- identificar a string do nome no offset +6;
- localizar o byte nulo que termina o nome;
- verificar os bytes seguintes;
- comparar o comprimento little-endian com o comprimento ASCII da string de classe.

## 3. Exemplos validados

| Controle | Bytes depois do nome | Comprimento declarado | Classe ASCII | Comprimento ASCII |
|---|---|---:|---|---:|
| `cboTipoSerie` | `FF 22 00` | 34 | `SSDataWidgets_B_OLEDB.SSOleDBCombo` | 34 |
| `cboTipoRodada` | `FF 22 00` | 34 | `SSDataWidgets_B_OLEDB.SSOleDBCombo` | 34 |
| `cmdAtualizar` | `FF 10 00` | 16 | `Threed.SSCommand` | 16 |
| `chkHabilitarPreVenda` | `FF 0E 00` | 14 | `Threed.SSCheck` | 14 |
| `txtVl_Cartela` | `FF 17 00` | 23 | `TDBNumber6Ctl.TDBNumber` | 23 |
| `txtDt_ProxTurno` | `FF 13 00` | 19 | `TDBDate6Ctl.TDBDate` | 19 |
| `SSPanel1` | `FF 0E 00` | 14 | `Threed.SSPanel` | 14 |

Em todos os exemplos, o marcador `FF` e seguido por um inteiro little-endian de 16 bits que coincide com o comprimento em bytes da string ASCII da classe. O nome do controle e terminado por byte nulo antes desse marcador.

## 4. Modelo estrutural parcial

Com base nas correspondencias, a regiao inicial do registro pode ser descrita sem atribuir semantica aos campos ainda desconhecidos:

| Deslocamento relativo | Tamanho | Descricao segura |
|---:|---:|---|
| +0 | 3 bytes | prefixo binario ainda nao decodificado |
| +3 | 1 byte | campo binario ainda nao decodificado |
| +4 | 2 bytes | comprimento little-endian do nome |
| +6 | variavel | nome ASCII do controle |
| apos o nome | 1 byte | terminador nulo |
| seguinte | 1 byte | marcador observado `FF` |
| seguinte | 2 bytes | comprimento little-endian da classe |
| seguinte | variavel | identificador ASCII da classe |

Esse modelo cobre somente o inicio dos registros examinados. Nao descreve os campos binarios posteriores a string da classe nem o tamanho total do registro.

## 5. Limites

1. A correspondencia do comprimento foi validada nos sete exemplos listados; nao foi declarada como validacao exaustiva de todos os registros do formulario.
2. O marcador `FF` e o comprimento nao identificam por si so uma estrutura VB6 padrao, uma interface COM ou um CLSID.
3. Os quatro primeiros bytes do registro continuam sem semantica estabelecida.
4. Os campos apos a string da classe podem variar por classe e nao foram interpretados.
5. Nenhum elo foi estabelecido entre esse registro e o despacho de eventos para os procedimentos `0047B960`, `0047BCB0` ou `0047D770`.

## 6. Proxima etapa

Validar o mesmo padrao em controles de outras classes e formularios, e medir os limites reais dos registros para descobrir se os campos posteriores sao opcionais ou especificos da classe. Somente depois disso procurar referencias cruzadas entre os registros e as tabelas de eventos.

## 7. Integridade e seguranca

- Leitura estatica de bytes do PE e inventarios CSV.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso ao banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- Nenhuma alteracao funcional em VB6, C# ou Python.
- Branch exclusiva mantida; `main` intocada.
