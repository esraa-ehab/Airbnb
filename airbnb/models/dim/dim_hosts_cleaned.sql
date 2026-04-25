with src_hosts as (
    select * from {{ ref("src_hosts") }}
)

select 
    host_id,
    CASE 
        WHEN HOST_NAME is NULL then 'Anonymous'
        else HOST_NAME
    End as HOST_NAME,
    is_superhost,
    created_at,
    updated_at
from src_hosts
    