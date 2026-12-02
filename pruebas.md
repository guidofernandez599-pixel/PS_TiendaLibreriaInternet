# Matriz de casos de prueba

## Sistema de gestión de inventario y reservas - Internet Librería Level Up Store

Basado en la especificación de requerimientos  e historias de usuario.

---

## Cómo se lee esta tabla

Cada fila es **un caso**: una entrada concreta, una acción y un resultado verificable sin ambigüedad. Si el resultado real coincide con el esperado, se anota **PASA**; si no, se anota **FALLA** y se documenta qué ocurrió en el registro de corridas.

Por cada caso **normal** se incluyen casos de **borde**, **error**, **vacío**, **error humano** o **seguridad**, que es donde suelen detectarse los fallos reales del sistema.

---

## 1. Catálogo, búsqueda y diseño responsivo (RF-01, RF-02, RNF-01, RNF-04, RNF-05, HU-02)

| Id | Entrada | Acción | Resultado esperado | Tipo | Resultado |
|---|---|---|---|---|---|
| P-01 | Catálogo con artículos disponibles y agotados (`Tapas para anillado`, stock `0`) | Abrir `index.html` y seleccionar categoría `escolares` | Muestra los artículos de la categoría con precio, unidad y badge `En stock` o `Agotado` | normal | PASA |
| P-02 | Texto `"marcadores"` en `#buscador` | Escribir en el buscador | Filtra y muestra coincidencias en menos de 2 segundos con precio y stock actualizado | normal | PASA |
| P-03 | Texto `"producto inexistente xyz"` en `#buscador` | Escribir en el buscador | Muestra el aviso `"No se encontraron productos con ese criterio de búsqueda."` en vez de pantalla vacía | vacío | PASA |
| P-04 | Vista simulada en pantalla móvil de `360 px` de ancho | Inspeccionar `index.html` y `admin.html` | Sin desplazamiento horizontal y botones principales de al menos `44 × 44 px` | borde | PASA |

---

## 2. Registrar una reserva desde el catálogo (RF-03, RF-04, RF-05, RNF-03, HU-01)

| Id | Entrada | Acción | Resultado esperado | Tipo | Resultado |
|---|---|---|---|---|---|
| P-05 | 5 campos obligatorios válidos (nombre, celular, producto con stock, cantidad `2`, fecha de hoy) | Enviar formulario `#Pedidos` | Guarda en `reservas` y `reserva_detalle` (`201`), descuenta `2` unidades del stock y muestra confirmación | normal | PASA |
| P-06 | Bandeja de compras con 2 artículos distintos + datos válidos del comprador | Seleccionar Bandeja en `#Pedidos` y enviar | Registra una reserva con ambos ítems y descuenta el stock de los dos productos | normal | PASA |
| P-07 | Nombre o celular vacío | Intentar enviar formulario | Impide el guardado (`400` / validación) y señala el campo obligatorio faltante | error | PASA |
| P-08 | Fecha de retiro anterior a hoy (ayer) | Intentar enviar formulario | No guarda (`400` / aviso) e indica que la fecha no puede ser anterior a hoy | borde | PASA |
| P-09 | Cantidad solicitada mayor al stock disponible (ej. `999` unidades) | Intentar confirmar reserva | Rechaza (`409`), informa las unidades reales disponibles y no modifica el stock | borde | PASA |
| P-10 | Cantidad = `0` o negativa | Intentar confirmar reserva | No guarda (`400` / validación) y exige cantidad entera mayor o igual a `1` | borde | PASA |
| P-11 | Bandeja de compras vacía eligiendo `"Pedido de varios productos (Bandeja)"` | Intentar enviar formulario | No guarda y muestra aviso indicando que la bandeja está vacía | vacío | PASA |

---

## 3. Panel administrativo y gestión de reservas (RF-06, RF-07, RF-08, RF-11, RF-12, HU-03, HU-04)

| Id | Entrada | Acción | Resultado esperado | Tipo | Resultado |
|---|---|---|---|---|---|
| P-12 | Reservas activas para hoy y fechas futuras | Abrir pestaña `Reservas` en `admin.html` | Muestra el conteo de reservas de hoy, ventas/total y el listado ordenado cronológicamente por `fecha_retiro` | normal | PASA |
| P-13 | Ninguna reserva activa programada para hoy | Abrir pestaña `Reservas` | El contador marca `0` y muestra `"No hay retiros pendientes para hoy"` en lugar de pantalla en blanco o `null` | vacío | PASA |
| P-14 | Nombre o número de celular en el filtro de reservas | Escribir en `#filtro-reservas-q` | Muestra únicamente las reservas que coinciden con ese comprador o teléfono | normal | PASA |
| P-15 | Una reserva activa | Pulsar `Marcar entregada` | Cambia estado a `entregada` (`200`) y sale de la lista de activas | normal | PASA |
| P-16 | Una reserva activa de `3` unidades | Pulsar `Cancelar y reintegrar stock` | Cambia estado a `cancelada` y suma automáticamente `3` unidades al stock del producto | normal | PASA |
| P-17 | Reserva cerrada o cancelada por error | Buscar en historial y pulsar `Revertir a activa` | Vuelve a `activa` (descontando stock si estaba cancelada, o rechazando con `409` si ya no hay stock) | error humano | PASA |

---

## 4. Gestión de inventario y precios (RF-09, RF-10, RNF-06, HU-05)

| Id | Entrada | Acción | Resultado esperado | Tipo | Resultado |
|---|---|---|---|---|---|
| P-18 | Datos válidos de producto nuevo (nombre, categoría, precio, unidad, stock inicial) | Enviar formulario en pestaña `Inventario` | Crea el producto en MySQL (`201`) y aparece en el catálogo | normal | PASA |
| P-19 | Producto nuevo con precio `0` o stock `-5` | Intentar guardar | Rechaza con `400` y mensaje de error; no inserta en la base de datos | error | PASA |
| P-20 | Nuevo precio y nuevo stock en un artículo existente | Pulsar `Guardar` y recargar la página | Actualiza en MySQL (`200`) y los cambios persisten tras recargar o cerrar el navegador | normal | PASA |

---

## 5. Seguridad, sesión y disponibilidad del servidor (RNF-07, HU-05)

| Id | Entrada | Acción | Resultado esperado | Tipo | Resultado |
|---|---|---|---|---|---|
| P-21 | Sin sesión iniciada | Solicitar `GET api/reservas.php` o `POST api/productos.php` directo | Responde `401` (`Acceso restringido`); no expone reservas ni modifica inventario | seguridad | PASA |
| P-22 | Contraseña incorrecta o usuario inexistente | Enviar formulario de login en `admin.html` | Responde `401` con el mismo mensaje genérico (`"Usuario o contraseña incorrectos."`) | error | PASA |
| P-23 | Usuario y contraseña válidos (`admin` / `levelup2026`) | Enviar formulario de login | Inicia sesión en servidor y habilita el panel administrativo con los datos del día | normal | PASA |
| P-24 | `?categoria=1 OR 1=1` en `productos.php` o `Rosa'); DROP TABLE reservas; --` en `pedidos.php` | Enviar petición | Las consultas preparadas devuelven `[]` (nunca todo el catálogo) y las tablas permanecen intactas | seguridad | PASA |
| P-25 | Comilla simple en campo de texto (ej. `María 'Prueba'`) | Registrar reserva | Se guarda como texto literal mediante `prepare`/`bindValue` sin romper la consulta SQL | seguridad | PASA |
| P-26 | Servicio MySQL detenido en XAMPP | Recargar `index.html` y `admin.html` | El frontend maneja los 3 estados (cargando, datos, error) y muestra un mensaje claro de error sin quedar en blanco | error | PASA |

---

## Registro de las corridas

### Primera corrida (verificación SQL, endpoints PHP e interfaz inicial)

Se ejecutó la matriz sobre `http://localhost/PS_TiendaLibreriaInternet/` con Apache y MySQL activos en XAMPP (`level_up_store`):

| Id | Resultado | Nota |
|---|---|---|
| P-08 | **FALLA** | En la primera prueba el navegador permitía enviar fechas anteriores a hoy si se manipulaba el atributo `min` del input; se agregó validación estricta de `fecha_retiro >= CURDATE()` en el servidor (`pedidos.php`). |
| P-26 | **FALLA** | Al detener MySQL en XAMPP, la vista pública quedaba esperando sin mensaje visible; se ajustó el bloque `catch` de `fetch` para mostrar el estado de error al usuario y enviar el detalle técnico a `console.error`. |
| P-01 a P-07, P-09 a P-25 | **PASA** | Catálogo con `4` categorías y `62` productos cargado desde MySQL, transacciones de descuento/reintegro de stock exactas, bloqueo `401` sin sesión y consultas preparadas protegidas contra inyección SQL. |

### Segunda corrida (verificación completa tras correcciones)

Tras corregir las validaciones de fecha en backend y el manejo del estado de error de red en frontend, se ejecutó nuevamente toda la matriz (`P-01` a `P-26`):

| Id | Resultado | Nota |
|---|---|---|
| P-01 a P-26 | **PASA** | Matriz completa verificada de punta a punta en navegador (desktop y simulacion de vista en pantalla móvil `360 px`) y endpoints PHP/PDO. |

---

## Lista de verificación de cumplimiento 

- **Base de datos (`esquema.sql`):** Normalizada (`categorias`, `proveedores`, `productos`, `usuarios`, `reservas`, `reserva_detalle`), con llaves primarias y foráneas (`InnoDB`), `utf8mb4`, `DECIMAL(10,2)` para dinero y sin columnas redundantes (`disponible` se calcula con `stock > 0`).
- **Backend y seguridad (PHP + PDO):** Endpoints en JSON con `Content-Type: application/json`, consultas con `prepare`/`bindValue` en todos los parámetros, tipos numéricos convertidos (`(float)`, `(int)`), contraseñas almacenadas con `password_hash` y rutas privadas protegidas con sesión (`401` sin sesión).
- **Frontend conectado:** Consume los endpoints propios mediante `fetch`, distingue los tres estados (**cargando**, **con datos** y **con error**), separa el caso vacío (`[]`) del error y muestra los indicadores del día en el panel administrativo.
- **Datos sensibles:** `conexion.php` excluido de Git (`.gitignore`), manteniendo únicamente `conexion.ejemplo.php` con credenciales vacías en el repositorio.