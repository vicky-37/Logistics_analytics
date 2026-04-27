--  Runs when: UPDATE shipments SET status = 'Delivered' WHERE shipment_id = 2;

CREATE OR REPLACE FUNCTION update_order_on_delivery()
Returns TRIGGER AS 
$$
BEGIN
IF New.Status = 'Delivered' Then
    IF Exists(Select 1 From payments Where order_id = New.order_id And status = 'Success')Then
        Update orders set status = 'Delivered' where order_id = New.order_id;
    END IF;
END IF;
Return New; 
END;
$$ Language plpgsql;

Create Trigger trg_update_order_on_delivery
AFTER UPDATE OF status ON shipments
For Each Row
When (New.status = 'Delivered')
Execute Function update_order_on_delivery();


-- Runs when: For Each insert or update in payments table
Create Or Replace Function negative_payments()
Returns Trigger as $$
BEGIN
IF New.amount < 0 Then
    Raise Exception 'Payment amount cannot be negative';
END IF;
Return New;
END;
$$ Language plpgsql;

Create Trigger trg_negative_payments
Before Insert Or update On payments
For Each Row
Execute Function negative_payments();
