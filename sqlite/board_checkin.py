from hw_tests import insert_board, get_user_board, board_exists, insert_vis_insp, concur
from config import *

board = get_user_board(DB)
if board_exists(DB,board):
    print(f"Board {board} exists in database.")
    print("Stats Blah Blah Blah")
else:
    print(f"Adding {board} to database.")
    insert_board(DB,board)

_,cur = concur(DB)
inspected = cur.execute(f"SELECT board_ID FROM Visual_inspection WHERE board_ID = '{board}'").fetchone()

while True:
    if inspected == None:
        vis_insp = input("Visual inspection? (y/N)").strip().upper()
    else:
        vis_insp = input("Visual inspection? (already inspected) (y/N)").strip().upper()
    
    if (vis_insp == "N") or (vis_insp == ""):
        break
    elif vis_insp == "Y":
        failed = input("Failed? (Any visible damage, bending, broken, or missing pieces of the board) (y/n): ").strip().upper()
        if (failed == "Y" or failed == "N"):
            if failed == "Y":
                passed = False
            else:
                passed = True
            comment = input("Comments: ")
            insert_vis_insp(DB,board,passed,comment)
            break
        else:
            print("Invalid input")
    else:
        print("Invalid input")
    

