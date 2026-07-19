{{ config(materialized='incremental', unique_key='LISTING_ID') }}

SELECT 
    LISTING_ID,
    HOST_ID,
    UPPER(PROPERTY_TYPE) AS PROPERTY_TYPE,
    UPPER(ROOM_TYPE) AS ROOM_TYPE,
    UPPER(CITY) AS CITY,
    UPPER(COUNTRY) AS COUNTRY,
    ACCOMMODATES,
    BEDROOMS,
    BATHROOMS,
    PRICE_PER_NIGHT,
    {{ tag('CAST(PRICE_PER_NIGHT AS INT)') }} AS PRICE_PER_NIGHT_TAG,
    {{tag_listings('ROOM_TYPE') }} AS ROOM_TYPE_TAG,
    CREATED_AT
FROM 
    {{ ref('bronze_listings') }}

    