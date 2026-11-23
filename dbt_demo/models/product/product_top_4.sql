/*
  product_top_4
  Таблица для metabase юзера
  Четыре лучших товара каждого магазина
 */
select
    store,
    product,
    qnt_product,
    top_quantity
from {{ ref ("mart_product_rank_quantity") }}
where top_quantity <= 2
order by store, top_quantity
