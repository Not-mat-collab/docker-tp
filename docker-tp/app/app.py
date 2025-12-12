from flask import Flask

app = Flask(__name__)

@app.get("/")
def home():
    return "OK - Flask behind Traefik (HTTPS)", 200