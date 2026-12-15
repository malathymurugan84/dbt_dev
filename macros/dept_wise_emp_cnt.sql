

{% macro dept_wise_emp_cnt(raw_departments, raw_employees) %}

select {{raw_departments}}.department_name, count({{raw_employees}}.employee_id)
from {{raw_departments}} inner join {{raw_employees}}
on {{raw_departments}}.department_id = {{raw_employees}}.department_id
group by {{raw_departments}}.department_name

{% endmacro %}