with avge as(
select product_name, category, price, avg(price) over(partition by category )avg_price
from products
)
select product_name, category, price, avg_price
from avge
where price > avg_price
group by product_name,category
order by price
