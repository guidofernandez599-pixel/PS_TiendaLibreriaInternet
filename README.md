# Gestión de inventario y reservas - Internet Librería Level Up Store

**Consulta precios y stock al instante y registra reservas para recojo en tienda, sin revisar cuadernos hoja por hoja ni perder ventas en mostrador.**

---

## El problema

Internet Librería Level Up Store registra su inventario de productos en tres cuadernos físicos (uno para materiales escolares, uno para regalos y otro para cosméticos) que a veces no están a la mano en el mostrador. Cuando hay varios clientes esperando o se consulta un artículo recién llegado, revisar los apuntes toma entre 3 y 10 minutos, se desconoce con certeza el stock disponible y 2 de cada 10 clientes suelen retirarse sin comprar. Además, al ser un registro físico único, un accidente como el ocurrido en diciembre de 2025 al mojarse un cuaderno puede hacer perder los encargos de toda una semana.

## Qué hace el sistema

- Muestra el catálogo de las 4 categorías del local (escolares, regalos, cosméticos e internet) con búsqueda rápida y filtros desde el navegador
- Registra reservas anticipadas para recojo en tienda validando datos del cliente, cantidades, stock disponible y fecha de retiro
- Permite al administrador iniciar sesión, revisar las reservas y actualizar precios o stock en la base de datos
- Conserva los datos en MySQL con respaldo mediante exportación SQL y script de copias de seguridad

## Cómo se usa

1. Abre el sistema en el navegador desde el servidor local (`http://localhost/PS%20Tienda%20Internet%20Libreria/`).
2. Para consultar o reservar: busca por nombre o categoría, revisa disponibilidad y envía la reserva con los 5 datos obligatorios de retiro.
3. Para administrar: entra al panel administrativo (`admin.html`) con usuario y contraseña (`admin` / `levelup2026` en la instalación inicial, cambiable en la base de datos).
4. Para gestionar reservas y stock: actualiza estados de reserva (`entregada`, `cancelada` con reintegro de stock o `activa`) o ajusta cantidades y precios de los productos registrados.

## Para instalarlo (parte técnica)

Requiere PHP 8, Apache y MySQL/MariaDB (incluidos en XAMPP).

1. Coloca la carpeta del proyecto en `htdocs` de XAMPP (`C:\xampp\htdocs\PS Tienda Internet Libreria`).
2. Inicia Apache y MySQL en XAMPP, abre `http://localhost/phpmyadmin/`, crea o importa `esquema.sql` (`level_up_store`) y cambia la contraseña inicial del usuario `admin` en la tabla `usuarios`.
3. Configura los parámetros de conexión a la base de datos en `conexion.php` y `api/conexion.php` (en local con XAMPP: `127.0.0.1`, base `level_up_store`, usuario `root`, sin contraseña).
4. Abre `http://localhost/PS%20Tienda%20Internet%20Libreria/` para el catálogo y `http://localhost/PS%20Tienda%20Internet%20Libreria/admin.html` para el panel administrativo.

## Estado del proyecto

Proyecto integrador académico (UMSA · Sede Colquencha) funcional en entorno local sobre XAMPP con PHP 8 y MySQL (`esquema.sql`, `productos.php`, `pedidos.php`, `api/*.php`, `index.html` y `admin.html`), acompañado de su matriz de pruebas (`pruebas.md`), plan de puesta en producción (`deploy.md`), presupuesto (`presupuesto.md`) y script de respaldo (`respaldo.sh`). No incluye facturación electrónica (SIN), pasarela de pagos en línea, control automático de cronómetros en equipos de internet, envío automático por API de WhatsApp ni gestión de múltiples sucursales.