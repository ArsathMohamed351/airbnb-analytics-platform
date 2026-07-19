{{config(severity='warn') }}

SELECT 
    *
FROM {{ ref('obt') }}
WHERE 
TOTAL_AMOUNT > 20000