{{
    config(
        materialized='table'
    )
}}

select job_id, {{mark_up('AD_VP')}} as AD_VP_cnt, {{mark_up('IT_PROG')}} as IT_PROG_cnt
from {{ ref('raw_employees') }}
group by job_id