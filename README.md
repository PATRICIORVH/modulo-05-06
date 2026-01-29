# Ejercicio Práctico - SQL: Facturas, DDL/DML y Consultas

Se trabajó con una base de datos de facturación en PostgreSQL.  
Se crean tablas relacionadas, se insertan datos, se hacen cambios con DML y consultas con `JOIN` y funciones de agregación.


## Paso 1: Crear las tablas

Primero escribí el script `actividad_facturas.sql` para crear las tablas:

- `productos`
- `existencias`
- `facturas`
- `detalles_facturas`

![Crear tablas](img/01.2-crear-tablas.png)

Luego ejecuté el script en pgAdmin y verifiqué que las tablas se crearon sin errores.

![Crear tablas](img/01.1-crear-tablas.png)


## Paso 2: Insertar registros

### 2.1 Insertar 10 productos

Inserté 10 productos con su nombre y precio.

![Insertar productos](img/02.1-insertar-registros.png)

![Insertar productos](img/02.2-insertar-registros.png)

### 2.2 Insertar existencias para todos los productos

Después registré las existencias, indicando cantidad y peso en kilos para cada producto.

![Insertar existencias](img/03.1-insertar-existencias.png)

![Insertar existencias](img/03.2-insertar-existencias.png)

### 2.3 Insertar 5 facturas

Creé 5 facturas, cada una asociada a un cliente distinto.

![Insertar facturas](img/04.1-insertar-factura.png)

![Insertar facturas](img/04.2-insertar-factura.png)

### 2.4 Insertar el detalle de todas las facturas

Para cada factura agregué entre 3 y 5 productos en la tabla `detalles_facturas`.

![Insertar detalle 1](img/05.1-insertar-detalle.png)  
![Insertar detalle 2](img/05.2-insertar-detalle.png)  
![Insertar detalle 3](img/05.3-insertar-detalle.png)


## Paso 3: Actualizar datos

### 3.1 Actualizar todas las existencias con cantidad = 10

Usé un `UPDATE` para que todas las filas de `existencias` quedaran con cantidad 10.

![Actualizar existencias 1](img/06.1-actualizar-existencias.png)  
![Actualizar existencias 2](img/06.2-actualizar-existencias.png)

### 3.2 Agregar columna `fecha` a facturas

Primero agregué una nueva columna `fecha` a la tabla `facturas`.

![Agregar columna fecha](img/07.1-agregar-columna.png)

![Agregar columna fecha](img/07.2-agregar-columna.png)

Luego actualicé la columna para que cada factura tenga una fecha diferente.

![Actualizar fechas](img/08.1-actualizar-columna.png)

![Actualizar fechas](img/08.2-actualizar-columna.png)


## Paso 4: Eliminar la columna `pesoKg` de existencias

Se pedía borrar la columna `pesoKg` de la tabla `existencias`.  
Después del `ALTER TABLE` la tabla solo queda con `id_existencia`, `id_producto` y `cantidad`.

![Eliminar columna pesoKg 1](img/09.1-eliminar-columna.png)  
![Eliminar columna pesoKg 2](img/09.2-eliminar-columna.png)


## Paso 5: Consultas de facturas

### Consulta 1: Ver una factura con su detalle

Esta consulta muestra la factura (ejemplo: id 1) con sus productos, cantidades, precio y el subtotal por línea.

![Consultar factura](img/10-colsultar-factura.png)

### Consulta 2: Ver el valor total de una factura

Aquí calculé el total de la factura sumando los subtotales de todos sus productos.

![Consultar total](img/11-colsultar-valor.png)


## Paso 6: Eliminar todos los productos

Para terminar la actividad, primero eliminé los registros dependientes (`detalles_facturas` y `existencias`) y después los productos.

![Eliminar productos](img/12.1-eliminar-productos.png)

Luego comprobé con `SELECT *` que las tablas quedaron vacías.

![Productos vacíos](img/12.2-eliminar-productos.png)  
![Existencias vacías](img/12.3-eliminar-productos.png)  
![Detalles vacíos](img/12.4-eliminar-productos.png)


## Archivos

- `actividad_facturas.sql` – Script SQL con creación de tablas, inserts, updates, consultas y deletes.  
- `README.md` – Este archivo de explicación paso a paso.  
- `img/` – Capturas de pantalla de cada paso en pgAdmin.


## Autor

Patricio Valenzuela Henríquez


## Repositorio GitHub

https://github.com/PATRICIORVH/modulo-05-06

