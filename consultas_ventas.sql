-- Creación de la tabla
CREATE TABLE IF NOT EXISTS ventas_tecnologia (
    id_venta INT,
    producto VARCHAR,
    categoria VARCHAR,
    precio_unitario DECIMAL(10, 2),
    cantidad INT,
    fecha DATE,
    pais VARCHAR
);

-- Inserción de datos de prueba
INSERT INTO ventas_tecnologia VALUES
(1, 'Laptop Pro', 'Computación', 1200.00, 10, '2024-01-15', 'Colombia'),
(2, 'Mouse Inalámbrico', 'Accesorios', 25.00, 15, '2024-01-16', 'Argentina'),
(3, 'Monitor 4K', 'Computación', 600.00, 3, '2024-01-17', 'Colombia'),
(4, 'Teclado Mecánico', NULL, 80.00, 5, '2024-01-18', 'México'),
(5, 'Servidor Rack', 'Infraestructura', 3500.00, 4, '2024-01-19', 'Chile'),
(6, 'Auriculares Gamer', 'Audio', 120.00, 8, '2024-01-20', 'Colombia');


-- Verificación de la tabla completa
SELECT * FROM ventas_tecnologia;


-- ¿Cuáles son todos los productos disponibles y sus precios, ordenados alfabéticamente?
SELECT 
    producto, 
    precio_unitario 
FROM ventas_tecnologia
ORDER BY producto ASC;

-- ¿Cuáles son las ventas de alto valor (precio unitario > 500) registradas en Colombia?
SELECT *
FROM ventas_tecnologia
WHERE pais = 'Colombia' 
  AND precio_unitario > 500;


-- ¿Existen registros de ventas donde no se haya completado el campo de categoría?
SELECT *
FROM ventas_tecnologia
WHERE categoria IS NULL;


-- ¿Cuáles son las categorías que superaron los $10.000 en ingresos totales?
SELECT 
    categoria, 
    SUM(cantidad * precio_unitario) AS ingresos_totales
FROM ventas_tecnologia
GROUP BY categoria
HAVING SUM(cantidad * precio_unitario) > 10000;
