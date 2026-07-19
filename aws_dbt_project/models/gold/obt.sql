{% set var_name = obt_table_config() %}

SELECT 
{%for config in var_name %}
    {{config['columns']}} 
    {%if not loop.last%},{%endif%}
{%endfor%}
FROM 
{% for config in var_name %}
{% if loop.first %}
    {{config['table_name']}} AS {{config['alias']}}
{%else%}
    LEFT JOIN {{config['table_name']}} AS {{config['alias']}} ON {{config['condition']}}
{%endif%}
{%endfor%}