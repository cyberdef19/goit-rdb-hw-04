use mydb;

select cat.name, count(cat.id) as Count, avg(od.quantity) as Avg_Quantity
from order_details as od
inner join orders as ord on ord.id = od.order_id
inner join products as pr on pr.id = od.product_id
inner join customers as cust on cust.id = ord.customer_id 
inner join employees as emp on emp.employee_id = ord.employee_id
inner join shippers as sh on sh.id = ord.shipper_id
inner join suppliers as sup on sup.id = pr.supplier_id
inner join categories as cat on cat.id = pr.category_id
group by cat.name
having Avg_Quantity > 21
order by Count desc
limit 4 offset 1;