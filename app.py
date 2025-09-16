from flask import Flask

app = Flask(__name__)

@app.route('/')
def home():
    return "Welcome to Wisecow App!"

if __name__ == "__main__":
    app.run(host='0.0.0.0', port=5000, ssl_context=('/etc/ssl/certs/tls.crt', '/etc/ssl/certs/tls.key'))
