-- Categories
CREATE TABLE Categories (
    category_id VARCHAR(20) PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL
);

-- Products
CREATE TABLE Products (
    product_id VARCHAR(20) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id VARCHAR(20),
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

-- Vendors
CREATE TABLE Vendors (
    vendor_id VARCHAR(20) PRIMARY KEY,
    vendor_name VARCHAR(100) NOT NULL
);

-- ProductVendor (many-to-many: Products ↔ Vendors)
CREATE TABLE ProductVendor (
    product_id VARCHAR(20),
    vendor_id VARCHAR(20),
    PRIMARY KEY (product_id, vendor_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    FOREIGN KEY (vendor_id) REFERENCES Vendors(vendor_id)
);

-- Customers
CREATE TABLE Customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    age INT,
    address VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    pincode VARCHAR(10),
    mobile_number VARCHAR(15),
    email VARCHAR(100) UNIQUE NOT NULL
);


-- Orders
CREATE TABLE Orders (
    order_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- OrderDetails (many-to-many: Orders ↔ Products)
CREATE TABLE OrderDetails (
    order_detail_id VARCHAR(30) PRIMARY KEY,
    order_id VARCHAR(20),
    product_id VARCHAR(20),
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2),
    discount DECIMAL(5,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- SiteVisits
CREATE TABLE SiteVisits (
    visit_id VARCHAR(30) PRIMARY KEY,
    product_id VARCHAR(20),
    visit_timestamp DATE,
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- Warehouses
CREATE TABLE Warehouses (
    warehouse_id VARCHAR(20) PRIMARY KEY,
    warehouse_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);

-- WarehouseManagers
CREATE TABLE WarehouseManagers (
    manager_id VARCHAR(20) PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    age INT,
    address VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    pincode VARCHAR(10),
    mobile_number VARCHAR(15),
    email VARCHAR(100) UNIQUE NOT NULL,
    warehouse_id VARCHAR(20) UNIQUE,
    FOREIGN KEY (warehouse_id) REFERENCES Warehouses(warehouse_id)
);


-- Inventory (Products ↔ Warehouses)
CREATE TABLE Inventory (
    inventory_id VARCHAR(30) PRIMARY KEY,
    product_id VARCHAR(20),
    warehouse_id VARCHAR(20),
    stock_quantity INT,
    FOREIGN KEY (product_id) REFERENCES Products(product_id),
    FOREIGN KEY (warehouse_id) REFERENCES Warehouses(warehouse_id)
);

-- Returns (linked to OrderDetails)
CREATE TABLE Returns (
    return_id VARCHAR(30) PRIMARY KEY,
    order_detail_id VARCHAR(30) UNIQUE,
    return_date DATE,
    reason TEXT,
    FOREIGN KEY (order_detail_id) REFERENCES OrderDetails(order_detail_id)
);

-- DeliveryPersonal
CREATE TABLE Delivery_Personnel (
    personnel_id VARCHAR(20) PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    age INT,
    address VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    pincode VARCHAR(10),
    mobile_number VARCHAR(15),
    email VARCHAR(100) UNIQUE NOT NULL,
    contact_info VARCHAR(255)
);


-- Delivery_Tracking (linked to Orders)
CREATE TABLE Delivery_Tracking (
    shipment_id    VARCHAR(30) PRIMARY KEY,
    order_id       VARCHAR(20),
    status         VARCHAR(50),
    shipped_date   DATE,
    estd_delivery_date  DATE,
    delivery_date  DATE,
    personnel_id   VARCHAR(20),
    FOREIGN KEY (order_id)     REFERENCES Orders(order_id),
    FOREIGN KEY (personnel_id) REFERENCES Delivery_Personnel(personnel_id)
);

