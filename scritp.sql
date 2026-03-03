create database MegaStoreGlobal;
use MegaStoreGlobal;
-- create tables
CREATE TABLE suppliers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) NOT NULL
);

CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    address TEXT NOT NULL,
    phone VARCHAR(20)
);

CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    category VARCHAR(100) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    supplier_id INT,
    FOREIGN KEY (supplier_id) REFERENCES suppliers(id)
);

CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    transaction_id VARCHAR(100) NOT NULL,
    date DATE NOT NULL,
    customer_id INT,
    product_id INT,
    quantity INT NOT NULL,
    unit_price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);
--seed data
INSERT INTO suppliers (name, email) VALUES
  ('TechDistro SAS', 'ventas@techdistro.com'),
  ('Accesorios Total', 'contacto@accesoriostotal.com'),
  ('MueblesYa', 'info@mueblesya.com'),
  ('GamerZone', 'sales@gamerzone.co'),
  ('IluminaTodo', 'ventas@iluminatodo.co'),
  ('SoundWave Ltd', 'contact@soundwave.com'),
  ('Cables & Conectores', 'info@cablesconectores.com'),
  ('Oficina Digital', 'sales@oficinadigital.com'),
  ('Papeleria Mundial', 'pedidos@papeleriamundial.com'),
  ('ElectroHogar', 'ventas@electrohogar.com');


INSERT INTO customers (name, email, address, phone) VALUES
  ('Juan Perez', 'juan.perez@mail.com', 'Calle 123 #45-67 Bogota', '3001234567'),
  ('Maria Rodriguez', 'maria.rod@gmail.com', 'Cra 80 #10-20 Medellin', '3109876543'),
  ('Carlos Gomez', 'carlos.g@hotmail.com', 'Av Siempre Viva 123 Cali', '3205551234'),
  ('Ana Torres', 'ana.torres@outlook.com', 'Diag 50 #20-10 Barranquilla', '3004445566'),
  ('Pedro Martinez', 'pedro.martinez@yahoo.com', 'Calle 100 #15-20 Bogota', '3151112233'),
  ('Luisa Fernandez', 'luisa.fer@gmail.com', 'Tv 4 #5-12 Bucaramanga', '3169998877'),
  ('Jorge Ramirez', 'jorge.r@empresa.com', 'Cra 7 #72-10 Bogota', '3112223344'),
  ('Sofia Vergara', 'sofia.v@cine.com', 'Calle 10 #10-10 Cartagena', '3007776655'),
  ('Miguel Angel', 'miguel.angel@art.com', 'Av El Poblado 45 Medellin', '3123334455'),
  ('Elena Nito', 'elena.nito@broma.com', 'Calle Falsa 123 Pereira', '3185550000'),
  ('Laura Pausini', 'laura.p@musica.com', 'Via Roma 1 Italia (Bogota)', '3001112222'),
  ('Andres Cepeda', 'andres.c@musica.com', 'Calle 85 #11-20 Bogota', '3105558888'),
  ('Camila Cabello', 'camila.c@havana.com', 'Calle 50 #50-50 Miami (Medellin)', '3009990000');


INSERT INTO products (sku, name, category, price, supplier_id) VALUES
  ('LPT-HP-001', 'Laptop HP Pavilion 15', 'Electronics', 3500000, 1),
  ('MSE-LOG-001', 'Mouse Logitech G203', 'Accessories', 120000, 2),
  ('USB-KIN-64', 'USB Kingston 64GB', 'Accessories', 45000, 2),
  ('CHR-ERG-005', 'Silla Ergonomica Office', 'Home', 450000, 3),
  ('MON-SAM-24', 'Monitor Samsung 24', 'Electronics', 600000, 1),
  ('KBD-MEC-002', 'Teclado Mecanico Redragon', 'Accessories', 250000, 4),
  ('DSK-STD-100', 'Escritorio Estandar Blanco', 'Home', 320000, 3),
  ('LMP-LED-001', 'Lampara LED Escritorio', 'Home', 80000, 5),
  ('HDP-SNY-005', 'Audifonos Sony WH-1000', 'Accessories', 1200000, 6),
  ('TAB-APP-009', 'iPad Air 64GB', 'Electronics', 2800000, 1),
  ('CS-TAB-009', 'Funda iPad Air', 'Accessories', 90000, 2),
  ('MON-LG-27', 'Monitor LG 27 UltraGear', 'Electronics', 1100000, 1),
  ('CBL-HDMI-003', 'Cable HDMI 2.0 3m', 'Accessories', 35000, 7),
  ('SF-LIV-002', 'Sofa Cama Gris', 'Home', 1500000, 3),
  ('PRT-EPS-004', 'Impresora Epson EcoTank', 'Electronics', 950000, 8),
  ('PPR-RSM-500', 'Resma Papel Carta 500', 'Stationery', 25000, 9),
  ('SPK-JBL-005', 'Parlante JBL Flip 6', 'Electronics', 550000, 6),
  ('CFT-OST-001', 'Cafetera Oster 12 Tazas', 'Kitchen', 180000, 10),
  ('BTR-IMU-002', 'Batidora Inmersion', 'Kitchen', 120000, 10),
  ('MIC-SHR-058', 'Microfono Shure SM58', 'Electronics', 450000, 6),
  ('MKR-SHR-012', 'Marcadores Sharpie x12', 'Stationery', 35000, 9);


INSERT INTO orders (transaction_id, date, customer_id, product_id, quantity, unit_price) VALUES
  ('TXN-1001', '2024-01-15', 1, 1, 1, 3500000),
  ('TXN-1001', '2024-01-15', 1, 2, 2, 120000),
  ('TXN-1001', '2024-01-15', 1, 3, 1, 45000),
  ('TXN-1002', '2024-01-15', 2, 4, 1, 450000),
  ('TXN-1003', '2024-01-16', 3, 5, 2, 600000),
  ('TXN-1003', '2024-01-16', 3, 6, 1, 250000),
  ('TXN-1004', '2024-01-16', 4, 7, 1, 320000),
  ('TXN-1004', '2024-01-16', 4, 8, 3, 80000),
  ('TXN-1005', '2024-01-17', 5, 1, 1, 3500000),
  ('TXN-1005', '2024-01-17', 5, 9, 1, 1200000),
  ('TXN-1006', '2024-01-18', 6, 2, 1, 120000),
  ('TXN-1006', '2024-01-18', 6, 10, 1, 2800000),
  ('TXN-1006', '2024-01-18', 6, 11, 1, 90000),
  ('TXN-1007', '2024-01-19', 7, 12, 2, 1100000),
  ('TXN-1007', '2024-01-19', 7, 13, 2, 35000),
  ('TXN-1008', '2024-01-20', 8, 14, 1, 1500000),
  ('TXN-1009', '2024-01-21', 1, 8, 2, 80000),
  ('TXN-1010', '2024-01-22', 9, 15, 1, 950000),
  ('TXN-1010', '2024-01-22', 9, 16, 5, 25000),
  ('TXN-1011', '2024-01-23', 10, 3, 10, 45000),
  ('TXN-1012', '2024-01-23', 3, 17, 1, 550000),
  ('TXN-1013', '2024-01-24', 4, 18, 1, 180000),
  ('TXN-1013', '2024-01-24', 4, 19, 1, 120000),
  ('TXN-1014', '2024-01-25', 2, 1, 1, 3500000),
  ('TXN-1014', '2024-01-25', 2, 2, 1, 120000),
  ('TXN-1014', '2024-01-25', 2, 9, 1, 1200000),
  ('TXN-1015', '2024-01-26', 5, 10, 2, 2800000),
  ('TXN-1016', '2024-01-27', 11, 4, 2, 450000),
  ('TXN-1017', '2024-01-28', 1, 16, 2, 25000),
  ('TXN-1018', '2024-01-29', 12, 20, 3, 450000),
  ('TXN-1019', '2024-01-30', 6, 18, 1, 180000),
  ('TXN-1020', '2024-01-31', 3, 6, 1, 250000),
  ('TXN-1020', '2024-01-31', 3, 2, 1, 120000),
  ('TXN-1021', '2024-02-01', 13, 17, 2, 550000),
  ('TXN-1022', '2024-02-02', 7, 1, 5, 3500000),
  ('TXN-1023', '2024-02-03', 8, 8, 4, 80000),
  ('TXN-1024', '2024-02-04', 9, 21, 2, 35000),
  ('TXN-1025', '2024-02-05', 10, 7, 1, 320000),
  ('TXN-1025', '2024-02-05', 10, 4, 1, 450000),
  ('TXN-1026', '2024-02-06', 1, 5, 1, 600000),
  ('TXN-1027', '2024-02-07', 2, 19, 1, 120000),
  ('TXN-1028', '2024-02-08', 5, 3, 2, 45000),
  ('TXN-1029', '2024-02-09', 6, 10, 1, 2800000),
  ('TXN-1030', '2024-02-10', 4, 16, 10, 25000),
  ('TXN-1031', '2024-02-11', 3, 9, 1, 1200000),
  ('TXN-1031', '2024-02-11', 3, 13, 1, 35000),
  ('TXN-1032', '2024-02-12', 7, 15, 3, 950000),
  ('TXN-1033', '2024-02-13', 8, 14, 1, 1500000),
  ('TXN-1033', '2024-02-13', 8, 8, 2, 80000),
  ('TXN-1034', '2024-02-14', 9, 1, 1, 3500000),
  ('TXN-1035', '2024-02-15', 10, 2, 5, 120000),
  ('TXN-1036', '2024-02-16', 1, 18, 1, 180000),
  ('TXN-1037', '2024-02-17', 2, 7, 1, 320000),
  ('TXN-1038', '2024-02-18', 5, 12, 1, 1100000),
  ('TXN-1039', '2024-02-19', 6, 6, 1, 250000),
  ('TXN-1039', '2024-02-19', 6, 2, 1, 120000),
  ('TXN-1040', '2024-02-20', 4, 17, 1, 550000),
  ('TXN-1041', '2024-02-21', 3, 19, 2, 120000),
  ('TXN-1042', '2024-02-22', 7, 21, 5, 35000),
  ('TXN-1043', '2024-02-23', 8, 10, 1, 2800000),
  ('TXN-1043', '2024-02-23', 8, 11, 1, 90000),
  ('TXN-1044', '2024-02-24', 9, 5, 3, 600000),
  ('TXN-1045', '2024-02-25', 10, 3, 1, 45000),
  ('TXN-1046', '2024-02-26', 1, 8, 1, 80000),
  ('TXN-1047', '2024-02-27', 2, 13, 3, 35000),
  ('TXN-1048', '2024-02-28', 5, 1, 1, 3500000),
  ('TXN-1049', '2024-03-01', 6, 14, 1, 1500000),
  ('TXN-1050', '2024-03-02', 4, 16, 2, 25000),
  ('TXN-1051', '2024-03-03', 3, 20, 1, 450000),
  ('TXN-1052', '2024-03-04', 7, 15, 1, 950000),
  ('TXN-1053', '2024-03-05', 8, 18, 2, 180000),
  ('TXN-1054', '2024-03-06', 9, 9, 1, 1200000),
  ('TXN-1055', '2024-03-07', 10, 4, 1, 450000),
  ('TXN-1056', '2024-03-08', 1, 10, 1, 2800000),
  ('TXN-1057', '2024-03-09', 2, 2, 1, 120000),
  ('TXN-1057', '2024-03-09', 2, 6, 1, 250000),
  ('TXN-1058', '2024-03-10', 5, 19, 1, 120000),
  ('TXN-1059', '2024-03-11', 6, 17, 1, 550000),
  ('TXN-1060', '2024-03-12', 4, 8, 1, 80000),
  ('TXN-1061', '2024-03-13', 3, 12, 1, 1100000),
  ('TXN-1062', '2024-03-14', 7, 3, 3, 45000),
  ('TXN-1063', '2024-03-15', 8, 21, 1, 35000),
  ('TXN-1064', '2024-03-16', 9, 1, 1, 3500000),
  ('TXN-1064', '2024-03-16', 9, 11, 1, 90000),
  ('TXN-1065', '2024-03-17', 10, 7, 1, 320000),
  ('TXN-1066', '2024-03-18', 1, 5, 1, 600000),
  ('TXN-1067', '2024-03-19', 2, 20, 1, 450000),
  ('TXN-1068', '2024-03-20', 5, 13, 1, 35000),
  ('TXN-1069', '2024-03-21', 6, 18, 1, 180000),
  ('TXN-1070', '2024-03-22', 4, 15, 1, 950000),
  ('TXN-1071', '2024-03-23', 3, 14, 1, 1500000),
  ('TXN-1072', '2024-03-24', 7, 10, 1, 2800000),
  ('TXN-1073', '2024-03-25', 8, 9, 1, 1200000),
  ('TXN-1074', '2024-03-26', 9, 1, 1, 3500000),
  ('TXN-1075', '2024-03-27', 10, 2, 2, 120000),
  ('TXN-1076', '2024-03-28', 1, 16, 1, 25000),
  ('TXN-1077', '2024-03-29', 2, 8, 1, 80000),
  ('TXN-1078', '2024-03-30', 5, 17, 1, 550000),
  ('TXN-1079', '2024-03-31', 6, 19, 1, 120000),
  ('TXN-1080', '2024-04-01', 4, 6, 1, 250000),
  ('TXN-1081', '2024-04-02', 3, 5, 1, 600000),
  ('TXN-1082', '2024-04-03', 7, 10, 2, 2800000),
  ('TXN-1083', '2024-04-04', 8, 4, 1, 450000);
	
  --queries
  -- total of products per supplier, total items sold and total inventory value
SELECT 
s.id AS supplier_id,s.name AS proveedor, s.email,
COUNT(DISTINCT p.id) AS total_productos_catalogo,
SUM(o.quantity) AS total_items_vendidos,
SUM(o.quantity * o.unit_price) AS valor_total_inventario
FROM suppliers s
JOIN products p  ON p.supplier_id = s.id
LEFT JOIN orders o ON o.product_id = p.id
GROUP BY s.id, s.name, s.email
ORDER BY total_items_vendidos DESC;

-- detailed order history for a specific customer 
SELECT 
c.name AS cliente, c.email, o.transaction_id, o.date AS fecha,
p.name AS producto, p.category AS categoria, o.quantity AS cantidad,
o.unit_price AS precio_unitario,(o.quantity * o.unit_price) AS subtotal
FROM orders o
JOIN customers c ON c.id = o.customer_id
JOIN products  p ON p.id = o.product_id
WHERE o.customer_id = 3
ORDER BY o.date ASC, o.transaction_id;
-- summary of transactions for a specific customer
SELECT 
c.name AS cliente,o.transaction_id,o.date AS fecha,
COUNT(o.id) AS productos_en_compra,SUM(o.quantity * o.unit_price) AS total_transaccion
FROM orders o
JOIN customers c ON c.id = o.customer_id
WHERE o.customer_id = 3
GROUP BY o.transaction_id, o.date, c.name
ORDER BY o.date ASC;
-- top best-selling products in the selected category 
SELECT 
p.sku,p.name AS producto,p.category AS categoria,s.name AS proveedor,
SUM(o.quantity) AS total_unidades_vendidas,
SUM(o.quantity * o.unit_price) AS ingresos_generados
FROM products p
JOIN orders    o ON o.product_id   = p.id
JOIN suppliers s ON s.id           = p.supplier_id
WHERE p.category = "home"
GROUP BY p.id, p.sku, p.name, p.category, s.name
ORDER BY ingresos_generados DESC;

