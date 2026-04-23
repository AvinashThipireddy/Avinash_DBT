with sales as
(
    select sales_id,product_sk,customer_sk,gross_amount,
    payment_method,{{ multiply('unit_price','quantity') }} as total_amount
    from {{ ref('bronze_sales') }}
),
 products as
 (
    select
     product_sk,category
    from 
    {{ ref('bronze_product') }}
 ),

 customer as
 (
    select 
    customer_sk,
    gender
    from
    {{ ref("bronze_customer")}}
 ),
joined_data as(
select
sales.sales_id,
sales.gross_amount,
sales.payment_method,
products.category,
customer.gender
from 
 sales
 inner join products on sales.product_sk = products.product_sk
 inner join customer on sales.customer_sk = customer.customer_sk
)

select
category,
gender,
sum(gross_amount) as total_sales
from
joined_data
group by
category,
gender
order by
total_sales desc