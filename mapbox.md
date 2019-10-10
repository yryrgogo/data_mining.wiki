# Mapbox

## Getting Start


## map

mapbox-glを使って、mapを表示する

```javascript
mapboxgl.accessToken = '';
var map = new mapboxgl.Map({
    container: 'map',
    style: 'mapbox://styles/yryrgogo/cjxjnzdkb5ibx1cp8oa0uzo1b',
    center: [-87.661557, 41.893748],
    zoom: 10.7
});

```

### map.on

* 第一引数に`'load'`など複数ある
* map上にLayerを追加する場合は、この中で`map.addLayer()`を呼ぶ必要があるみたい
* なぜか第二引数で`function(){}`とすると、`map`は`on`という`property`をもたないという謎エラーが出る。これは第二引数を`() => {}`と、アロー関数にすれば解決する。同じじゃないの？

#### addLayer

* `addLayer`では第一引数にjsonをとる。必要な`property`は`id`, `type`, `source`と思われる。第二引数は`waterway-label`とあり、よくわからない。
* `addLayer`の`source`は、`{"type": "geojson", "data": {}}`の様な形式。左記の`data`は`geojson`になるが、他の`type`は不明。べた書きでも問題ないが、`addSource`を使い、外部データを読み込んで渡すこともできる。

```javascript

// "maxzoom": 一定値以上のzoomを行った場合、表示を消す
this.map.addLayer({
    "id": "earthquakes-heat",
    "type": "heatmap",
    "source": "earthquakes",
    "maxzoom": 9,
    "paint": {},
```

#### addSource

`addLayer`に渡す元データ。Sourceは1つのgeojsonにまとめ、`addLayer`側のfilterによる条件指定で、そのLayerにおいて使用するデータを選択することができる。よって、同じ種類のデータであれば、1つのaddSourceにまとめたほうが良い気がする。

```javascript
this.map.addSource('earthquakes', {
    "type": "geojson",
    "data": "https://docs.mapbox.com/mapbox-gl-js/assets/earthquakes.geojson"
});
```


## marker

mapbox-glを使って、mapにmarkerを表示する

```javascript
const popup = new mapboxgl.Popup()
    .setHTML('<h3>Reykjavik Roasters</h3><p>A good coffee shop</p>');

// Markerオブジェクトを作成し、座標やpopupをセットし、元のmapオブジェクトへadd.
const marker = new mapboxgl.Marker()
    .setLngLat([-21.92661562, 64.14356426])
    .setPopup(popup)
    .addTo(this.map);
```

## option

### mousemove

```html
<pre id='features'></pre>
```

```css
#features {
    position: absolute;
    top: 0;
    right: 0;
    bottom: 0;
    width: 300px;
    overflow: auto;
    background: rgba(255, 255, 255, 0.8);
}
#map canvas {
    cursor: crosshair;
}
```

```javascript
map.on('mousemove', function (e) {
var features = map.queryRenderedFeatures(e.point);
document.getElementById('features').innerHTML = JSON.stringify(features, null, 2);
});
```

## mapbox css

```css
#map {
    position: absolute;
    top: 0;
    bottom: 0;
    width: 100%;
}
#features {
    position: absolute;
    top: 0;
    right: 0;
    bottom: 0;
    width: 300px;
    overflow: auto;
    background: rgba(255, 255, 255, 0.8);
}
#map canvas {
    cursor: crosshair;
}
```

## Visualize

### Heatmap

trendのスコアによってmesh, areaのHeatmapを変化させる

1. heatmapにしたい領域を可視化する元データを作成する

```javascript

// heatmapの不透明度を調整する
"heatmap-opacity": [
    "interpolate",
    ["linear"],
    ["zoom"],
    7, 1,
    9, 0
]
```

