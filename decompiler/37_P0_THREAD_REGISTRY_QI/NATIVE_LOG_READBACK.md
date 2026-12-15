# Objetivo 6 — readback independente dos logs nativos

Base: 4989f7b24c38ccbf860514e1c7e6d857f2593ad3. Run 49465174424, job 152271727144, artefato 16845125368.

O JSON emitido no log do job foi extraído integralmente e preservado em native_identity_log_readback.json. O digest publicado e tamanho do ZIP coincidem com o checkpoint; os bytes do ZIP não foram rebaixados/recalculados nesta revisão. A custódia independente anterior permanece registrada separadamente.

A classe MSDERUN original apresenta IDispatch, IPersistStreamInit e IPersistStorage nas duas modalidades, seis verificações de IUnknown, vinte slots de storage e nove cross-QI. A classe isolada não é a instância efetiva do Sorteio.exe. O último trace da aplicação ainda não demonstrou a fábrica externa nem a publicação do IDispatch dessa instância.

Gate: observar a cadeia de criação/publicação e QI da instância no processo original em laboratório autorizado, sem alterar verificações de autorização, sem dados operacionais e com binários identificados por hash. O resultado deve preservar identidade do receptor, associação, IID e módulo proprietário. O teste offline abaixo não substitui essa observação.

O objetivo 6 permanece PARTIAL; 7–11 não avançados; 23 DSX pendentes. O workflow 39 valida somente o readback e a consistência dos checkpoints, não executa o Sorteio.
