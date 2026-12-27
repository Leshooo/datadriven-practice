--select * from products
select distinct p.category,
       count(distinct t.product_id) products_sold,
       sum(t.total_amount) total_revenue
from transactions t
left join products p
on t.product_id = p.product_id
where p.in_stock = 1
group by p.category
order by total_revenue desc
