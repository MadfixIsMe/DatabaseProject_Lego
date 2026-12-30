with ranked as (
    select
        id::int       as inventory_id,
        version::int  as version,
        set_num,
        row_number() over (partition by set_num order by version::int desc) as rn
    from {{ source('bronze', 'inventories') }}
)

select inventory_id, version, set_num
from ranked
where rn = 1
