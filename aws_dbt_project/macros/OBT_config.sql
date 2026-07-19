{% macro obt_table_config() %}

{% set config = [
    {
        "table_name": "aws_dw.silver.silver_bookings",
        "columns": "silver_bookings.*",
        "alias": "silver_bookings"
    },
    {
        "table_name": "aws_dw.silver.silver_listings",
        "columns": "silver_listings.HOST_ID, silver_listings.property_type, silver_listings.room_type, silver_listings.city, silver_listings.country, silver_listings.accommodates, silver_listings.bedrooms, silver_listings.bathrooms, silver_listings.price_per_night, silver_listings.price_per_night_tag,silver_listings.room_type_tag,silver_listings.created_at AS listing_created_at",
        "alias": "silver_listings",
        "condition": "silver_bookings.listing_id = silver_listings.listing_id"
    },
    {
        "table_name": "aws_dw.silver.silver_hosts",
        "columns": "silver_hosts.host_name, silver_hosts.host_since, silver_hosts.is_superhost, silver_hosts.IS_SUPERHOST_FLAG,silver_hosts.response_rate, silver_hosts.response_rate_quality, silver_hosts.created_at AS host_created_at",
        "alias": "silver_hosts",
        "condition": "silver_listings.HOST_ID = silver_hosts.HOST_ID"
    }

] %}

{{ return(config) }}

{% endmacro %}