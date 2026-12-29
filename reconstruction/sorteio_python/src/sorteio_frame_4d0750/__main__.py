"""CLI com proteção explícita para operações que gravam no dbBingo."""
import argparse
import os
import sys
from .repository import SorteioRepository

def main() -> int:
    parser = argparse.ArgumentParser(prog="sorteio")
    sub = parser.add_subparsers(dest="command", required=True)
    register = sub.add_parser("register-ball", help="executa dbo.sp_SORTEIO (grava no banco)")
    register.add_argument("--round", type=int, required=True)
    register.add_argument("--ball", type=int, required=True)
    register.add_argument("--cancel", type=int, default=0)
    register.add_argument("--confirm-write", action="store_true")
    args = parser.parse_args()
    if not args.confirm_write:
        parser.error("operação de escrita bloqueada: informe --confirm-write")
    connection_string = os.environ.get("SORTEIO_SQLSERVER_CONNECTION_STRING", "")
    if not connection_string.strip():
        parser.error("defina SORTEIO_SQLSERVER_CONNECTION_STRING")
    result = SorteioRepository(connection_string).register_ball(args.round, args.ball, args.cancel)
    print(f"Cd_Jogada={result.cd_jogada}; Qt_JogadoresParaBater={result.qt_jogadores_para_bater}; FimRodada={result.fim_rodada}; Cartela={result.cartela}")
    return 0

if __name__ == "__main__":
    sys.exit(main())
