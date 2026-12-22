import mysql.connector
import queries as q
from db import connect

def show(cur, sql, args=()):
    cur.execute(sql, args)
    rows = cur.fetchall()
    print(" | ".join(cur.column_names))
    for r in rows: print(" | ".join(map(str, r)))
    if not rows: print("(no rows)")

def main():
    con = connect()
    cur = con.cursor()
    while True:
        c = input("\n1 Schedule  2 Book  3 Cancel  4 My bookings  5 Popularity  6 Trainers  7 Inactive  0 Quit\n> ")
        try:
            if c == "0": break
            elif c == "1": show(cur, q.SCHEDULE, (14,))
            elif c in ("2", "3", "4"):
                m = int(input("Member id: "))
                if c == "4": show(cur, q.MY_BOOKINGS, (m,)); continue
                s = int(input("Session id: "))
                if c == "2":
                    cur.callproc("book_class", (m, s)); print("Booked")
                else:
                    cur.execute("""UPDATE booking b JOIN session s ON s.session_id=b.session_id
                        SET b.status='cancelled' WHERE b.member_id=%s AND b.session_id=%s
                        AND b.status='booked' AND s.start_time>NOW()""", (m, s))
                    print("Cancelled" if cur.rowcount else "No upcoming booking found")
            elif c in ("5", "6", "7"):
                show(cur, {"5": q.POPULARITY, "6": q.WORKLOAD, "7": q.INACTIVE}[c])
        except ValueError:
            print("Please enter a number")
        except mysql.connector.Error as e:
            print("Error:", e.msg)

if __name__ == "__main__":
    main()
