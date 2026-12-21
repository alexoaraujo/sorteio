# Esqueleto Python/Qt — migração do Sorteio

Este diretório inicia a separação do domínio das telas VB6.

## Conteúdo

- `sorteio_domain.py`: estados, eventos, transições e tipos imutáveis.
- `ports.py`: contratos abstratos para autorização, relógio e persistência.

## Limites deliberados

- Não contém senha mensal, algoritmo de autorização, credenciais, nem mecanismo para ignorar validação.
- Não conecta ao SQL Server e não executa procedures.
- Não implementa a lógica aleatória de sorteio.
- Não é substituto pronto para produção; serve como base testável para a próxima etapa.

## Próximas entregas

1. Adaptador SQL parametrizado, implementado somente após receber scripts/contratos oficiais das procedures.
2. Controlador Qt com QTimer cancelável e sem lógica de negócio nos slots.
3. Testes unitários e testes de contrato com banco de homologação descartável.
4. Substituição dos controles ActiveX por widgets Qt.
5. Homologação funcional com autorização válida e dados sintéticos.

## Execução local

Requer Python 3.10 ou superior. O domínio pode ser importado sem PySide6 ou Visual Basic 6. Ajustar o import de `ports.py` para o pacote escolhido quando o projeto for empacotado.
