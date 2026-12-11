
{{
    config(
        materialized='table'
    )
}}

select employee_id, first_name, job_id, {{employee_hike('40')}} as total_sal from {{ ref('raw_employees') }}