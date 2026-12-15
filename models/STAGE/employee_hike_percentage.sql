
{{
    config(
        materialized='table'
    )
}}

select {{ dbt_utils.generate_surrogate_key(['employee_id', 'first_name', 'job_id']) }} as skey, employee_id, first_name, job_id, {{employee_hike('40')}} as total_sal from {{ ref('raw_employees') }}