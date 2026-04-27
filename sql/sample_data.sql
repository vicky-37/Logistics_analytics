INSERT INTO customers (name, email, phone) VALUES
('Amit Sharma', 'amit@gmail.com', '9876543210'),
('Priya Verma', 'priya@gmail.com', '9123456780'),
('Rahul Singh', 'rahul@gmail.com', '9988776655'),
('Neha Gupta', 'neha@gmail.com', '9090909090'),
('Arjun Mehta', 'arjun@gmail.com', '8888888888');

INSERT INTO warehouses (name, location, capacity) VALUES
('Delhi Hub', 'Delhi', 1000),
('Mumbai Hub', 'Mumbai', 1500),
('Bangalore Hub', 'Bangalore', 1200);

INSERT INTO orders (customer_id, order_date, status, total_amount) VALUES
(1, '2025-01-10', 'Delivered', 2500),
(2, '2025-01-12', 'Shipped', 1800),
(3, '2025-01-15', 'Pending', 3200),
(4, '2025-01-18', 'Cancelled', 1500),
(5, '2025-01-20', 'Delivered', 4100),
(1, '2025-02-05', 'Delivered', 2200),
(2, '2025-02-10', 'Shipped', 2700);

INSERT INTO shipments (order_id, warehouse_id,origin, destination, shipment_date, delivery_date, status) VALUES
(1, 1,'Delhi', 'Mumbai', '2025-01-11', '2025-01-13', 'Delivered'),
(2, 2, 'Mumbai', 'Bangalore', '2025-01-13', NULL, 'In Transit'),
(3, 3, 'Bangalore', 'Delhi', NULL, NULL, 'Delayed'),
(5, 1, 'Delhi', 'Mumbai', '2025-01-21', '2025-01-25', 'Delivered'),
(6, 2, 'Mumbai', 'Bangalore', '2025-02-06', '2025-02-08', 'Delivered'),
(7, 3, 'Bangalore', 'Delhi', '2025-02-11', NULL, 'In Transit');

INSERT INTO delivery_agents (name, phone, vehicle_number) VALUES
('Ravi Kumar', '9000000001', 'KA01AB1234'),
('Suresh Yadav', '9000000002', 'MH02CD5678'),
('Imran Khan', '9000000003', 'DL03EF9012');

INSERT INTO deliveries (shipment_id, agent_id, delivery_status, delivery_time) VALUES
(1, 1, 'Delivered', '2025-01-13 10:30:00'),
(2, 2, 'Out for Delivery', NULL),
(4, 1, 'Delivered', '2025-01-25 14:00:00'),
(5, 3, 'Delivered', '2025-02-08 09:45:00'),
(6, 2, 'Out for Delivery', NULL);

INSERT INTO payments (order_id, payment_date, amount, payment_method, status) VALUES
(1, '2025-01-10', 2500, 'UPI', 'Success'),
(2, '2025-01-12', 1800, 'Card', 'Success'),
(3, '2025-01-15', 3200, 'UPI', 'Pending'),
(4, '2025-01-18', 1500, 'Cash', 'Failed'),
(5, '2025-01-20', 4100, 'Card', 'Success'),
(6, '2025-02-05', 2200, 'UPI', 'Success'),
(7, '2025-02-10', 2700, 'Card', 'Success');