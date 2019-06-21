# EC2 jupyter
https://qiita.com/hitsujiko/items/4babc0ab41b53267957e

# Jupyter labの為に必要
conda install nodejs && sudo apt install -y nodejs

# ip, port, token(pass)
jupyter notebook --generate-config

$ ipython
In [1]: from IPython.lib import passwd
In [2]: passwd()

```
c.IPKernelApp.pylab = 'inline'
c.NotebookApp.ip = '0.0.0.0' #(過去バージョンでは'*'指定だったけど今はだめみたい。)
c.NotebookApp.open_browser = Falsec.NotebookApp.port = 9999 #(任意)
c.NotebookApp.password = 'sha1:XXXXXXXXXXX' #(#先ほど保存したハッシュ値を記載)
```


bashで行う
~.shにしてもよし
# Condaで関連パッケージをインストールする
conda install -c conda-forge jupyter_contrib_nbextensions

# JavaScriptとCSSファイルをインストールする
jupyter contrib nbextension install --user

# `autopep8`を有効化するために，追加でプラグインをインストールする．
conda install -c conda-forge autopep8

jupyter labextension install jupyterlab_vim