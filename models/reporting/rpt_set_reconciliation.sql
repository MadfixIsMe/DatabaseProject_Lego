with piece_totals as (
    select
        inventory_id,
        sum(case when not is_spare then quantity else 0 end) as non_spare_pieces,
        sum(quantity)                                        as all_pieces
    from {{ ref('fct_inventory_parts') }}
    group by inventory_id
)

select
    s.set_num,
    s.set_name,
    s.release_year,
    s.theme_name,
    s.listed_num_parts,
    t.non_spare_pieces,
    t.all_pieces,
    t.non_spare_pieces - s.listed_num_parts as difference_non_spare,
    case
        when t.non_spare_pieces is null                   then 'no_parts_data'
        when t.non_spare_pieces = s.listed_num_parts      then 'match'
        else 'mismatch'
    end as reconciliation_status
from {{ ref('dim_sets') }} s
left join piece_totals t
    on t.inventory_id = s.inventory_id
