from hw_tests import get_user_board, board_exists, parse_board_ID, read_eeproms
from config import *
import subprocess

num = input("Board Series? (xx): ")
for board in [f"MMC00000{num}",f"SMA02000{num}",f"DDMTD02000{num}"]:
    # board = get_user_board(DB)
    TYPE,_,_ = parse_board_ID(board)
    assert (TYPE in ["MMC","DDMTD","SFP","SMA","CDR"]), f"{TYPE} not allowed"
    assert board_exists(DB,board),f"{board} not in database"
    subprocess.run(["./get_eeproms.sh",TYPE,"0"])
    read_eeproms(DB,board,0)
    subprocess.run(["rm",f"live_tests/eeprom_{TYPE}{0}.csv"])