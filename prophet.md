# Prophet

## parameter tuning

- `growth`
`linear`, `logistic`を選択。logisticの場合は `cap` カラムが必要になる
`cap` は増加トレンドなどがある際の限界値を決めるカラムである。共通に値でも良いし、時系列に合わせて変えても良い。人口予測などであれば、限界が存在する為、その限界をモデルに伝えるカラムとなる

- `changepoint_prior_scale`
default 0.05で値が大きくなるほど、自由度が大きくなるが、過学習しやすくなる

- `yearly_seasonality`
`auto`

- `daily_seasonality`
dailyのトレンド成分を考慮するか

- `holidays_prior_scale`
default `10`. 正則化の効果があり、値が小さいほど正則化が強くなり、イベントに引きずられにくくなる。

- `seasonality_prior_scale`
`holidays_prior_scale`と同様に、正則化効果がある。周期性へのフィッティング度合いを調整できる