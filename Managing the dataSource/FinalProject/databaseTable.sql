-- Database: pharmaceutical_db

-- DROP DATABASE IF EXISTS pharmaceutical_db;

CREATE DATABASE pharmaceutical_db
    WITH
    OWNER = elcask
    ENCODING = 'UTF8'
    LC_COLLATE = 'en_US.UTF-8'
    LC_CTYPE = 'en_US.UTF-8'
    TABLESPACE = pg_default
    CONNECTION LIMIT = -1
    IS_TEMPLATE = False;

COMMENT ON DATABASE pharmaceutical_db
    IS 'Final Project Group 4';


-- =====================================================
-- 1. PRODUCT
-- =====================================================

CREATE TABLE PRODUCT (
    product_id VARCHAR(10),
    product_name VARCHAR(100) NOT NULL,
    dosage_form VARCHAR(50) NOT NULL,
    strength VARCHAR(30) NOT NULL,

    CONSTRAINT pk_product_id
        PRIMARY KEY (product_id)
);


-- =====================================================
-- 2. BATCH
-- =====================================================

CREATE TABLE BATCH (
    batch_id VARCHAR(10),
    product_id VARCHAR(10) NOT NULL,
    manufacture_date DATE NOT NULL,
    expiration_date DATE NOT NULL,
    batch_status VARCHAR(20) NOT NULL,

    CONSTRAINT pk_batch_id
        PRIMARY KEY (batch_id),

    CONSTRAINT fk_product_id
        FOREIGN KEY (product_id)
        REFERENCES PRODUCT (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT chk_batch_dates
        CHECK (expiration_date > manufacture_date),

    CONSTRAINT chk_batch_status
        CHECK (
            batch_status IN (
                'Released',
                'Quarantined',
                'Recalled',
                'Expired'
            )
        )
);


-- =====================================================
-- 3. LOCATION
-- =====================================================

CREATE TABLE LOCATION (
    location_id VARCHAR(10),
    location_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state CHAR(2) NOT NULL,

    CONSTRAINT pk_location_id
        PRIMARY KEY (location_id),

    CONSTRAINT chk_location_state
        CHECK (state ~ '^[A-Z]{2}$')
);


-- =====================================================
-- 4. CUSTOMER
-- =====================================================

CREATE TABLE CUSTOMER (
    customer_id VARCHAR(10),
    customer_name VARCHAR(100) NOT NULL,
    customer_type VARCHAR(30) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state CHAR(2) NOT NULL,

    CONSTRAINT pk_customer_id
        PRIMARY KEY (customer_id),

    CONSTRAINT chk_customer_state
        CHECK (state ~ '^[A-Z]{2}$')
);


-- =====================================================
-- 5. INVENTORY
-- =====================================================

CREATE TABLE INVENTORY (
    inventory_id VARCHAR(10),
    batch_id VARCHAR(10) NOT NULL,
    location_id VARCHAR(10) NOT NULL,
    quantity_on_hand INTEGER NOT NULL,
    last_updated DATE NOT NULL,

    CONSTRAINT pk_inventory_id
        PRIMARY KEY (inventory_id),

    CONSTRAINT fk_batch_id
        FOREIGN KEY (batch_id)
        REFERENCES BATCH (batch_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_location_id
        FOREIGN KEY (location_id)
        REFERENCES LOCATION (location_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT uq_inventory_batch_location
        UNIQUE (batch_id, location_id),

    CONSTRAINT chk_inventory_quantity
        CHECK (quantity_on_hand >= 0)
);


-- =====================================================
-- 6. SHIPMENT
-- =====================================================

CREATE TABLE SHIPMENT (
    shipment_id VARCHAR(10),
    batch_id VARCHAR(10) NOT NULL,
    location_id VARCHAR(10) NOT NULL,
    customer_id VARCHAR(10) NOT NULL,
    shipment_date DATE NOT NULL,
    quantity INTEGER NOT NULL,
    shipment_status VARCHAR(20) NOT NULL,

    CONSTRAINT pk_shipment_id
        PRIMARY KEY (shipment_id),

    CONSTRAINT fk_batch_id
        FOREIGN KEY (batch_id)
        REFERENCES BATCH (batch_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_location_id
        FOREIGN KEY (location_id)
        REFERENCES LOCATION (location_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_customer_id
        FOREIGN KEY (customer_id)
        REFERENCES CUSTOMER (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT chk_shipment_quantity
        CHECK (quantity > 0),

    CONSTRAINT chk_shipment_status
        CHECK (
            shipment_status IN (
                'Pending',
                'Shipped',
                'Delivered',
                'Cancelled'
            )
        )
);




postgresql://neondb_owner:npg_2IKoUkBl3LOm@ep-snowy-fog-bdhp3rtw-pooler.c-8.us-east-2.aws.neon.tech/pharmaceutical_db?sslmode=require&channel_binding=require