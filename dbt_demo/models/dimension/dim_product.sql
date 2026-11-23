/*
dim_product
Справочник по товарам
*/
select
    distinct (product),
    price
from {{ ref("stg_sales") }}


