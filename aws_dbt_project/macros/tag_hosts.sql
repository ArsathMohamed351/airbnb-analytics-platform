{% macro tag_hosts(COL) %}
    CASE
        WHEN {{COL}} > 95 THEN 'VERY GOOD'
        WHEN {{COL}} > 80 AND {{COL}} <= 95 THEN 'GOOD'
        WHEN {{COL}} > 60 AND {{COL}} <= 80 THEN 'FAIR'
        ELSE 'POOR'
    END
{% endmacro %}