USE expiryalert;

-- Existing account passwords are preserved. Rotate them separately when needed.
CREATE USER IF NOT EXISTS 'expiry_final_app'@'127.0.0.1'
    IDENTIFIED BY 'REPLACE_WITH_APP_PASSWORD';

CREATE USER IF NOT EXISTS 'expiry_final_reader'@'127.0.0.1'
    IDENTIFIED BY 'REPLACE_WITH_READER_PASSWORD';

-- The Flask routes read only the objects listed below.
GRANT SELECT ON expiryalert.branch TO 'expiry_final_app'@'127.0.0.1';
GRANT SELECT ON expiryalert.employee TO 'expiry_final_app'@'127.0.0.1';
GRANT SELECT ON expiryalert.expiration_alert TO 'expiry_final_app'@'127.0.0.1';
GRANT SELECT ON expiryalert.food_product TO 'expiry_final_app'@'127.0.0.1';
GRANT SELECT ON expiryalert.food_waste TO 'expiry_final_app'@'127.0.0.1';
GRANT SELECT ON expiryalert.inventory_batch TO 'expiry_final_app'@'127.0.0.1';
GRANT SELECT ON expiryalert.inventory_movement TO 'expiry_final_app'@'127.0.0.1';
GRANT SELECT ON expiryalert.product_category TO 'expiry_final_app'@'127.0.0.1';
GRANT SELECT ON expiryalert.purchase TO 'expiry_final_app'@'127.0.0.1';
GRANT SELECT ON expiryalert.purchase_item TO 'expiry_final_app'@'127.0.0.1';
GRANT SELECT ON expiryalert.storage_location TO 'expiry_final_app'@'127.0.0.1';
GRANT SELECT ON expiryalert.supplier TO 'expiry_final_app'@'127.0.0.1';
GRANT SELECT ON expiryalert.supplier_product TO 'expiry_final_app'@'127.0.0.1';
GRANT SELECT ON expiryalert.v_batch_details TO 'expiry_final_app'@'127.0.0.1';
GRANT SELECT ON expiryalert.v_branch_stock TO 'expiry_final_app'@'127.0.0.1';
GRANT SELECT ON expiryalert.v_purchase_totals TO 'expiry_final_app'@'127.0.0.1';
GRANT SELECT ON expiryalert.v_waste_report TO 'expiry_final_app'@'127.0.0.1';

GRANT INSERT ON expiryalert.food_product
    TO 'expiry_final_app'@'127.0.0.1';

GRANT INSERT ON expiryalert.supplier_product
    TO 'expiry_final_app'@'127.0.0.1';

GRANT UPDATE (storage_id, expiration_date), DELETE ON expiryalert.inventory_batch
    TO 'expiry_final_app'@'127.0.0.1';

GRANT EXECUTE ON PROCEDURE expiryalert.create_purchase
    TO 'expiry_final_app'@'127.0.0.1';

GRANT EXECUTE ON PROCEDURE expiryalert.receive_batch
    TO 'expiry_final_app'@'127.0.0.1';

GRANT EXECUTE ON PROCEDURE expiryalert.record_movement
    TO 'expiry_final_app'@'127.0.0.1';

GRANT EXECUTE ON PROCEDURE expiryalert.record_food_waste
    TO 'expiry_final_app'@'127.0.0.1';

GRANT EXECUTE ON PROCEDURE expiryalert.refresh_alerts
    TO 'expiry_final_app'@'127.0.0.1';

GRANT EXECUTE ON PROCEDURE expiryalert.acknowledge_alert
    TO 'expiry_final_app'@'127.0.0.1';

GRANT SELECT ON expiryalert.v_waste_report
    TO 'expiry_final_reader'@'127.0.0.1';

-- Coursework GRANT/REVOKE demo. The reader ends with access to the waste view only.
GRANT SELECT ON expiryalert.v_purchase_totals
    TO 'expiry_final_reader'@'127.0.0.1';

REVOKE SELECT ON expiryalert.v_purchase_totals
    FROM 'expiry_final_reader'@'127.0.0.1';

SHOW GRANTS FOR 'expiry_final_app'@'127.0.0.1';
SHOW GRANTS FOR 'expiry_final_reader'@'127.0.0.1';
