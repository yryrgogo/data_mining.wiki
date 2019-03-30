## Uber Blog
https://eng.uber.com/neural-networks-uncertainty-estimation/

### Measurment of prediction uncertainty

> Therefore, we propose that a complete measurement of prediction uncertainty should be composed of model uncertainty, model misspecification, and inherent noise level.  

予測の不確実性を定量化するには、
1. モデルの不確かさ
2. 予測誤差
3. 事象固有のノイズ
の3つを算出する必要がある。


>Our encoder-decoder framework is constructed with two-layer LSTM cells containing 128 and 32 hidden states, respectively, and the prediction network is composed of three fully connected layers with tanh activation, containing 128, 64, and 16 hidden units, respectively.

> Our samples are constructed using a sliding window where each sample contains the previous 28 days as input and aims to forecast the upcoming day. The raw data is log-transformed to alleviate exponential effects.

- 学習データは異常値の影響を小さくする為に対数をとってる。
- 直近28日を学習サンプルの1グループとしているが、全ての値は28日の初日の値を減算している。これはその時期のトレンド成分を学習させないため。予測後に逆変換をかける。

### Prediction Performance

> We compared the prediction accuracy among four different models:
> 
> 1. Last-Day Model: A naive model that uses the last day’s completed trips as the prediction for the next day.
> 2. Quantile Random Forest (QRF) Model: Based on the naive last-day prediction, a quantile random forest is further trained to estimate the holiday lifts (i.e., the ratio to adjust the forecast during holidays). The final prediction is calculated from the last-day forecast multiplied by the estimated ratio.
> 3. Long Short-Term Memory Model: A vanilla stacked LSTM with a similar size as Uber’s prediction model. Specifically, a two-layer sacked LSTM is constructed with 128 and 32 hidden states, respectively, followed by a fully connected layer for the final output. This neural network also takes the 28 days as input and predicts the next day.
> 4. Uber’s Model: Our model with an encoder-decoder framework and a prediction network, as displayed in Figure 1.

評価指標はSMAPE(https://en.wikipedia.org/wiki/Symmetric_mean_absolute_percentage_error)

モデルの不確実性としては、95%のサンプルが予測分布の区間内に収まった（？）  
また、大晦日が最も不確実性が高いという納得のいく結果にもなった。  

95%予測区間（信頼区間？）を出力することで、リアルタイム異常検知が可能になった。