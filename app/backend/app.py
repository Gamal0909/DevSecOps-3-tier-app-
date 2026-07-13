from flask import Flask, request, jsonify
import psycopg2
import os
import json
import time

app = Flask(__name__)

# Retry DB connection on startup (Postgres may not be ready immediately)
def connect_db():
    for attempt in range(10):
        try:
            conn = psycopg2.connect(
                host=os.getenv("POSTGRES_HOST"),
                port=os.getenv("POSTGRES_PORT"),
                dbname=os.getenv("POSTGRES_DB"),
                user=os.getenv("POSTGRES_USER"),
                password=os.getenv("POSTGRES_PASSWORD")
            )
            print("Connected to PostgreSQL")
            return conn
        except psycopg2.OperationalError as e:
            print(f"DB not ready (attempt {attempt + 1}/10): {e}")
            time.sleep(3)
    raise Exception("Could not connect to PostgreSQL after 10 attempts")

pg_conn = connect_db()
cur = pg_conn.cursor()
cur.execute("""
CREATE TABLE IF NOT EXISTS users (
  id SERIAL PRIMARY KEY,
  name TEXT,
  job TEXT,
  email TEXT
)
""")
pg_conn.commit()

@app.route("/api/users", methods=["POST"])
def add_user():
    data = request.json
    cur.execute(
        "INSERT INTO users (name, job, email) VALUES (%s,%s,%s)",
        (data["name"], data["job"], data["email"])
    )
    pg_conn.commit()
    return jsonify({"status": "ok"})

@app.route("/api/users", methods=["GET"])
def get_users():
    cur.execute("SELECT name, job, email FROM users")
    rows = cur.fetchall()
    users = [{"name": r[0], "job": r[1], "email": r[2]} for r in rows]
    return jsonify(users)

@app.route("/health", methods=["GET"])
def health():
    return jsonify({"status": "healthy"})

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
