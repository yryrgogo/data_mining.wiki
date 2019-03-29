### Uber Blog
https://eng.uber.com/neural-networks-uncertainty-estimation/

> Therefore, we propose that a complete measurement of prediction uncertainty should be composed of model uncertainty, model misspecification, and inherent noise level.  

予測の不確実性を定量化するには、
1. モデルの不確かさ
2. 予測誤差
3. 事象固有のノイズ
の3つを算出する必要がある。


>Our encoder-decoder framework is constructed with two-layer LSTM cells containing 128 and 32 hidden states, respectively, and the prediction network is composed of three fully connected layers with tanh activation, containing 128, 64, and 16 hidden units, respectively.

> Our samples are constructed using a sliding window where each sample contains the previous 28 days as input and aims to forecast the upcoming day. The raw data is log-transformed to alleviate exponential effects.

- 学習データは異常値の影響を小さくする為に対数をとってる。
- 直近28日を学習サンプルの1グループとしているが、全ての値は28日の初日の値を減算している。これはその時期のトレンド成分を学習させないため。
