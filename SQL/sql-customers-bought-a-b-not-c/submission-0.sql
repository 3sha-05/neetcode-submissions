-- Write your query below
select c.customer_id,c.customer_name
from customers as c
join orders as o on o.customer_id=c.customer_id
group by c.customer_id,o.customer_id
having count(*) filter(where o.product_name='A')>0 and 
count(*) filter(where o.product_name='B')>0
and count(*) filter(where o.product_name='C')=0
order by c.customer_name;