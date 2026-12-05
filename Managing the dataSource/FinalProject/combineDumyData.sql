

-- first data insertion

BEGIN;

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

COMMIT;


-- second data insertion


INSERT INTO public.product (product_id, product_name, dosage_form, strength)
VALUES
    ('PR201', 'Avenora', 'Tablet', '10 mg'),
    ('PR202', 'Belvion', 'Capsule', '25 mg'),
    ('PR203', 'Ceralis', 'Injection', '5 mg/mL'),
    ('PR204', 'Doventra', 'Cream', '2%'),
    ('PR205', 'Elunex', 'Tablet', '50 mg'),
    ('PR206', 'Faronil', 'Solution', '10 mg/mL'),
    ('PR207', 'Galvessa', 'Capsule', '100 mg'),
    ('PR208', 'Heliora', 'Tablet', '20 mg'),
    ('PR209', 'Iveron', 'Cream', '1%'),
    ('PR210', 'Junavex', 'Injection', '2 mg/mL');

INSERT INTO public.batch (batch_id, product_id, manufacture_date, expiration_date, batch_status)
VALUES
    ('BT201', 'PR201', DATE '2026-01-01', DATE '2028-01-01', 'Released'),
    ('BT202', 'PR202', DATE '2026-01-13', DATE '2028-01-13', 'Released'),
    ('BT203', 'PR203', DATE '2026-01-25', DATE '2028-01-25', 'Released'),
    ('BT204', 'PR204', DATE '2026-02-06', DATE '2028-02-06', 'Released'),
    ('BT205', 'PR205', DATE '2026-02-18', DATE '2028-02-18', 'Released'),
    ('BT206', 'PR206', DATE '2026-03-02', DATE '2028-03-01', 'Released'),
    ('BT207', 'PR207', DATE '2026-03-14', DATE '2028-03-13', 'Released'),
    ('BT208', 'PR208', DATE '2026-03-26', DATE '2028-03-25', 'Released'),
    ('BT209', 'PR209', DATE '2026-04-07', DATE '2028-04-06', 'Released'),
    ('BT210', 'PR210', DATE '2026-04-19', DATE '2028-04-18', 'Released'),
    ('BT211', 'PR201', DATE '2026-05-01', DATE '2028-04-30', 'Released'),
    ('BT212', 'PR202', DATE '2026-05-13', DATE '2028-05-12', 'Quarantined'),
    ('BT213', 'PR203', DATE '2026-05-25', DATE '2028-05-24', 'Recalled'),
    ('BT214', 'PR204', DATE '2024-05-01', DATE '2026-05-01', 'Expired'),
    ('BT215', 'PR205', DATE '2026-06-18', DATE '2026-12-20', 'Released');

INSERT INTO public.location (location_id, location_name, city, state)
VALUES
    ('LC201', 'Central Supply Hub', 'Indianapolis', 'IN'),
    ('LC202', 'Lakeside Distribution', 'Grand Rapids', 'MI'),
    ('LC203', 'Pacific Warehouse', 'Portland', 'OR'),
    ('LC204', 'Atlantic Logistics', 'Richmond', 'VA'),
    ('LC205', 'Mountain Supply Center', 'Denver', 'CO');

INSERT INTO public.customer (customer_id, customer_name, customer_type, city, state)
VALUES
    ('CU201', 'Indianapolis Medical Center', 'Hospital', 'Indianapolis', 'IN'),
    ('CU202', 'Grand Rapids Community Pharmacy', 'Pharmacy', 'Grand Rapids', 'MI'),
    ('CU203', 'Portland Medical Supply', 'Distributor', 'Portland', 'OR'),
    ('CU204', 'Richmond Public Health Office', 'Government', 'Richmond', 'VA'),
    ('CU205', 'Denver Care Clinic', 'Clinic', 'Denver', 'CO'),
    ('CU206', 'Madison Research Center', 'Research Institution', 'Madison', 'WI'),
    ('CU207', 'Austin Medical Center', 'Hospital', 'Austin', 'TX'),
    ('CU208', 'Boston Community Pharmacy', 'Pharmacy', 'Boston', 'MA'),
    ('CU209', 'Columbus Medical Supply', 'Distributor', 'Columbus', 'OH'),
    ('CU210', 'Seattle Public Health Office', 'Government', 'Seattle', 'WA'),
    ('CU211', 'Raleigh Care Clinic', 'Clinic', 'Raleigh', 'NC'),
    ('CU212', 'Tampa Research Center', 'Research Institution', 'Tampa', 'FL'),
    ('CU213', 'Lansing Medical Center', 'Hospital', 'Lansing', 'MI'),
    ('CU214', 'Albany Community Pharmacy', 'Pharmacy', 'Albany', 'NY'),
    ('CU215', 'Boise Medical Supply', 'Distributor', 'Boise', 'ID');

INSERT INTO public.inventory (inventory_id, batch_id, location_id, quantity_on_hand, last_updated)
VALUES
    ('IV201', 'BT201', 'LC201', 1112, DATE '2026-11-25'),
    ('IV202', 'BT202', 'LC202', 404, DATE '2026-11-25'),
    ('IV203', 'BT203', 'LC203', 2453, DATE '2026-11-25'),
    ('IV204', 'BT204', 'LC204', 2206, DATE '2026-11-25'),
    ('IV205', 'BT205', 'LC205', 2028, DATE '2026-11-25'),
    ('IV206', 'BT206', 'LC201', 1343, DATE '2026-11-25'),
    ('IV207', 'BT207', 'LC202', 1039, DATE '2026-11-25'),
    ('IV208', 'BT208', 'LC203', 912, DATE '2026-11-25'),
    ('IV209', 'BT209', 'LC204', 3656, DATE '2026-11-25'),
    ('IV210', 'BT210', 'LC205', 460, DATE '2026-11-25'),
    ('IV211', 'BT211', 'LC201', 444, DATE '2026-11-25'),
    ('IV212', 'BT212', 'LC202', 967, DATE '2026-11-25'),
    ('IV213', 'BT213', 'LC203', 1991, DATE '2026-11-25'),
    ('IV214', 'BT214', 'LC204', 2105, DATE '2026-11-25'),
    ('IV215', 'BT215', 'LC205', 120, DATE '2026-11-25'),
    ('IV216', 'BT201', 'LC203', 4339, DATE '2026-11-25'),
    ('IV217', 'BT202', 'LC204', 0, DATE '2026-11-25'),
    ('IV218', 'BT203', 'LC205', 417, DATE '2026-11-25'),
    ('IV219', 'BT204', 'LC201', 1828, DATE '2026-11-25'),
    ('IV220', 'BT205', 'LC202', 3636, DATE '2026-11-25'),
    ('IV221', 'BT206', 'LC203', 2005, DATE '2026-11-25'),
    ('IV222', 'BT207', 'LC204', 3879, DATE '2026-11-25'),
    ('IV223', 'BT208', 'LC205', 2478, DATE '2026-11-25'),
    ('IV224', 'BT209', 'LC201', 253, DATE '2026-11-25'),
    ('IV225', 'BT210', 'LC202', 1507, DATE '2026-11-25');

INSERT INTO public.shipment (shipment_id, batch_id, location_id, customer_id, shipment_date, quantity, shipment_status)
VALUES
    ('SH201', 'BT201', 'LC201', 'CU201', DATE '2026-09-01', 128, 'Delivered'),
    ('SH202', 'BT202', 'LC202', 'CU202', DATE '2026-09-03', 107, 'Delivered'),
    ('SH203', 'BT203', 'LC203', 'CU203', DATE '2026-09-05', 91, 'Shipped'),
    ('SH204', 'BT204', 'LC204', 'CU204', DATE '2026-09-07', 59, 'Pending'),
        ('SH205', 'BT205', 'LC205', 'CU205', DATE '2026-09-09', 75, 'Cancelled'),
    ('SH206', 'BT206', 'LC201', 'CU206', DATE '2026-09-11', 106, 'Delivered'),
    ('SH207', 'BT207', 'LC202', 'CU207', DATE '2026-09-13', 46, 'Delivered'),
    ('SH208', 'BT208', 'LC203', 'CU208', DATE '2026-09-15', 43, 'Shipped'),
    ('SH209', 'BT209', 'LC204', 'CU209', DATE '2026-09-17', 117, 'Pending'),
    ('SH210', 'BT210', 'LC205', 'CU210', DATE '2026-09-19', 44, 'Cancelled'),
    ('SH211', 'BT211', 'LC201', 'CU211', DATE '2026-09-21', 111, 'Delivered'),
    ('SH212', 'BT213', 'LC203', 'CU212', DATE '2026-09-23', 108, 'Delivered'),
    ('SH213', 'BT215', 'LC205', 'CU213', DATE '2026-09-25', 174, 'Shipped'),
    ('SH214', 'BT201', 'LC203', 'CU214', DATE '2026-09-27', 87, 'Pending'),
    ('SH215', 'BT202', 'LC204', 'CU215', DATE '2026-09-29', 31, 'Cancelled'),
    ('SH216', 'BT203', 'LC205', 'CU201', DATE '2026-10-01', 137, 'Delivered'),
    ('SH217', 'BT204', 'LC201', 'CU202', DATE '2026-10-03', 157, 'Delivered'),
    ('SH218', 'BT205', 'LC202', 'CU203', DATE '2026-10-05', 51, 'Shipped'),
    ('SH219', 'BT206', 'LC203', 'CU204', DATE '2026-10-07', 116, 'Pending'),
    ('SH220', 'BT207', 'LC204', 'CU205', DATE '2026-10-09', 40, 'Cancelled'),
    ('SH221', 'BT208', 'LC205', 'CU206', DATE '2026-10-11', 161, 'Delivered'),
    ('SH222', 'BT209', 'LC201', 'CU207', DATE '2026-10-13', 95, 'Delivered'),
    ('SH223', 'BT210', 'LC202', 'CU208', DATE '2026-10-15', 180, 'Shipped'),
    ('SH224', 'BT201', 'LC201', 'CU209', DATE '2026-10-17', 178, 'Pending'),
    ('SH225', 'BT202', 'LC202', 'CU210', DATE '2026-10-19', 112, 'Cancelled'),
    ('SH226', 'BT203', 'LC203', 'CU211', DATE '2026-10-21', 167, 'Delivered'),
    ('SH227', 'BT204', 'LC204', 'CU212', DATE '2026-10-23', 69, 'Delivered'),
    ('SH228', 'BT205', 'LC205', 'CU213', DATE '2026-10-25', 37, 'Shipped'),
    ('SH229', 'BT206', 'LC201', 'CU214', DATE '2026-10-27', 31, 'Pending'),
    ('SH230', 'BT207', 'LC202', 'CU215', DATE '2026-10-29', 78, 'Cancelled');

