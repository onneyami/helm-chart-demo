from flask import Flask
import os
import socket

app = Flask(__name__)

@app.route('/')
def hello():
    version = os.getenv('VERSION', '1.0.0')
    hostname = socket.gethostname()
    return f"Hello from {hostname}! Version: {version}\n"

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)