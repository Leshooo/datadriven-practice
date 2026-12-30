select p.category,
       count(distinct t.user_id) as unique_buyers,
       sum(t.total_amount) as total_revenue
from products p
left join transactions t
on p.product_id = t.product_id
group by p.category
having unique_buyers >= 3
order by total_revenue desc
