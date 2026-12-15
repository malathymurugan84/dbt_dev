

{% macro dept_wise_emp_cnt(dept, emp) %}

select {{dept}}.department_name, count({{emp}}.employee_id)
from {{dept}} inner join {{emp}}
on {{dept}}.department_id = {{emp}}.department_id
group by {{dept}}.department_name

{% endmacro %}