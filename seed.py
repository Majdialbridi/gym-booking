"""Recreates the tables, fills them with generated data, then adds function, procedures, triggers."""
import random
from datetime import datetime, timedelta
from db import connect

random.seed(1)
con = connect(); cur = con.cursor()
cur.execute("DROP DATABASE IF EXISTS gym"); cur.execute("CREATE DATABASE gym"); cur.execute("USE gym")
for stmt in open("schema.sql").read().split(";"):
    if stmt.strip(): cur.execute(stmt)

first = "Anna Erik Sara Omar Lina Johan Maja Ali Ella Noah".split()
last = "Berg Lind Ek Holm Aziz Nilsson".split()
now = datetime.now().replace(minute=0, second=0, microsecond=0)
for i in range(1, 61):
    cur.execute("INSERT INTO member(name,email,joined) VALUES(%s,%s,%s)",
        (f"{random.choice(first)} {random.choice(last)}", f"member{i}@example.com",
         now.date() - timedelta(days=random.randint(30, 700))))
cur.executemany("INSERT INTO trainer(name,speciality) VALUES(%s,%s)",
    [("Kim Strand","Yoga"),("Leo Dahl","Strength"),("Nora Vik","Cardio"),("Sam Ahl","Pilates")])
cur.executemany("INSERT INTO class_type(name,duration_min) VALUES(%s,%s)",
    [("Yoga",60),("Strength",45),("Spinning",45),("Pilates",50)])
for n, day in enumerate(range(-45, 15)):
    start = now.replace(hour=17) + timedelta(days=day)
    t = n % 4 + 1
    cur.execute("INSERT INTO session(type_id,trainer_id,start_time,capacity) VALUES(%s,%s,%s,%s)",
                (t, t, start, random.choice([8, 10, 12])))
    sid, cap = cur.lastrowid, 8
    for m in random.sample(range(1, 56), random.randint(2, cap)):
        cur.execute("INSERT INTO booking(member_id,session_id,booked_at) VALUES(%s,%s,%s)",
                    (m, sid, min(start - timedelta(days=2), now)))
for stmt in open("logic.sql").read().split("$$"):
    cur.execute(stmt)
print("Database ready")
