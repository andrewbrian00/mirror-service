from flask import Flask, request, jsonify
from flask import g
from sqlalchemy import create_engine, Column, Integer, String, Table, MetaData
from sqlalchemy.orm import sessionmaker
import os

DATABASE_URL = os.environ.get("DATABASE_URL", "sqlite:///mirror.db")

engine = create_engine(DATABASE_URL, connect_args={"check_same_thread": False} if "sqlite" in DATABASE_URL else {})
SessionLocal = sessionmaker(bind=engine)
metadata = MetaData()

mirror_table = Table(
    "mirrors",
    metadata,
    Column("id", Integer, primary_key=True, autoincrement=True),
    Column("original", String, nullable=False),
    Column("mirrored", String, nullable=False),
)
metadata.create_all(engine)

app = Flask(__name__)


def transform_word(word: str) -> str:
    # Transform cases: lowercase -> uppercase, uppercase -> lowercase, others unchanged
    swapped = ''.join([ch.lower() if ch.isupper() else ch.upper() if ch.islower() else ch for ch in word])
    reversed_str = swapped[::-1]
    return reversed_str


@app.before_request
def db_session():
    g.db = SessionLocal()


@app.teardown_request
def shutdown_session(exception=None):
    db = getattr(g, 'db', None)
    if db is not None:
        db.close()


@app.route('/api/health')
def health():
    return jsonify({"status": "ok"})


@app.route('/api/mirror')
def mirror():
    word = request.args.get('word', '')
    transformed = transform_word(word)
    # Save to DB
    ins = mirror_table.insert().values(original=word, mirrored=transformed)
    g.db.execute(ins)
    g.db.commit()
    return jsonify({"transformed": transformed})


if __name__ == '__main__':
    port = int(os.environ.get('PORT', 4004))
    # For production, use gunicorn
    app.run(host='0.0.0.0', port=port)