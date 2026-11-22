/*
  product_top_4
  Четыре лучших товара каждого магазина
 */
{#  select#}
{#    store,#}
{#    product,#}
{#    rank() over(partition by store order by qnt) as rank#}
{#from#}
{#     (select#}
{#         store,#}
{#         product,#}
{#         sum(quantity) as qnt#}
{#     from {{ ref ("mart_sales") }}#}
{#        group by store, product#}
{#     order by store) as grp_store#}
{#qualify rank <= 4#}

select
    store,
    product,
    qnt_product,
    top_quantity
from {{ ref ("mart_product_rank_quantity") }}
where top_quantity <= 4
order by store, top_quantity
