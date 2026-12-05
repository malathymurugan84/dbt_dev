{{
    config(
        materialized='table'
    )
}}

{% set dept_emp_cnt = 2 %}

select c.country_name, l.city, count(distinct d.department_id) as department_count
from {{ ref('raw_employees') }} e join {{ ref('raw_departments') }} d 
on e.department_id = d.department_id
join {{ ref('raw_locations') }} l 
on d.location_id = l.location_id
join {{ ref('raw_countries') }} c 
on l.country_id = c.country_id
group by c.country_name, l.city
having count(e.employee_id) >= {{dept_emp_cnt}}