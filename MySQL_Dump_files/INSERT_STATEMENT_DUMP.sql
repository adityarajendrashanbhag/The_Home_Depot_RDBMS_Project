-- Extended & Rich Sample Data for Home Depot Online DBMS (Enterprise-Level)

-- 1. Categories (15 entries)
INSERT INTO Categories (category_id, category_name) VALUES
('CAT001', 'Power Tools'), ('CAT002', 'Lighting'), ('CAT003', 'Plumbing'),
('CAT004', 'Paint & Supplies'), ('CAT005', 'Flooring'), ('CAT006', 'Outdoor Equipment'),
('CAT007', 'Kitchen'), ('CAT008', 'Bathroom'), ('CAT009', 'Electrical'),
('CAT010', 'Building Materials'), ('CAT011', 'Hardware'), ('CAT012', 'Appliances'),
('CAT013', 'Heating & Cooling'), ('CAT014', 'Home Decor'), ('CAT015', 'Storage & Organization');

-- 2. Products (30 entries)
INSERT INTO Products (product_id, product_name, category_id) VALUES
('PROD001','Cordless Drill','CAT004'),
('PROD002','LED Bulb Pack','CAT014'),
('PROD003','Pipe Wrench','CAT001'),
('PROD004','Wall Paint','CAT013'),
('PROD005','Vinyl Flooring Roll','CAT007'),
('PROD006','Lawn Mower','CAT005'),
('PROD007','Kitchen Sink','CAT012'),
('PROD008','Bathroom Mirror','CAT002'),
('PROD009','Electrical Wire','CAT006'),
('PROD010','Cement Bag','CAT011'),
('PROD011','Hammer','CAT015'),
('PROD012','Microwave Oven','CAT003'),
('PROD013','Portable Heater','CAT010'),
('PROD014','Curtains','CAT008'),
('PROD015','Storage Bins','CAT009'),
('PROD016','Angle Grinder','CAT002'),
('PROD017','Ceiling Light','CAT006'),
('PROD018','Faucet Set','CAT013'),
('PROD019','Paint Roller','CAT001'),
('PROD020','Garage Tiles','CAT007'),
('PROD021','Chainsaw','CAT012'),
('PROD022','Pendant Lamp','CAT004'),
('PROD023','Shower Set','CAT005'),
('PROD024','Wood Primer','CAT011'),
('PROD025','Laminate Planks','CAT003'),
('PROD026','Leaf Blower','CAT008'),
('PROD027','Stove Top','CAT014'),
('PROD028','Towel Rack','CAT010'),
('PROD029','Fuse Box','CAT015'),
('PROD030','Drywall Sheet','CAT009'),
('PROD031','Tool Set Combo','CAT006'),
('PROD032','Toaster Oven','CAT001'),
('PROD033','Smart Thermostat','CAT003'),
('PROD034','Window Blinds','CAT007'),
('PROD035','Shelving Unit','CAT010'),
('PROD036','Electric Screwdriver','CAT013'),
('PROD037','Motion Sensor Light','CAT008'),
('PROD038','Adjustable Wrench','CAT005'),
('PROD039','Paint Tray Set','CAT014'),
('PROD040','Carpet Tiles','CAT002');


-- 3. Vendors (10 entries)
INSERT INTO Vendors (vendor_id, vendor_name) VALUES
('VEND001','ToolMasters'),('VEND002','BrightLight Co.'),('VEND003','PlumbRight'),
('VEND004','ColorPro'),('VEND005','FloorKing'),('VEND006','GardenWorks'),
('VEND007','HomeEssentials'),('VEND008','MirrorWorld'),('VEND009','PowerGrid'),
('VEND010','BuildSafe');

-- 4. ProductVendor (30 mappings)
INSERT INTO ProductVendor (product_id, vendor_id) VALUES
('PROD001','VEND001'),('PROD002','VEND002'),('PROD003','VEND003'),('PROD004','VEND004'),
('PROD005','VEND005'),('PROD006','VEND006'),('PROD007','VEND007'),('PROD008','VEND008'),
('PROD009','VEND009'),('PROD010','VEND010'),('PROD011','VEND001'),('PROD012','VEND007'),
('PROD013','VEND007'),('PROD014','VEND008'),('PROD015','VEND008'),('PROD016','VEND001'),
('PROD017','VEND002'),('PROD018','VEND003'),('PROD019','VEND004'),('PROD020','VEND005'),
('PROD021','VEND001'),('PROD022','VEND002'),('PROD023','VEND003'),('PROD024','VEND004'),
('PROD025','VEND005'),('PROD026','VEND006'),('PROD027','VEND007'),('PROD028','VEND008'),
('PROD029','VEND009'),('PROD030','VEND010'),('PROD031','VEND004'),('PROD032','VEND009'),
('PROD033','VEND002'),('PROD034','VEND006'),('PROD035','VEND003'),('PROD036','VEND010'),
('PROD037','VEND001'),('PROD038','VEND007'),
('PROD039','VEND005'),('PROD040','VEND008');

-- 5. Customers (10 entries)
INSERT INTO Customers (customer_id, first_name, last_name, age, address, city, state, pincode, mobile_number, email) VALUES
('CUST001', 'Alice', 'Smith', 30, '123 Oak Street', 'New York', 'NY', '10001', '555-1234', 'alice@example.com'),
('CUST002', 'Bob', 'Johnson', 40, '456 Maple Avenue', 'Los Angeles', 'CA', '90001', '555-5678', 'bob@example.com'),
('CUST003', 'Chloe', 'Davis', 25, '789 Birch Road', 'Chicago', 'IL', '60601', '555-8765', 'chloe@example.com'),
('CUST004', 'Daniel', 'Ray', 35, '101 Pine Lane', 'Houston', 'TX', '77001', '555-4321', 'daniel@example.com'),
('CUST005', 'Ella', 'Greene', 28, '202 Cedar Drive', 'Phoenix', 'AZ', '85001', '555-1122', 'ella@example.com'),
('CUST006', 'Frank', 'Ford', 50, '303 Elm Blvd', 'Philadelphia', 'PA', '19101', '555-3344', 'frank@example.com'),
('CUST007', 'Grace', 'Miles', 32, '404 Redwood Place', 'San Antonio', 'TX', '78201', '555-5567', 'grace@example.com'),
('CUST008', 'Hank', 'Lee', 45, '505 Fir Street', 'Dallas', 'TX', '75201', '555-7788', 'hank@example.com'),
('CUST009', 'Isla', 'Wong', 38, '606 Palm Way', 'San Jose', 'CA', '95101', '555-8899', 'isla@example.com'),
('CUST010', 'Jake', 'Carter', 33, '707 Ash Avenue', 'Miami', 'FL', '33101', '555-9900', 'jake@example.com');


-- 6. Orders (30 orders 2025-04-23 to 2025-04-30)
INSERT INTO Orders (order_id, customer_id, order_date) VALUES
('ORD001','CUST001','2025-04-23'),('ORD002','CUST001','2025-04-23'),
('ORD003','CUST001','2025-04-24'),('ORD004','CUST002','2025-04-24'),
('ORD005','CUST002','2025-04-25'),('ORD006','CUST003','2025-04-25'),
('ORD007','CUST003','2025-04-26'),('ORD008','CUST004','2025-04-26'),
('ORD009','CUST004','2025-04-27'),('ORD010','CUST005','2025-04-27'),
('ORD011','CUST005','2025-04-28'),('ORD012','CUST006','2025-04-28'),
('ORD013','CUST006','2025-04-29'),('ORD014','CUST007','2025-04-29'),
('ORD015','CUST008','2025-04-30'),('ORD016','CUST008','2025-04-30'),
('ORD017','CUST009','2025-04-30'),('ORD018','CUST010','2025-04-30'),
('ORD019','CUST010','2025-04-23'),('ORD020','CUST009','2025-04-24'),
('ORD021','CUST008','2025-04-25'),('ORD022','CUST007','2025-04-26'),
('ORD023','CUST006','2025-04-27'),('ORD024','CUST005','2025-04-28'),
('ORD025','CUST004','2025-04-29'),('ORD026','CUST003','2025-04-30'),
('ORD027','CUST002','2025-04-23'),('ORD028','CUST001','2025-04-24'),
('ORD029','CUST010','2025-04-25'),('ORD030','CUST009','2025-04-26'),
('ORD031','CUST002','2025-04-28'),('ORD032','CUST003','2025-04-28'),
('ORD033','CUST004','2025-04-28'),('ORD034','CUST005','2025-04-29'),
('ORD035','CUST006','2025-04-29'),('ORD036','CUST007','2025-04-30'),
('ORD037','CUST008','2025-04-25'),('ORD038','CUST009','2025-04-26'),
('ORD039','CUST010','2025-04-27'),('ORD040','CUST001','2025-04-30'),
('ORD041','CUST002','2025-04-24'),('ORD042','CUST003','2025-04-24'),
('ORD043','CUST004','2025-04-25'),('ORD044','CUST005','2025-04-25'),
('ORD045','CUST006','2025-04-26'),('ORD046','CUST007','2025-04-27'),
('ORD047','CUST008','2025-04-28'),('ORD048','CUST009','2025-04-29'),
('ORD049','CUST010','2025-04-29'),('ORD050','CUST001','2025-04-25');


-- 7. OrderDetails (30 entries)
INSERT INTO OrderDetails (order_detail_id, order_id, product_id, quantity, unit_price, discount) VALUES
('OD001','ORD001','PROD005',1,89.99,0.10),('OD002','ORD002','PROD001',2,49.99,0.00),
('OD003','ORD003','PROD003',1,24.99,0.05),('OD004','ORD004','PROD002',3,15.99,0.00),
('OD005','ORD005','PROD006',1,299.99,0.00),('OD006','ORD006','PROD004',2,19.99,0.00),
('OD007','ORD007','PROD007',1,199.99,0.15),('OD008','ORD008','PROD009',3,12.49,0.00),
('OD009','ORD009','PROD008',2,89.99,0.00),('OD010','ORD010','PROD011',1,14.99,0.00),
('OD011','ORD011','PROD012',1,129.99,0.00),('OD012','ORD012','PROD010',5,7.99,0.05),
('OD013','ORD013','PROD013',2,69.99,0.10),('OD014','ORD014','PROD014',4,34.99,0.00),
('OD015','ORD015','PROD015',5,9.99,0.00),('OD016','ORD016','PROD016',1,79.99,0.00),
('OD017','ORD017','PROD017',2,39.99,0.05),('OD018','ORD018','PROD018',1,54.99,0.00),
('OD019','ORD019','PROD019',3,14.99,0.10),('OD020','ORD020','PROD020',1,119.99,0.00),
('OD021','ORD021','PROD021',1,149.99,0.00),('OD022','ORD022','PROD022',1,59.99,0.00),
('OD023','ORD023','PROD023',1,79.99,0.00),('OD024','ORD024','PROD024',2,24.99,0.05),
('OD025','ORD025','PROD025',1,94.99,0.00),('OD026','ORD026','PROD026',1,139.99,0.10),
('OD027','ORD027','PROD027',1,229.99,0.00),('OD028','ORD028','PROD028',3,19.99,0.00),
('OD029','ORD029','PROD029',2,22.49,0.00),('OD030','ORD030','PROD030',4,11.99,0.00),
('OD031','ORD031','PROD032',1,109.99,0.00),('OD032','ORD032','PROD034',2,44.99,0.10),
('OD033','ORD033','PROD033',1,139.99,0.00),('OD034','ORD034','PROD035',3,24.99,0.05),
('OD035','ORD035','PROD036',2,59.99,0.00),('OD036','ORD036','PROD037',1,49.99,0.00),
('OD037','ORD037','PROD038',1,17.99,0.00),('OD038','ORD038','PROD039',2,12.99,0.00),
('OD039','ORD039','PROD040',3,14.99,0.00),('OD040','ORD040','PROD001',2,49.99,0.00),
('OD041','ORD041','PROD014',2,34.99,0.00),('OD042','ORD042','PROD016',1,79.99,0.00),
('OD043','ORD043','PROD005',1,89.99,0.00),('OD044','ORD044','PROD003',2,24.99,0.10),
('OD045','ORD045','PROD019',1,14.99,0.00),('OD046','ORD046','PROD006',1,299.99,0.00),
('OD047','ORD047','PROD022',1,59.99,0.00),('OD048','ORD048','PROD028',2,19.99,0.00),
('OD049','ORD049','PROD009',2,12.49,0.00),('OD050','ORD050','PROD030',1,11.99,0.00),
('OD051','ORD031','PROD012',1,129.99,0.05),('OD052','ORD033','PROD018',1,54.99,0.00),
('OD053','ORD035','PROD020',2,119.99,0.00),('OD054','ORD036','PROD011',1,14.99,0.00),
('OD055','ORD038','PROD014',2,34.99,0.00),('OD056','ORD040','PROD013',1,69.99,0.00),
('OD057','ORD042','PROD017',1,39.99,0.00),('OD058','ORD045','PROD002',3,15.99,0.00),
('OD059','ORD047','PROD007',1,199.99,0.10),('OD060','ORD049','PROD031',1,84.99,0.00);



-- 8. SiteVisits (Updated to use DATE)
INSERT INTO SiteVisits (visit_id, product_id, visit_timestamp) VALUES
('VIS001','PROD014','2025-04-25'),('VIS002','PROD002','2025-04-20'),
('VIS003','PROD006','2025-04-22'),('VIS004','PROD010','2025-04-23'),
('VIS005','PROD001','2025-04-20'),('VIS006','PROD003','2025-04-20'),
('VIS007','PROD005','2025-04-21'),('VIS008','PROD008','2025-04-23'),
('VIS009','PROD012','2025-04-24'),('VIS010','PROD018','2025-04-26'),
('VIS011','PROD007','2025-04-22'),('VIS012','PROD011','2025-04-24'),
('VIS013','PROD015','2025-04-25'),('VIS014','PROD009','2025-04-23'),
('VIS015','PROD016','2025-04-26'),('VIS016','PROD004','2025-04-21'),
('VIS017','PROD013','2025-04-24'),('VIS018','PROD021','2025-04-28'),
('VIS019','PROD020','2025-04-27'),('VIS020','PROD019','2025-04-27'),
('VIS021','PROD024','2025-04-29'),('VIS022','PROD017','2025-04-26'),
('VIS023','PROD028','2025-04-30'),('VIS024','PROD026','2025-04-30'),
('VIS025','PROD030','2025-04-30'),('VIS026','PROD022','2025-04-28'),
('VIS027','PROD023','2025-04-29'),('VIS028','PROD027','2025-04-30'),
('VIS029','PROD025','2025-04-29'),('VIS030','PROD029','2025-04-30'),
('VIS031','PROD001','2025-04-21'),('VIS032','PROD005','2025-04-22'),
('VIS033','PROD003','2025-04-23'),('VIS034','PROD006','2025-04-24'),
('VIS035','PROD010','2025-04-25'),('VIS036','PROD015','2025-04-26'),
('VIS037','PROD020','2025-04-27'),('VIS038','PROD008','2025-04-28'),
('VIS039','PROD012','2025-04-29'),('VIS040','PROD030','2025-04-30'),
('VIS041','PROD004','2025-04-23'),('VIS042','PROD018','2025-04-24'),
('VIS043','PROD014','2025-04-26'),('VIS044','PROD017','2025-04-27'),
('VIS045','PROD022','2025-04-28'),('VIS046','PROD011','2025-04-29'),
('VIS047','PROD007','2025-04-30'),('VIS048','PROD021','2025-04-30'),
('VIS049','PROD016','2025-04-29'),('VIS050','PROD002','2025-04-28'),
('VIS051','PROD013','2025-04-27'),('VIS052','PROD019','2025-04-26'),
('VIS053','PROD009','2025-04-25'),('VIS054','PROD023','2025-04-24'),
('VIS055','PROD028','2025-04-23'),('VIS056','PROD024','2025-04-22'),
('VIS057','PROD027','2025-04-21'),('VIS058','PROD026','2025-04-20'),
('VIS059','PROD025','2025-04-20'),('VIS060','PROD029','2025-04-20');


-- 9. Warehouses (3 entries)
INSERT INTO Warehouses (warehouse_id, warehouse_name, location) VALUES
('WH001','Atlanta Central','Atlanta, GA'),
('WH002','Dallas Depot','Dallas, TX'),
('WH003','San Jose Stockyard','San Jose, CA');

-- 10. WarehouseManagers (3 entries)
INSERT INTO WarehouseManagers (manager_id, first_name, last_name, age, address, city, state, pincode, mobile_number, email, warehouse_id) VALUES
('WM001', 'Carol', 'Danvers', 40, '123 Shield Road', 'New York', 'NY', '10001', '555-1234', 'carol.danvers@example.com', 'WH001'),
('WM002', 'Tony', 'Stark', 45, '456 Stark Tower', 'Los Angeles', 'CA', '90001', '555-5678', 'tony.stark@example.com', 'WH002'),
('WM003', 'Bruce', 'Wayne', 50, '1001 Wayne Manor', 'Gotham', 'NY', '10010', '555-8765', 'bruce.wayne@example.com', 'WH003');


-- 11. Inventory (30 entries)
INSERT INTO Inventory (inventory_id, product_id, warehouse_id, stock_quantity) VALUES
('INV001','PROD018','WH002',100),('INV002','PROD007','WH003',60),
('INV003','PROD024','WH001',95),('INV004','PROD001','WH002',50),
('INV005','PROD029','WH001',150),('INV006','PROD014','WH003',70),
('INV007','PROD004','WH002',75),('INV008','PROD027','WH002',40),
('INV009','PROD006','WH001',25),('INV010','PROD025','WH003',50),
('INV011','PROD003','WH003',65),('INV012','PROD009','WH002',200),
('INV013','PROD005','WH001',30),('INV014','PROD015','WH001',90),
('INV015','PROD017','WH003',110),('INV016','PROD019','WH003',65),
('INV017','PROD002','WH001',190),('INV018','PROD021','WH001',35),
('INV019','PROD011','WH001',110),('INV020','PROD026','WH001',45),
('INV021','PROD020','WH003',55),('INV022','PROD012','WH002',45),
('INV023','PROD030','WH002',135),('INV024','PROD010','WH003',160),
('INV025','PROD008','WH001',50),('INV026','PROD016','WH001',95),
('INV027','PROD013','WH002',30),('INV028','PROD028','WH003',60),
('INV029','PROD023','WH003',75),('INV030','PROD022','WH003',90),
('INV031','PROD001','WH003',60),('INV032','PROD005','WH003',20),
('INV033','PROD010','WH001',120),('INV034','PROD017','WH002',100),
('INV035','PROD014','WH002',85),('INV036','PROD006','WH003',50),
('INV037','PROD009','WH001',170),('INV038','PROD020','WH002',40),
('INV039','PROD027','WH001',30),('INV040','PROD030','WH001',90);


-- 12. Returns (linked to OrderDetails, 10 returned items)
-- Updated to match Returns schema
INSERT INTO Returns (return_id, order_detail_id, return_date, reason) VALUES
('RET001', 'OD002', '2025-04-25', 'Not satisfied with the product'),         
('RET002', 'OD004', '2025-04-26', 'Product damaged during delivery'),        
('RET003', 'OD007', '2025-04-28', 'Color not as expected'),                 
('RET004', 'OD018', '2025-04-28', 'Price too high'),                         
('RET005', 'OD021', '2025-04-29', 'Defective product');                      




-- 13. Inserting data into Delivery_Personnel
INSERT INTO Delivery_Personnel (personnel_id, first_name, last_name, age, address, city, state, pincode, mobile_number, email, contact_info) VALUES
('DP001', 'John', 'Doe', 30, '123 Oak Street', 'New York', 'NY', '10001', '555-1234', 'john.doe@delivery.com', 'john.doe@delivery.com, 555-1234'),
('DP002', 'Jane', 'Smith', 28, '456 Maple Avenue', 'Los Angeles', 'CA', '90001', '555-5678', 'jane.smith@delivery.com', 'jane.smith@delivery.com, 555-5678'),
('DP003', 'Mike', 'Johnson', 35, '789 Birch Road', 'Chicago', 'IL', '60601', '555-9101', 'mike.johnson@delivery.com', 'mike.johnson@delivery.com, 555-9101'),
('DP004', 'Emily', 'Davis', 40, '101 Pine Lane', 'Houston', 'TX', '77001', '555-1122', 'emily.davis@delivery.com', 'emily.davis@delivery.com, 555-1122'),
('DP005', 'David', 'Lee', 32, '202 Cedar Drive', 'Phoenix', 'AZ', '85001', '555-2233', 'david.lee@delivery.com', 'david.lee@delivery.com, 555-2233'),
('DP006', 'Sarah', 'Brown', 29, '303 Elm Blvd', 'Philadelphia', 'PA', '19101', '555-3344', 'sarah.brown@delivery.com', 'sarah.brown@delivery.com, 555-3344'),
('DP007', 'Chris', 'Wilson', 33, '404 Redwood Place', 'San Antonio', 'TX', '78201', '555-4455', 'chris.wilson@delivery.com', 'chris.wilson@delivery.com, 555-4455'),
('DP008', 'Patricia', 'Miller', 36, '505 Fir Street', 'Dallas', 'TX', '75201', '555-5566', 'patricia.miller@delivery.com', 'patricia.miller@delivery.com, 555-5566'),
('DP009', 'Robert', 'Taylor', 38, '606 Palm Way', 'San Jose', 'CA', '95101', '555-6677', 'robert.taylor@delivery.com', 'robert.taylor@delivery.com, 555-6677'),
('DP010', 'Laura', 'Martinez', 30, '707 Ash Avenue', 'Miami', 'FL', '33101', '555-7788', 'laura.martinez@delivery.com', 'laura.martinez@delivery.com, 555-7788');

 
-- 14. Inserting data into ShipmentTracking without carrier_name and using DATE
INSERT INTO Delivery_Tracking (shipment_id, order_id, status, shipped_date, estd_delivery_date, delivery_date, personnel_id) VALUES
('SHIP001', 'ORD001', 'Delivered', '2025-04-23', '2025-04-25', '2025-04-25', 'DP001'),
('SHIP002', 'ORD002', 'Delivered', '2025-04-23', '2025-04-25', '2025-04-24', 'DP002'),
('SHIP003', 'ORD003', 'Delivered', '2025-04-24', '2025-04-26', '2025-04-27', 'DP003'),
('SHIP004', 'ORD004', 'Delivered', '2025-04-25', '2025-04-27', '2025-04-27', 'DP004'),
('SHIP005', 'ORD005', 'In Transit', '2025-04-25', '2025-04-27', NULL, 'DP005'),
('SHIP006', 'ORD006', 'Delivered', '2025-04-26', '2025-04-28', '2025-04-29', 'DP006'),
('SHIP007', 'ORD007', 'Delivered', '2025-04-26', '2025-04-28', '2025-04-28', 'DP007'),
('SHIP008', 'ORD008', 'In Transit', '2025-04-27', '2025-04-29', NULL, 'DP008'),
('SHIP009', 'ORD009', 'Delivered', '2025-04-27', '2025-04-29', '2025-04-29', 'DP009'),
('SHIP010', 'ORD010', 'Pending', NULL, NULL, NULL, 'DP010'),
('SHIP011', 'ORD011', 'Delivered', '2025-04-28', '2025-04-30', '2025-04-30', 'DP001'),
('SHIP012', 'ORD012', 'Delivered', '2025-04-29', '2025-05-01', '2025-05-01', 'DP002'),
('SHIP013', 'ORD013', 'In Transit', '2025-04-29', '2025-05-01', NULL, 'DP003'),
('SHIP014', 'ORD014', 'Delivered', '2025-04-30', '2025-05-02', '2025-05-02', 'DP004'),
('SHIP015', 'ORD015', 'Pending', NULL, NULL, NULL, 'DP005'),
('SHIP016', 'ORD016', 'In Transit', '2025-04-30', '2025-05-02', NULL, 'DP006'),
('SHIP017', 'ORD017', 'Delivered', '2025-04-23', '2025-04-25', '2025-04-25', 'DP007'),
('SHIP018', 'ORD018', 'Delivered', '2025-04-24', '2025-04-26', '2025-04-27', 'DP008'),
('SHIP019', 'ORD019', 'Delivered', '2025-04-25', '2025-04-27', '2025-04-27', 'DP009'),
('SHIP020', 'ORD020', 'Delivered', '2025-04-26', '2025-04-28', '2025-04-30', 'DP010'),
('SHIP021', 'ORD021', 'Delivered', '2025-04-27', '2025-04-29', '2025-04-29', 'DP001'),
('SHIP022', 'ORD022', 'Delivered', '2025-04-28', '2025-04-30', '2025-04-30', 'DP002'),
('SHIP023', 'ORD023', 'In Transit', '2025-04-29', '2025-05-01', NULL, 'DP003'),
('SHIP024', 'ORD024', 'Pending', NULL, NULL, NULL, 'DP004'),
('SHIP025', 'ORD025', 'Pending', NULL, NULL, NULL, 'DP005'),
('SHIP026', 'ORD026', 'Processing', NULL, NULL, NULL, 'DP006'),
('SHIP027', 'ORD027', 'Processing', NULL, NULL, NULL, 'DP007'),
('SHIP028', 'ORD028', 'Processing', NULL, NULL, NULL, 'DP008'),
('SHIP029', 'ORD029', 'Processing', NULL, NULL, NULL, 'DP009'),
('SHIP030', 'ORD030', 'Processing', NULL, NULL, NULL, 'DP010'),
('SHIP031', 'ORD031', 'Delivered', '2025-05-01', '2025-05-03', '2025-05-03', 'DP001'),
('SHIP032', 'ORD032', 'Delivered', '2025-05-01', '2025-05-03', '2025-05-05', 'DP002'),
('SHIP033', 'ORD033', 'Delivered', '2025-05-02', '2025-05-04', '2025-05-04', 'DP003'),
('SHIP034', 'ORD034', 'In Transit', '2025-05-03', '2025-05-05', NULL, 'DP004'),
('SHIP035', 'ORD035', 'Pending', NULL, NULL, NULL, 'DP005'),
('SHIP036', 'ORD036', 'Delivered', '2025-05-03', '2025-05-05', '2025-05-05', 'DP006'),
('SHIP037', 'ORD037', 'Processing', NULL, NULL, NULL, 'DP007'),
('SHIP038', 'ORD038', 'Delivered', '2025-05-02', '2025-05-04', '2025-05-04', 'DP008'),
('SHIP039', 'ORD039', 'Delivered', '2025-05-01', '2025-05-03', '2025-05-03', 'DP009'),
('SHIP040', 'ORD040', 'In Transit', '2025-05-03', '2025-05-05', NULL, 'DP010');











