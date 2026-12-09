from hw_tests import get_user_board, board_exists, concur, get_power, insert_power
from config import *

board = get_user_board(DB)
assert board_exists(DB,board),"Board Doesnt exist!"
con,cur = concur(DB)
power_stat = cur.execute(f"SELECT power_draw FROM Power where board_ID = '{board}'").fetchone()
if power_stat is None:
    base_power_draw = float(input(f"Power draw before adding {board} (W): "))
    while True:
        power_draw = get_power(f"Power Draw with {board} (W): ")
        if power_draw < base_power_draw:
            print("Cannot be less than before board was installed.")
            continue
        else:
            break
    insert_power(DB,board,power_draw - base_power_draw)
else:
    print(f"Power already recorded: {board} {power_stat[0]}W")

