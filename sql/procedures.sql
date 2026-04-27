CREATE OR REPLACE PROCEDURE usf_update_payment_status(
    IN p_order_id INT,
    IN p_status VARCHAR(20)
)
LANGUAGE plpgsql
AS $$
Begin
Update payments Set status = p_status,payment_date = CURRENT_DATE
Where order_id = p_order_id;

IF p_status = 'Success' THEN
    UPDATE orders SET status = 'Shipped' WHERE order_id = p_order_id;

END IF;
End;
$$;


CREATE OR REPLACE PROCEDURE usf_assign_delivery_agent(
    IN p_shipment_id INT,
    IN p_agent_id INT
)
LANGUAGE plpgsql
AS $$
BEGIN

IF EXISTS(Select 1 From deliveries Where Shipment_id = p_shipment_id)Then
    RAISE EXCEPTION 'Shipment already assigned to a delivery agent';
ELSE
    INSERT INTO deliveries (shipment_id, agent_id, delivery_status, delivery_time)
    VALUES (p_shipment_id, p_agent_id, 'Assigned', CURRENT_TIMESTAMP);
END IF;
END;
$$;

-- Call usf_update_payment_status(1,'Success');
-- call usf_assign_delivery_agent(1,1);