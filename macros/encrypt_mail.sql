{% macro encrypt_mail(col) %}

sha2({{ col }},256)

{% endmacro %}