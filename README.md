Clave Primaria Compuesta
La tabla no tiene un solo campo que identifique unívocamente cada fila. Para identificar de forma única cada registro se necesita la combinación de tres columnas:
    • id_venta — identifica la transacción de venta
    • id_cliente — identifica al cliente de esa venta
    • id_producto — identifica el producto incluido en esa venta
PK compuesta: (id_venta, id_cliente, id_producto)

Dependencias Funcionales
    • (id_venta, id_cliente, id_producto) → cantidad   [depende de la clave completa]
    • id_cliente → nombre_cliente, telefono           [dependencia parcial]
    • id_producto → nombre_producto, precio           [dependencia parcial]
    • id_venta → fecha                                [dependencia parcial]

¿Por qué cumple con la 1FN?
La Primera Forma Normal (1FN) exige:
    • Que cada celda contenga un valor atómico (no repetir grupos de valores en una misma celda).
    • Que existan columnas con nombres únicos y todos los valores de una columna sean del mismo tipo.
    • Que la tabla tenga una clave primaria que identifique de forma única cada fila.
ventas_sin_normalizar cumple la 1FN porque todos los valores son atómicos (una sola fecha, un solo nombre, un solo precio por celda), no hay grupos repetidos y la clave primaria compuesta (id_venta, id_cliente, id_producto) identifica cada fila de manera única.

¿Por qué NO cumple con la 2FN?
La Segunda Forma Normal (2FN) exige que todos los atributos no clave dependan de la TOTALIDAD de la clave primaria. En esta tabla existen dependencias parciales:
    • nombre_cliente y telefono dependen solo de id_cliente (no de id_venta ni id_producto).
    • nombre_producto y precio dependen solo de id_producto (no de id_venta ni id_cliente).
    • fecha depende solo de id_venta (no de id_cliente ni id_producto).
Estas dependencias parciales violan la 2FN y generan anomalías de inserción, actualización y eliminación.

Dependencias Transitivas
En este modelo no se identifican dependencias transitivas 

-- ============================================
-- NORMALIZACION
-- ============================================

Paso a 2FN:

TABLAS:

CLIENTES:
    columnas:
    id_cliente
    nombre_cliente
    tel_cliente

PRODUCTOS:
    columnas:
    id_producto
    nombre_producto
    precio

VENTA:
    columnas:
    id_venta
    fecha
    id_cliente

DETALLE_VENTA:
    columnas:
    id_detalle
    id_venta
    id_producto
    cantidad

Paso a 3FN: 

    • clientes: nombre_cliente y telefono dependen directamente de id_cliente. ✓ Sin transitivas.
    • productos: nombre_producto y precio dependen directamente de id_producto. ✓ Sin transitivas.
    • ventas: fecha e id_cliente dependen directamente de id_venta. ✓ Sin transitivas.
    • detalle_venta: cantidad depende directamente de la PK (id_detalle). ✓ Sin transitivas.
el modelo obtenido en 2FN ya satisface la 3FN porque no existen atributos no clave que dependan de otros atributos no clave

Esquema Final en 3FN

TABLAS:

CLIENTES:
    PK:id_cliente
    FK:null
    columnas:
    id_cliente
    nombre_cliente
    tel_cliente

PRODUCTOS:
    PK:id_producto
    FK:null
    columnas:
    id_producto
    nombre_producto
    precio


VENTA:
    PK:id_venta
    FK:id_cliente
    columnas:
    id_venta
    fecha
    id_cliente

DETALLE_VENTA:
    PK:id_detalle
    FK:id_venta, id_producto
    columnas:
    id_detalle
    id_venta
    id_producto
    cantidad

Relaciones:
    • clientes (1) ──── (N) ventas              [Un cliente puede tener muchas ventas]
    • ventas (N) ──── (M) productos             [Una venta puede incluir muchos productos y un producto puede estar en muchas ventas → resuelta con detalle_venta]
    • ventas (1) ──── (N) detalle_venta         [Una venta tiene muchos detalles]
    • productos (1) ──── (N) detalle_venta      [Un producto aparece en muchos detalles]
