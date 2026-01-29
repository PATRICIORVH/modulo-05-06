-- 1) Tabla productos
CREATE TABLE productos (
    id_producto      SERIAL PRIMARY KEY,
    nombre           VARCHAR(100) NOT NULL,
    precio           NUMERIC(10,2) NOT NULL
);

-- 2) Tabla existencias
CREATE TABLE existencias (
    id_existencia    SERIAL PRIMARY KEY,
    id_producto      INT NOT NULL,
    cantidad         INT NOT NULL,
    pesoKg           NUMERIC(10,2),
    CONSTRAINT fk_existencias_producto
        FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

-- 3) Tabla facturas
CREATE TABLE facturas (
    id_factura       SERIAL PRIMARY KEY,
    cliente          VARCHAR(100) NOT NULL
    -- luego agregaremos columna fecha
);

-- 4) Tabla detalles_facturas
CREATE TABLE detalles_facturas (
    id_detalle       SERIAL PRIMARY KEY,
    id_factura       INT NOT NULL,
    id_producto      INT NOT NULL,
    cantidad         INT NOT NULL,
    CONSTRAINT fk_detalle_factura
        FOREIGN KEY (id_factura) REFERENCES facturas(id_factura),
    CONSTRAINT fk_detalle_producto
        FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

-- 2) Insertar 10 registros en productos
INSERT INTO productos (nombre, precio) VALUES
('Teclado mecánico',      35000),
('Mouse inalámbrico',     15000),
('Monitor 24 pulgadas',   120000),
('Memoria USB 32GB',       8000),
('Disco SSD 500GB',       65000),
('Auriculares gamer',     28000),
('Notebook 14 pulgadas', 450000),
('Impresora láser',      130000),
('Router WiFi',           22000),
('Parlantes Bluetooth',   18000);

-- 3) Insertar existencias para todos los productos
INSERT INTO existencias (id_producto, cantidad, pesoKg) VALUES
(1,  20, 0.8),
(2,  50, 0.2),
(3,  10, 3.5),
(4, 100, 0.1),
(5,  15, 0.4),
(6,  25, 0.6),
(7,   8, 2.0),
(8,  12, 4.0),
(9,  30, 0.5),
(10, 18, 0.7);

-- 4) Insertar 5 facturas
INSERT INTO facturas (cliente) VALUES
('Juan Pérez'),
('María López'),
('Carlos Díaz'),
('Ana Rodríguez'),
('Luis Gómez');

-- 5) Insertar el detalle para todas las facturas
INSERT INTO detalles_facturas (id_factura, id_producto, cantidad) VALUES
-- Factura 1: Juan Pérez (3 productos)
(1, 1, 1),   -- Teclado mecánico
(1, 2, 1),   -- Mouse inalámbrico
(1, 4, 2),   -- Memoria USB 32GB (2 unidades)

-- Factura 2: María López (4 productos)
(2, 3, 1),   -- Monitor 24 pulgadas
(2, 1, 1),   -- Teclado mecánico
(2, 6, 1),   -- Auriculares gamer
(2, 4, 3),   -- Memoria USB 32GB (3 unidades)

-- Factura 3: Carlos Díaz (3 productos)
(3, 5, 1),   -- Disco SSD 500GB
(3, 2, 1),   -- Mouse inalámbrico
(3, 9, 1),   -- Router WiFi

-- Factura 4: Ana Rodríguez (5 productos)
(4, 7, 1),   -- Notebook 14 pulgadas
(4, 1, 1),   -- Teclado mecánico
(4, 2, 1),   -- Mouse inalámbrico
(4, 6, 1),   -- Auriculares gamer
(4, 10, 1),  -- Parlantes Bluetooth

-- Factura 5: Luis Gómez (3 productos)
(5, 8, 1),   -- Impresora láser
(5, 3, 1),   -- Monitor 24 pulgadas
(5, 9, 2);   -- Router WiFi (2 unidades)

-- 6) Actualizar todas las existencias con cantidad = 10
UPDATE existencias
SET cantidad = 10;

-- 7) Agregar la columna fecha a facturas
ALTER TABLE facturas
ADD COLUMN fecha DATE;

-- 8) Actualizar el campo fecha con diferentes datos para cada factura
UPDATE facturas
SET fecha = '2026-01-10'
WHERE id_factura = 1;

UPDATE facturas
SET fecha = '2026-01-11'
WHERE id_factura = 2;

UPDATE facturas
SET fecha = '2026-01-12'
WHERE id_factura = 3;

UPDATE facturas
SET fecha = '2026-01-13'
WHERE id_factura = 4;

UPDATE facturas
SET fecha = '2026-01-14'
WHERE id_factura = 5;

-- 9) Eliminar la columna pesoKg de existencias
ALTER TABLE existencias
DROP COLUMN pesoKg;

-- 10) Consultar una factura con su detalle, productos y precio
SELECT
    f.id_factura,
    f.cliente,
    f.fecha,
    p.nombre AS producto,
    df.cantidad,
    p.precio,
    (df.cantidad * p.precio) AS subtotal
FROM facturas f
JOIN detalles_facturas df ON f.id_factura = df.id_factura
JOIN productos p ON df.id_producto = p.id_producto
WHERE f.id_factura = 1;

-- 11) Consultar el valor final (total) de una factura
SELECT
    f.id_factura,
    f.cliente,
    f.fecha,
    SUM(df.cantidad * p.precio) AS total_factura
FROM facturas f
JOIN detalles_facturas df ON f.id_factura = df.id_factura
JOIN productos p ON df.id_producto = p.id_producto
WHERE f.id_factura = 1
GROUP BY f.id_factura, f.cliente, f.fecha;

-- 12) Eliminar todos los productos (primero borramos dependencias)
DELETE FROM detalles_facturas;
DELETE FROM existencias;
DELETE FROM productos;
