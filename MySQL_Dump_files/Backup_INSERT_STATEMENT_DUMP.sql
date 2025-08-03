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
('PROD001','Cordless Drill','CAT001'),('PROD002','LED Bulb Pack','CAT002'),
('PROD003','Pipe Wrench','CAT003'),('PROD004','Wall Paint','CAT004'),
('PROD005','Vinyl Flooring Roll','CAT005'),('PROD006','Lawn Mower','CAT006'),
('PROD007','Kitchen Sink','CAT007'),('PROD008','Bathroom Mirror','CAT008'),
('PROD009','Electrical Wire','CAT009'),('PROD010','Cement Bag','CAT010'),
('PROD011','Hammer','CAT011'),('PROD012','Microwave Oven','CAT012'),
('PROD013','Portable Heater','CAT013'),('PROD014','Curtains','CAT014'),
('PROD015','Storage Bins','CAT015'),('PROD016','Angle Grinder','CAT001'),
('PROD017','Ceiling Light','CAT002'),('PROD018','Faucet Set','CAT003'),
('PROD019','Paint Roller','CAT004'),('PROD020','Garage Tiles','CAT005'),
('PROD021','Chainsaw','CAT001'),('PROD022','Pendant Lamp','CAT002'),
('PROD023','Shower Set','CAT003'),('PROD024','Wood Primer','CAT004'),
('PROD025','Laminate Planks','CAT005'),('PROD026','Leaf Blower','CAT006'),
('PROD027','Stove Top','CAT007'),('PROD028','Towel Rack','CAT008'),
('PROD029','Fuse Box','CAT009'),('PROD030','Drywall Sheet','CAT010');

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
('PROD029','VEND009'),('PROD030','VEND010');

-- 5. Customers (10 entries)
INSERT INTO Customers (customer_id, customer_name, email) VALUES
('CUST001','Alice Smith','alice@example.com'),('CUST002','Bob Johnson','bob@example.com'),
('CUST003','Chloe Davis','chloe@example.com'),('CUST004','Daniel Ray','daniel@example.com'),
('CUST005','Ella Greene','ella@example.com'),('CUST006','Frank Ford','frank@example.com'),
('CUST007','Grace Miles','grace@example.com'),('CUST008','Hank Lee','hank@example.com'),
('CUST009','Isla Wong','isla@example.com'),('CUST010','Jake Carter','jake@example.com');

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
('ORD029','CUST010','2025-04-25'),('ORD030','CUST009','2025-04-26');

-- 7. OrderDetails (30 entries)
INSERT INTO OrderDetails (order_detail_id, order_id, product_id, quantity, unit_price, discount) VALUES
('OD001','ORD001','PROD001',2,49.99,0.00),('OD002','ORD002','PROD005',1,89.99,0.10),
('OD003','ORD003','PROD002',3,15.99,0.00),('OD004','ORD004','PROD003',1,24.99,0.05),
('OD005','ORD005','PROD004',2,19.99,0.00),('OD006','ORD006','PROD006',1,299.99,0.00),
('OD007','ORD007','PROD007',1,199.99,0.15),('OD008','ORD008','PROD008',2,89.99,0.00),
('OD009','ORD009','PROD009',3,12.49,0.00),('OD010','ORD010','PROD010',5,7.99,0.05),
('OD011','ORD011','PROD011',1,14.99,0.00),('OD012','ORD012','PROD012',1,129.99,0.00),
('OD013','ORD013','PROD013',2,69.99,0.10),('OD014','ORD014','PROD014',4,34.99,0.00),
('OD015','ORD015','PROD015',5,9.99,0.00),('OD016','ORD016','PROD016',1,79.99,0.00),
('OD017','ORD017','PROD017',2,39.99,0.05),('OD018','ORD018','PROD018',1,54.99,0.00),
('OD019','ORD019','PROD019',3,14.99,0.10),('OD020','ORD020','PROD020',1,119.99,0.00),
('OD021','ORD021','PROD021',1,149.99,0.00),('OD022','ORD022','PROD022',1,59.99,0.00),
('OD023','ORD023','PROD023',1,79.99,0.00),('OD024','ORD024','PROD024',2,24.99,0.05),
('OD025','ORD025','PROD025',1,94.99,0.00),('OD026','ORD026','PROD026',1,139.99,0.10),
('OD027','ORD027','PROD027',1,229.99,0.00),('OD028','ORD028','PROD028',3,19.99,0.00),
('OD029','ORD029','PROD029',2,22.49,0.00),('OD030','ORD030','PROD030',4,11.99,0.00);


-- 8. SiteVisits (Updated to use DATE)
INSERT INTO SiteVisits (visit_id, product_id, visit_timestamp) VALUES
('VIS001','PROD001','2025-04-20'),('VIS002','PROD002','2025-04-20'),
('VIS003','PROD003','2025-04-20'),('VIS004','PROD004','2025-04-21'),
('VIS005','PROD005','2025-04-21'),('VIS006','PROD006','2025-04-22'),
('VIS007','PROD007','2025-04-22'),('VIS008','PROD008','2025-04-23'),
('VIS009','PROD009','2025-04-23'),('VIS010','PROD010','2025-04-23'),
('VIS011','PROD011','2025-04-24'),('VIS012','PROD012','2025-04-24'),
('VIS013','PROD013','2025-04-24'),('VIS014','PROD014','2025-04-25'),
('VIS015','PROD015','2025-04-25'),('VIS016','PROD016','2025-04-26'),
('VIS017','PROD017','2025-04-26'),('VIS018','PROD018','2025-04-26'),
('VIS019','PROD019','2025-04-27'),('VIS020','PROD020','2025-04-27'),
('VIS021','PROD021','2025-04-28'),('VIS022','PROD022','2025-04-28'),
('VIS023','PROD023','2025-04-29'),('VIS024','PROD024','2025-04-29'),
('VIS025','PROD025','2025-04-29'),('VIS026','PROD026','2025-04-30'),
('VIS027','PROD027','2025-04-30'),('VIS028','PROD028','2025-04-30'),
('VIS029','PROD029','2025-04-30'),('VIS030','PROD030','2025-04-30');

-- 9. Warehouses (3 entries)
INSERT INTO Warehouses (warehouse_id, warehouse_name, location) VALUES
('WH001','Atlanta Central','Atlanta, GA'),
('WH002','Dallas Depot','Dallas, TX'),
('WH003','San Jose Stockyard','San Jose, CA');

-- 10. WarehouseManagers (3 entries)
INSERT INTO WarehouseManagers (manager_id, manager_name, warehouse_id) VALUES
('WM001','Carol Danvers','WH001'),
('WM002','Tony Stark','WH002'),
('WM003','Bruce Wayne','WH003');

-- 11. Inventory (30 entries)
INSERT INTO Inventory (inventory_id, product_id, warehouse_id, stock_quantity) VALUES
('INV001','PROD001','WH001',85),('INV002','PROD002','WH001',190),
('INV003','PROD003','WH001',120),('INV004','PROD004','WH002',75),
('INV005','PROD005','WH002',40),('INV006','PROD006','WH003',30),
('INV007','PROD007','WH003',60),('INV008','PROD008','WH001',50),
('INV009','PROD009','WH002',200),('INV010','PROD010','WH003',160),
('INV011','PROD011','WH001',110),('INV012','PROD012','WH002',45),
('INV013','PROD013','WH003',35),('INV014','PROD014','WH001',95),
('INV015','PROD015','WH002',80),('INV016','PROD016','WH003',70),
('INV017','PROD017','WH001',130),('INV018','PROD018','WH002',100),
('INV019','PROD019','WH003',65),('INV020','PROD020','WH001',55),
('INV021','PROD021','WH002',25),('INV022','PROD022','WH003',90),
('INV023','PROD023','WH001',85),('INV024','PROD024','WH002',75),
('INV025','PROD025','WH003',50),('INV026','PROD026','WH001',45),
('INV027','PROD027','WH002',40),('INV028','PROD028','WH003',60),
('INV029','PROD029','WH001',150),('INV030','PROD030','WH002',135);

-- 12. Returns (linked to OrderDetails, 10 returned items)
-- Updated to match Returns schema
INSERT INTO Returns (return_id, order_detail_id, return_date, reason) VALUES
('RET001', 'OD001', '2025-04-24', 'Defective product'),
('RET002', 'OD002', '2025-04-25', 'Not satisfied with the product'),
('RET003', 'OD003', '2025-04-24', 'Wrong item delivered'),
('RET004', 'OD004', '2025-04-26', 'Product damaged during delivery'),
('RET005', 'OD005', '2025-04-27', 'Better price available elsewhere'),
('RET006', 'OD006', '2025-04-26', 'Size mismatch'),
('RET007', 'OD007', '2025-04-28', 'Color not as expected'),
('RET008', 'OD008', '2025-04-27', 'Changed mind'),
('RET009', 'OD009', '2025-04-29', 'Order delivered late'),
('RET010', 'OD010', '2025-04-30', 'Product not as described'),
('RET011', 'OD011', '2025-04-29', 'Defective item'),
('RET012', 'OD012', '2025-04-30', 'Does not fit my requirements'),
('RET013', 'OD013', '2025-04-29', 'Better alternatives available'),
('RET014', 'OD014', '2025-04-29', 'Product missing accessories'),
('RET015', 'OD015', '2025-04-30', 'Product is of poor quality'),
('RET016', 'OD016', '2025-04-30', 'Changed mind'),
('RET017', 'OD017', '2025-04-28', 'Not satisfied with the product'),
('RET018', 'OD018', '2025-04-28', 'Price too high'),
('RET019', 'OD019', '2025-04-27', 'Product delivered incorrectly'),
('RET020', 'OD020', '2025-04-29', 'Color mismatch'),
('RET021', 'OD021', '2025-04-29', 'Defective product'),
('RET022', 'OD022', '2025-04-30', 'Out of stock'),
('RET023', 'OD023', '2025-04-28', 'Not what I ordered'),
('RET024', 'OD024', '2025-04-30', 'Poor condition'),
('RET025', 'OD025', '2025-04-29', 'Item not as expected'),
('RET026', 'OD026', '2025-04-30', 'Defective'),
('RET027', 'OD027', '2025-04-30', 'Product incompatible with setup'),
('RET028', 'OD028', '2025-04-29', 'Wrong item'),
('RET029', 'OD029', '2025-04-29', 'Not fit for use'),
('RET030', 'OD030', '2025-04-30', 'Shipping delay');


-- 13. Inserting data into Delivery_Personnel
INSERT INTO Delivery_Personnel (personnel_id, personnel_name, contact_info) VALUES
('DP001', 'John Doe', 'john.doe@delivery.com, 555-1234'),
('DP002', 'Jane Smith', 'jane.smith@delivery.com, 555-5678'),
('DP003', 'Mike Johnson', 'mike.johnson@delivery.com, 555-9101'),
('DP004', 'Emily Davis', 'emily.davis@delivery.com, 555-1122'),
('DP005', 'David Lee', 'david.lee@delivery.com, 555-2233'),
('DP006', 'Sarah Brown', 'sarah.brown@delivery.com, 555-3344'),
('DP007', 'Chris Wilson', 'chris.wilson@delivery.com, 555-4455'),
('DP008', 'Patricia Miller', 'patricia.miller@delivery.com, 555-5566'),
('DP009', 'Robert Taylor', 'robert.taylor@delivery.com, 555-6677'),
('DP010', 'Laura Martinez', 'laura.martinez@delivery.com, 555-7788');
 
-- 14. Inserting data into ShipmentTracking without carrier_name and using DATE
INSERT INTO Delivery_Tracking (shipment_id, order_id, status, shipped_date, delivery_date, personnel_id) VALUES
('SHIP001', 'ORD001', 'Delivered', '2025-04-23', '2025-04-25', 'DP001'),
('SHIP002', 'ORD002', 'Delivered', '2025-04-23', '2025-04-24', 'DP002'),
('SHIP003', 'ORD003', 'Delivered', '2025-04-24', '2025-04-26', 'DP003'),
('SHIP004', 'ORD004', 'Delivered', '2025-04-25', '2025-04-27', 'DP004'),
('SHIP005', 'ORD005', 'In Transit', '2025-04-25', NULL, 'DP005'),
('SHIP006', 'ORD006', 'Delivered', '2025-04-26', '2025-04-29', 'DP006'),
('SHIP007', 'ORD007', 'Delivered', '2025-04-26', '2025-04-28', 'DP007'),
('SHIP008', 'ORD008', 'In Transit', '2025-04-27', NULL, 'DP008'),
('SHIP009', 'ORD009', 'Delivered', '2025-04-27', '2025-04-29', 'DP009'),
('SHIP010', 'ORD010', 'Pending', NULL, NULL, 'DP010'),
('SHIP011', 'ORD011', 'Delivered', '2025-04-28', '2025-04-30', 'DP001'),
('SHIP012', 'ORD012', 'Delivered', '2025-04-29', '2025-05-01', 'DP002'),
('SHIP013', 'ORD013', 'In Transit', '2025-04-29', NULL, 'DP003'),
('SHIP014', 'ORD014', 'Delivered', '2025-04-30', '2025-05-02', 'DP004'),
('SHIP015', 'ORD015', 'Pending', NULL, NULL, 'DP005'),
('SHIP016', 'ORD016', 'In Transit', '2025-04-30', NULL, 'DP006'),
('SHIP017', 'ORD017', 'Delivered', '2025-04-23', '2025-04-25', 'DP007'),
('SHIP018', 'ORD018', 'Delivered', '2025-04-24', '2025-04-26', 'DP008'),
('SHIP019', 'ORD019', 'Delivered', '2025-04-25', '2025-04-27', 'DP009'),
('SHIP020', 'ORD020', 'Delivered', '2025-04-26', '2025-04-28', 'DP010'),
('SHIP021', 'ORD021', 'Delivered', '2025-04-27', '2025-04-29', 'DP001'),
('SHIP022', 'ORD022', 'Delivered', '2025-04-28', '2025-04-30', 'DP002'),
('SHIP023', 'ORD023', 'In Transit', '2025-04-29', NULL, 'DP003'),
('SHIP024', 'ORD024', 'Pending', NULL, NULL, 'DP004'),
('SHIP025', 'ORD025', 'Pending', NULL, NULL, 'DP005'),
('SHIP026', 'ORD026', 'Processing', NULL, NULL, 'DP006'),
('SHIP027', 'ORD027', 'Processing', NULL, NULL, 'DP007'),
('SHIP028', 'ORD028', 'Processing', NULL, NULL, 'DP008'),
('SHIP029', 'ORD029', 'Processing', NULL, NULL, 'DP009'),
('SHIP030', 'ORD030', 'Processing', NULL, NULL, 'DP010');








