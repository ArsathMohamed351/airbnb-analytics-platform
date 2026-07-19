{%{% macro tag_listings(COLS) %}
    CASE
        WHEN {{COLS}} = 'Entire home' THEN 0
        ELSE 1
    END
  
{% endmacro %}%}