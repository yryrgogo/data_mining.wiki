# Pytorch

Pytorchに関する個人メモ

## Function Memo

### torch.nn

* nn.Module Classによる予測結果の次元は(N, 1)となる。よって、.squeeze()などを行わないと、損失関数への入力でエラーになる  
`*** TODO *** `
* .detach()について調べる
* Networkを作成するとき, __init__()にて宣言したfunctionはその後のmodel.cuda()にてまとめてGPUの宣言ができるが, 

### torch.utils.data
* torch.utils.data.TensorDatasetはDataloaderに渡す前準備

```
# 下記の様に、同じ長さであれば複数のmatrixをまとめる事が出来る
torch.utils.data.TensorDataset(x_train, feat_train, y_train)
```

### torch.utils.data.DataLoader
* torch.utils.data.TensorDatasetオブジェクトを入力してbatch_size単位のmatrixをもったイテレータを作成する
* shuffle=Falseとすると、並びを維持してバッチを返してくれる
```
valid_loader = torch.utils.data.DataLoader(valid, batch_size=config.batch_size, shuffle=False)
```

### Dropout

* SpatialDropout

各要素を独立にDropするのではなく、ある次元をまとめDropする.  
引数としてnoise_shapeが必要.(どの次元においてSpatialDropoutを行うか)
```
# noise shape


```