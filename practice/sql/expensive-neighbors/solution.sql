select product_name,
       category,
       price,
       rank() over(partition by category order by price desc) as position
from products
where price is not null
order by category, price desc
