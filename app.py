from flask import Flask, jsonify

app = Flask(__name__)


# Jab koi /user kholega, ye function chalega
@app.route("/user")
def get_user():
    customer = {
        "id": 1,
        "name": "Rahul Chauhan",
        "email": "rahul@example.com",
        "type": "customer",
    }
    return jsonify(customer)  # dictionary ko JSON bana kar bhejo


if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
