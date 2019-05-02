WITH
log AS (
  SELECT
    protopayload_auditlog.authenticationInfo.principalEmail AS user,
    SUM(protopayload_auditlog.servicedata_v1_bigquery.jobCompletedEvent.job.jobStatistics.totalBilledBytes) AS total_bytes,
    COUNT(protopayload_auditlog.authenticationInfo.principalEmail) AS query_count,
    PARSE_DATE(‘%Y%m%d’, _table_suffix) AS day
 FROM
    `source__cloudaudit__bigquery.cloudaudit_googleapis_com_data_access_*`
 WHERE TRUE
    AND protopayload_auditlog.servicedata_v1_bigquery.jobCompletedEvent.eventName = ‘query_job_completed’
GROUP BY
    protopayload_auditlog.authenticationInfo.principalEmail,
    day
)
SELECT
    L.user AS User,
    ROUND((L.total_bytes*5)/1000000000000, 2) AS Cost,
    L.query_count AS Query_Count,
    L.day AS Day
FROM
    log L
ORDER BY
    2 DESC