{% macro markup(jid)%}

SUM (CASE WHEN JOB_ID = '{{Jjid}}' THEN 1 ELSE 0 END)

{% endmacro%}