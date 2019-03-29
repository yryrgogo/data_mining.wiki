### Uber Blog
https://eng.uber.com/neural-networks-uncertainty-estimation/

> Therefore, we propose that a complete measurement of prediction uncertainty should be composed of model uncertainty, model > misspecification, and inherent noise level.  

予測の不確実性を定量化するには、
1. モデルの不確かさ
2. 予測誤差
3. 事象固有のノイズ
の3つを算出する必要がある。


>Our encoder-decoder framework is constructed with two-layer LSTM cells containing 128 and 32 hidden states, respectively, and the prediction network is composed of three fully connected layers with tanh activation, containing 128, 64, and 16 hidden units, respectively.