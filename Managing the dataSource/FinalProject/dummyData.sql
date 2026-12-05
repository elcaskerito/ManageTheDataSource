
-- =====================================================
-- 1. PRODUCT DATA
-- =====================================================

INSERT INTO PRODUCT (
    product_id,
    product_name,
    dosage_form,
    strength
)
VALUES
    ('PR101', 'Medivex', 'Tablet', '10 mg'),
    ('PR102', 'Glucofen', 'Tablet', '500 mg'),
    ('PR103', 'Respivon', 'Capsule', '25 mg'),
    ('PR104', 'Dermaclear', 'Cream', '2%'),
    ('PR105', 'Neurovex', 'Injection', '5 mg/mL');


-- =====================================================
-- 2. BATCH DATA
-- =====================================================

INSERT INTO BATCH (
    batch_id,
    product_id,
    manufacture_date,
    expiration_date,
    batch_status
)
VALUES
    ('BT101', 'PR101', '2026-01-10', '2028-01-10', 'Released'),
    ('BT102', 'PR101', '2026-03-15', '2028-03-15', 'Released'),
    ('BT103', 'PR102', '2026-02-20', '2028-02-20', 'Released'),
    ('BT104', 'PR103', '2026-04-05', '2027-04-05', 'Quarantined'),
    ('BT105', 'PR104', '2026-05-12', '2028-05-12', 'Released'),
    ('BT106', 'PR105', '2026-06-18', '2027-06-18', 'Recalled'),
    ('BT107', 'PR102', '2026-07-10', '2026-12-20', 'Released'),
    ('BT108', 'PR103', '2024-08-01', '2026-08-01', 'Expired');


-- =====================================================
-- 3. LOCATION DATA
-- =====================================================

INSERT INTO LOCATION (
    location_id,
    location_name,
    city,
    state
)
VALUES
    ('LC101', 'Midwest Distribution Hub', 'Chicago', 'IL'),
    ('LC102', 'Great Lakes Warehouse', 'Detroit', 'MI'),
    ('LC103', 'Southern Logistics Center', 'Atlanta', 'GA'),
    ('LC104', 'Western Distribution Hub', 'Phoenix', 'AZ');


-- =====================================================
-- 4. CUSTOMER DATA
-- =====================================================

INSERT INTO CUSTOMER (
    customer_id,
    customer_name,
    customer_type,
    city,
    state
)
VALUES
    ('CU101', 'Summit Medical Center', 'Hospital', 'Chicago', 'IL'),
    ('CU102', 'Evergreen Pharmacy', 'Pharmacy', 'Detroit', 'MI'),
    ('CU103', 'United Medical Supply', 'Distributor', 'Atlanta', 'GA'),
    ('CU104', 'Valley Regional Hospital', 'Hospital', 'Phoenix', 'AZ'),
    ('CU105', 'Community Care Pharmacy', 'Pharmacy', 'Columbus', 'OH'),
    ('CU106', 'National Pharma Logistics', 'Distributor', 'Dallas', 'TX'),
    ('CU107', 'Public Health Agency', 'Government', 'Lansing', 'MI'),
    ('CU108', 'Advanced Research Center', 'Research Institution', 'Boston', 'MA');


-- =====================================================
-- 5. INVENTORY DATA
-- =====================================================

INSERT INTO INVENTORY (
    inventory_id,
    batch_id,
    location_id,
    quantity_on_hand,
    last_updated
)
VALUES
    ('IV101', 'BT101', 'LC101', 3200, '2026-11-25'),
    ('IV102', 'BT101', 'LC102', 1800, '2026-11-25'),
    ('IV103', 'BT102', 'LC103', 2500, '2026-11-25'),
    ('IV104', 'BT103', 'LC101', 4200, '2026-11-25'),
    ('IV105', 'BT103', 'LC104', 900, '2026-11-25'),
    ('IV106', 'BT104', 'LC102', 600, '2026-11-25'),
    ('IV107', 'BT105', 'LC103', 1500, '2026-11-25'),
    ('IV108', 'BT106', 'LC104', 350, '2026-11-25'),
    ('IV109', 'BT107', 'LC101', 120, '2026-11-25'),
    ('IV110', 'BT108', 'LC102', 80, '2026-11-25'),
    ('IV111', 'BT105', 'LC104', 0, '2026-11-25'),
    ('IV112', 'BT102', 'LC102', 200, '2026-11-25');


-- =====================================================
-- 6. SHIPMENT DATA
-- =====================================================

INSERT INTO SHIPMENT (
    shipment_id,
    batch_id,
    location_id,
    customer_id,
    shipment_date,
    quantity,
    shipment_status
)
VALUES
    ('SH101', 'BT101', 'LC101', 'CU101', '2026-10-05', 400, 'Delivered'),
    ('SH102', 'BT101', 'LC102', 'CU102', '2026-10-08', 250, 'Delivered'),
    ('SH103', 'BT102', 'LC103', 'CU103', '2026-10-12', 700, 'Delivered'),
    ('SH104', 'BT103', 'LC101', 'CU101', '2026-11-01', 500, 'Delivered'),
    ('SH105', 'BT103', 'LC104', 'CU104', '2026-11-05', 300, 'Shipped'),
    ('SH106', 'BT105', 'LC103', 'CU103', '2026-11-10', 450, 'Delivered'),
    ('SH107', 'BT102', 'LC102', 'CU105', '2026-11-15', 100, 'Pending'),
    ('SH108', 'BT107', 'LC101', 'CU106', '2026-11-18', 50, 'Cancelled'),
    ('SH109', 'BT106', 'LC104', 'CU104', '2026-08-15', 200, 'Delivered'),
    ('SH110', 'BT105', 'LC103', 'CU106', '2026-11-20', 350, 'Shipped'),
    ('SH111', 'BT101', 'LC102', 'CU107', '2026-11-21', 600, 'Delivered'),
    ('SH112', 'BT102', 'LC103', 'CU108', '2026-11-22', 150, 'Delivered');