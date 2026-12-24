# AUD-59 — Análise estática do dump do Setup VB6
Data: 2026-12-24

## Artefato
- Arquivo: C:\\Users\\Alex\\AppData\\Local\\Temp\\acmsetup.DMP
- Tamanho: 127.555.517 bytes.
- Cabeçalho: MDMP; 15 streams.
- Dump contém informações de sistema Windows 10 build 19045, arquitetura AMD64 e 4 CPUs.
- Stream de exceção (tipo 6) não está presente. Portanto, o artefato não permite afirmar por si só que houve crash nem identificar código de exceção.

## Processo capturado
- PID registrado no MiscInfo: 9136.
- Criação UTC: 2026-12-24T14:20:35Z.
- O dump foi gravado poucos minutos depois.
- Strings da linha de comando indicam:
  `D:\\~MSSETUP.T\\tmp.t\\acmsetup /T VB98PRO.STF /S E:\\ /n "" /o "" /k "1111111111"`
- O diretório temporário `D:\\~MSSETUP.T\\tmp.t` não existe mais no momento da inspeção.
- A unidade E: não está montada atualmente; a mídia original identificada está em H:.

## Módulos carregados no momento do dump
A lista contém o Setup `acmsetup.exe`, `COMMON98.DLL`, `VB98PRO.DLL` e bibliotecas de sistema, mas não contém `MSDE.DLL` nem `MSDERUN.DLL`. Isso indica que, no instante capturado, os módulos do Data Environment não haviam sido carregados pelo processo de Setup. Não prova a causa nem se a execução concluiu etapas anteriores.

## Implicação para o diagnóstico
Há evidência de uma execução anterior do Setup apontando para a origem E:, diferente da mídia atualmente montada em H:. Como o dump não contém stream de exceção e o diretório temporário foi removido, não é possível reconstruir a falha completa nem assumir que essa execução instalou/reparou o Data Environment.

## Próxima ação segura
- Não reutilizar a linha de comando antiga com origem E:.
- Não iniciar Setup novamente no host sem sessão elevada e backup verificável.
- Preparar execução oficial a partir de H: em VM/snapshot ou sessão administrativa autorizada, selecionando explicitamente o componente Data Environment.
- Preservar MSDERUN.DLL 6.00.8804 e verificar SelfReg/AddRegData após a instalação.
- Repetir a compilação apenas depois de confirmar o CLSID designer em Registry32 e a entrada HKCU Designers.

## Estado
Análise do dump: concluída.
Causa exata do dump/instalador: indeterminada.
Designer COM: continua ausente.
Build VB6: bloqueado.
