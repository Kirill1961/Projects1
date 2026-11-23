/*
 product_sales
 Таблица для metabase юзера
 Дата, магазин, товар, количество, сумма продаж
 */
 select
    date,
    store,
    product,
    quantity,
    revenue
 from {{ ref ("mart_sales") }}