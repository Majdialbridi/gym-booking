import os, mysql.connector

def connect(database="gym"):
    return mysql.connector.connect(host=os.getenv("DB_HOST", "localhost"),
        user=os.getenv("DB_USER", "gym"), password=os.getenv("DB_PASSWORD", "gym"),
        database=database, autocommit=True)
