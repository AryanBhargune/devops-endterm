from flask import Flask, jsonify
from datetime import datetime, timezone
import os
import socket

app = Flask(__name__)

APP_NAME = os.getenv("APP_NAME", "DevOps Server Monitor")
APP_VERSION = os.getenv("APP_VERSION", "1.0")
APP_ENV = os.getenv("APP_ENV", "production")


@app.route("/")
def home():
    return f"""
    <!DOCTYPE html>
    <html>
    <head>
        <title>{APP_NAME}</title>
        <style>
            body {{
                font-family: Arial, sans-serif;
                background: #101827;
                color: white;
                text-align: center;
                padding: 80px 20px;
            }}
            .card {{
                background: #1e293b;
                padding: 35px;
                border-radius: 15px;
                max-width: 650px;
                margin: auto;
            }}
            h1 {{ color: #38bdf8; }}
            .status {{ color: #4ade80; }}
        </style>
    </head>
    <body>
        <div class="card">
            <h1>{APP_NAME}</h1>
            <h2 class="status">Application Running Successfully</h2>
            <p>Deployment: Ubuntu Linux</p>
            <p>Framework: Python Flask</p>
            <p>Version: {APP_VERSION}</p>
            <p>Environment: {APP_ENV}</p>
            <p>Managed using DevOps practices.</p>
        </div>
    </body>
    </html>
    """


@app.route("/health")
def health():
    return jsonify({
        "status": "healthy",
        "application": APP_NAME,
        "timestamp": datetime.now(timezone.utc).isoformat()
    }), 200


@app.route("/info")
def info():
    return jsonify({
        "application": APP_NAME,
        "version": APP_VERSION,
        "environment": APP_ENV,
        "hostname": socket.gethostname(),
        "framework": "Flask"
    })


if __name__ == "__main__":
    app.run(host="127.0.0.1", port=5000)
