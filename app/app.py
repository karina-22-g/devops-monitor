from flask import Flask, jsonify
from datetime import datetime
import os

app = Flask(__name__)

APP_NAME = os.getenv("APP_NAME", "DevOps Monitor")


@app.route("/")
def home():
    return f"""
    <h1>{APP_NAME}</h1>
    <p>Our application is successfully deployed!</p>
    <p>Status: Running</p>
    """


@app.route("/health")
def health():
    return jsonify({
        "status": "healthy",
        "version": "1.0.0",
        "application": APP_NAME,
        "timestamp": datetime.now().isoformat()
    })


if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000)
