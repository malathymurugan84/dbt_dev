{{
    config(
        materialized='table'
    )
}}

{% set start_date = '1993-01-01' %}
{% set end_date = '2006-12-31'%}

select j.job_title, d.department_name, concat(e.first_name, ' ', e.last_name) as full_name, jh.start_date, jh.end_date
from {{ ref('raw_jobs') }} j inner join {{ ref('raw_job_history') }} jh
on j.job_id = jh.job_id
inner join {{ ref('raw_departments') }} d
on d.department_id = jh.department_id
inner join {{ ref('raw_employees') }} e
on e.employee_id = jh.employee_id
where jh.start_date >= '{{start_date}}' and jh.end_date <= '{{end_date}}'