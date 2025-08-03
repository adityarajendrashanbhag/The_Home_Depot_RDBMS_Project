-- Trigger 2 Implementation
SELECT * FROM Delivery_Tracking;

INSERT INTO Delivery_Tracking (shipment_id, order_id, status, shipped_date, estd_delivery_date, delivery_date, personnel_id) VALUES
('SHIP041', 'ORD041', 'In Transit', '2025-04-24', NULL, NULL, 'DP002');
INSERT INTO Delivery_Tracking (shipment_id, order_id, status, shipped_date, estd_delivery_date, delivery_date, personnel_id) VALUES
('SHIP043', 'ORD043', 'In Transit', '2025-04-25', NULL, NULL, 'DP003');