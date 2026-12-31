select count(u.user_id) no_order_count
from users u
left join transactions t
on u.user_id = t.user_id
where transaction_id is null
