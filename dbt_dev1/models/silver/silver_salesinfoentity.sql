with sales AS
(
    select 
      sales_id,
      gross_amount,
      product_sk,
      customer_sk,
      {{ multiply('unit_price','quantity') }} as calculated_amount,
      payment_method
    from
      {{ ref('bronze_sales') }}

),
product as
(

select

product_sk,
category

from 
{{ ref('bronze_product') }}



),
customer as 

(

    select
    customer_sk,
    gender

    from 
    {{ ref('bronze_customer') }}

),

joint_query as 


( 
  select

sales.sales_id,
sales.gross_amount,
sales.payment_method,
sales.calculated_amount,
product.category,
customer.gender

from 

sales 

join 

product on sales.product_sk = product.product_sk

join 

customer on sales.customer_sk = customer.customer_sk

)

select 

category,
gender,
sum(gross_amount) as total_sales

from

joint_query
 

group by category,gender

order by total_sales desc