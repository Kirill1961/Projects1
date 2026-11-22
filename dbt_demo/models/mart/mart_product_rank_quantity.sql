/*
mart_product_rank_quantity
Самая продающаяся Позиция для магазинов А, В, С
*/
select
store,
product,
qnt_product,
dense_rank() over(partition by store order by qnt_product desc) as top_quantity
from
    (select
        store,
        product,
        sum(quantity) as qnt_product
    from {{ ref ("mart_sales") }}
    group by store, product
{#    order by store#}
    )
order by store
{#QUALIFY#}
{#    dense_rank() over(partition by store order by sum_qnt desc) = 1#}

