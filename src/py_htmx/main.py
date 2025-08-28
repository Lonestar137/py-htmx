import json
from flask import Flask, render_template

app = Flask(__name__)


@app.route("/")
def index():
    with open("./data.json") as f:
        data = json.loads(f.read())

    return render_template("index.html", **data)


def main():
    app.run(debug=True)


if __name__ == "__main__":
    main()
