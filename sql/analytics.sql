-- SQL query to find the total number of orders placed by each customer, including those who haven't placed any orders, sorted by total orders in descending order and then by customer_id.
SELECT c.customer_id,name,count(*) As Total_Orders FROM customers c LEFT JOIN orders o ON c.customer_id = o.customer_id GROUP BY c.customer_id,c.name ORDER BY Total_Orders DESC,customer_id;

-- SQL query to calculate the total revenue generated from delivered orders.
Select sum(total_amount) as Total_Revenue from orders where status = 'Delivered';

-- Sql Query to find different order statuses and the count of orders in each status.
SELECT delivery_status,count(*) as Total_orders From deliveries GROUP BY delivery_status;



-- SQL query to find Monthly revenue generated from delivered orders.
Select Date_Trunc('month',order_date) AS Month, sum(total_amount) as Total_Revenue From orders where status = 'Delivered' GROUP BY 1 ORDER BY 2 DESC;

-- SQL query to find the top 3 customer By Spending.
Select name, sum(total_amount) as Total_Revenue From customers c join orders o On c.customer_id = o.customer_id where o.status = 'Delivered' GROUP BY name Order By Total_revenue Desc LIMIT 3;

-- SQL query to find the details of delayed shipments.
Select s.shipment_id,o.order_id,c.name,s.status From shipments s join orders o On s.order_id = o.order_id join customers c On o.customer_id = c.customer_id where s.status = 'Delayed';




-- SQL query to calculate the average delivery time in days for delivered orders.
Select Avg(delivery_date-order_date) As Days_Taken from shipments s join orders o On s.order_id = o.order_id where s.status = 'Delivered';  

-- SQL query to find payment success rate for all payment method.
Select payment_method, count(*) Filter(where status = 'Success') * 100.0/ count(*) as Success_Rate from payments GROUP BY payment_method;
-- without filter statement
SELECT payment_method,Sum(case
    WHEN status = 'Success' then 1
    else 0
    end) * 100.0
    /count(*) as Success_Rate From payments GROUP BY payment_method;

-- SQL query to find the total shipments and total delivered shipments from each warehouse.
Select w.name,count(s.warehouse_id) As Total_Shipments,sum(case when s.status = 'Delivered' then 1 else 0 end) as Total_Delivered from warehouses w left join shipments s On w.warehouse_id = s.warehouse_id group by w.name order by Total_Delivered desc;



