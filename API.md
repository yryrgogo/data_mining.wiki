# API
個人でのAPI開発におけるメモ

## Flask

```python
# Hello World
from flask import Flask
app = Flask(__name__)

@app.route('/')
def hello_world():
    return '<html><body><h1>sample<h1><body><html>'
    
if __name__=='__main__':
    app.run()
```

2018/3  
最近は環境変数で実行ファイルを指定してflaskコマンドから起動する方法が一般的？

```bash
$ export FLASK_APP=app.py
$ flask run
```




```python
# 新しいheader属性の追加
from flask import make_response, jsonify
body = {'key': 'value'}
response = make_response(jsonify(body))
response.headers['Hoge'] = 'fuga'
```