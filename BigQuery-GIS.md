# BigQuery GIS Memo

## 複数POLYGON(GEOGRAPHY)の結合(集約)

```sql
SELECT 
  -- 4次メッシュに変換
  SUBSTR(cast(mesh5 as string), 1, 9) as mesh4,
  -- ST_UNION_AGGで、GRUOP BYにより複数POLYGONの座標を集約できる
  -- 入力となった全てのGEOGRAPHYを1つの点集合としてまとめる
  -- ST_UNIONと違い、geography collectionを入力とする
  ST_UNION_AGG(geog) -- geog(GEOGRAPHY)
FROM 
  `gis_assets.sample_mesh5_row100k` 
GROUP BY
  mesh4
;
```