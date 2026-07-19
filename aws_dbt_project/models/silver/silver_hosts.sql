{{ config(materialized='incremental', unique_key='HOST_ID' ) }}

SELECT 
    HOST_ID,
    UPPER(host_name) AS HOST_NAME,
    host_since AS HOST_SINCE,
    is_superhost AS IS_SUPERHOST,
    CASE
        WHEN is_superhost = 'true' THEN 1
        ELSE 0
    END AS IS_SUPERHOST_FLAG,
    response_rate AS RESPONSE_RATE,
    {{ tag_hosts('RESPONSE_RATE') }} AS RESPONSE_RATE_QUALITY,
    created_at AS CREATED_AT
FROM 
    {{ ref('bronze_hosts') }}