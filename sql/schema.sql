Create Table customers(
customer_id SERIAL PRIMARY KEY,
name VARCHAR(20) NOT NULL,
email VARCHAR(50) UNIQUE,
phone VARCHAR(15),
registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

Create Table warehouses(
warehouse_id SERIAL PRIMARY KEY,
name VARCHAR(100),
location VARCHAR(150),
capacity INT);


Create Table orders(
order_id SERIAL PRIMARY KEY,
customer_id INT REFERENCES customers(customer_id),
order_date DATE NOT NULL,
status VARCHAR(15) CHECK(status IN ('Pending','Shipped','Delivered','Cancelled')),
total_amount DECIMAL(10,2));

Create Table shipments(
shipment_id SERIAL PRIMARY KEY,
order_id INT REFERENCES orders(order_id),
warehouse_id INT REFERENCES warehouses(warehouse_id),
origin VARCHAR(20) NOT NULL,
destination VARCHAR(20) NOT NULL,
shipment_date DATE,
delivery_date DATE,
status VARCHAR(20) CHECK (status IN ('In Transit','Delivered','Delayed')));

CREATE TABLE delivery_agents (
agent_id SERIAL PRIMARY KEY,
name VARCHAR(100),
phone VARCHAR(15),
vehicle_number VARCHAR(20)
);

CREATE TABLE deliveries (
delivery_id SERIAL PRIMARY KEY,
shipment_id INT REFERENCES shipments(shipment_id),
agent_id INT REFERENCES delivery_agents(agent_id),
delivery_status VARCHAR(50) CHECK (delivery_status IN ('Assigned', 'Out for Delivery', 'Delivered')),
delivery_time TIMESTAMP
);

Create TABLE payments(
payment_id SERIAL PRIMARY KEY,
order_id INT REFERENCES orders(order_id),
payment_date DATE,
amount DECIMAL(10,2),
payment_method VARCHAR(50) CHECK (payment_method IN ('UPI', 'Card', 'Cash')),
status VARCHAR(50) CHECK (status IN ('Success', 'Failed', 'Pending'))
);