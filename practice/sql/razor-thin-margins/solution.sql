select 
  case when profit > 100 then 'high'
       when profit between 0 and 100 then 'moderate'
       else 'negative' end as tier,
  count(order_id) order_count
from orders
group by tier
