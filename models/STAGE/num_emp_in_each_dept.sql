{{
    config(
        materialized='table'
    )
}}


{{dept_wise_emp_cnt('raw_departments', 'raw_employees')}}