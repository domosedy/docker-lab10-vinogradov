from flask import Flask, render_template

app = Flask(__name__, template_folder='/storage')


@app.route('/hello')
def hello_world():
    return render_template('index.html', source_app='app2')


if __name__ == '__main__':
    app.run(debug=False, host='0.0.0.0', port=8080)
