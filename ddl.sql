-- ============================================
-- BRUMA CAFÉ — Base de datos normalizada (3FN)
-- ============================================

CREATE DATABASE IF NOT EXISTS examen_sql;
USE examen_sql;

-- 1. Clientes
CREATE TABLE clientes (
    id_cliente      VARCHAR(5)   NOT NULL PRIMARY KEY,
    nombre_cliente  VARCHAR(100) NOT NULL,
    tel_cliente VARCHAR(100) NOT NULL
);

-- 2. Productos
CREATE TABLE productos (
    id_producto     VARCHAR(5)   NOT NULL PRIMARY KEY,
    nombre_producto VARCHAR(100) NOT NULL,
    precio          DECIMAL(10,2) NOT NULL
);

-- 3. venta (cabecera)
CREATE TABLE venta (
    id_venta  INT         NOT NULL PRIMARY KEY,
    fecha      DATE        NOT NULL,
    id_cliente VARCHAR(5)  NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

-- 4. Detalle de ticket
CREATE TABLE detalle_venta (
    id_detalle  INT AUTO_INCREMENT PRIMARY KEY,
    id_venta   INT        NOT NULL,
    id_producto VARCHAR(5) NOT NULL,
    cantidad    INT        NOT NULL,
    FOREIGN KEY (id_venta)   REFERENCES venta(id_venta),
    FOREIGN KEY (id_producto) REFERENCES productos(id_producto)
);

-- ============================================
-- INSERCIÓN DE DATOS DE PRUEBA
-- ============================================

INSERT INTO clientes VALUES
('C01', 'Ana López',  '3167252052'),
('C02', 'Luis Pérez', '3177755953'),
('C03', 'María Paz',  '3054402073');

INSERT INTO productos VALUES
('P10', 'Capuccino', 4500.00),
('P11', 'Croissant', 3000.00),
('P12', 'Espresso',  2500.00);

INSERT INTO venta VALUES
(101, '2026-03-04', 'C01'),
(102, '2026-03-04', 'C02'),
(103, '2026-03-05', 'C03');

INSERT INTO detalle_venta (id_venta, id_producto, cantidad) VALUES
(101, 'P10', 2),
(101, 'P11', 1),
(102, 'P10', 1),
(103, 'P12', 1),
(103, 'P11', 2);

-- ============================================
-- consulta DE DATOS DE PRUEBA
-- ============================================

SELECT
    v.id_venta,
    v.fecha,
    c.nombre_cliente
FROM venta v
INNER JOIN clientes   c ON v.id_cliente  = c.id_cliente;


SELECT
    d.id_venta,
    c.nombre_cliente,
    p.nombre_producto,
    p.precio,
    d.cantidad,
    (p.precio * d.cantidad) AS subtotal
FROM detalle_venta d
INNER JOIN productos p ON d.id_producto = p.id_producto
INNER JOIN venta    v ON d.id_venta   = v.id_venta
INNER JOIN clientes   c ON v.id_cliente  = c.id_cliente;

SELECT
    c.nombre_cliente,
    SUM(p.precio * d.cantidad) AS total_gastado
FROM detalle_venta d
JOIN venta v ON d.id_venta   = v.id_venta
JOIN clientes   c ON v.id_cliente  = c.id_cliente
JOIN productos  p ON d.id_producto = p.id_producto
GROUP BY c.id_cliente, c.nombre_cliente
ORDER BY total_gastado DESC;

