/*
product_ranking
Таблица для metabase юзера
Берём готовую таблицу для product из mart_product_rank_quantity
 */
select
    store,
    product,
    qnt_product,
    top_quantity
from {{ ref ("mart_product_rank_quantity") }}
order by store, top_quantity