Create View monthly_revenue_view AS
Select Date_Trunc('month',order_date) AS Month, 
sum(total_amount) as Total_Revenue 
From orders where status = 'Delivered' GROUP BY 1;


Create View top_customers_view AS
Select c.name, sum(total_amount) as Total_Revenue 
From customers c join orders o On c.customer_id = o.customer_id 
where o.status = 'Delivered' GROUP BY name;


Create View shipment_status_view AS
Select s.shipment_id,o.order_id,c.name,s.status From shipments s 
join orders o On s.order_id = o.order_id 
join customers c On o.customer_id = c.customer_id;


CREATE View warehouse_performance_view AS
Select w.warehouse_id,w.name,count(s.shipment_id) As Total_Shipments,
sum(case when s.status = 'Delivered' then 1 else 0 end) as Total_Delivered 
from warehouses w left join shipments s On w.warehouse_id = s.warehouse_id 
group by w.warehouse_id, w.name;


CREATE View payment_summary_view AS
Select status, count(*) as Total_Payments,sum(amount) as Total_Amount 
from payments GROUP BY status;


SELECT * FROM monthly_revenue_view;
SELECT * FROM top_customers_view;
SELECT * FROM shipment_status_view;
SELECT * FROM warehouse_performance_view;
SELECT * FROM payment_summary_view;




