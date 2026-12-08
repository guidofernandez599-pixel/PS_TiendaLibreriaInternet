# Gestión de inventario y reservas - Internet Librería Level Up Store

**Consulta precios y stock al instante y registra reservas para recojo en tienda, sin revisar cuadernos hoja por hoja ni perder ventas en mostrador.**

---

## El problema

La tienda lleva el control de sus productos en tres cuadernos físicos (regalos, útiles escolares y cosméticos) que a veces no están a la mano en el mostrador. Cuando hay fila o se consulta mercadería recién llegada, buscar un precio o revisar existencias tarda entre 3 y 10 minutos, no siempre se sabe cuánto queda y 2 de cada 10 clientes suelen irse sin comprar. Además, al no tener copia, un accidente como el ocurrido en diciembre de 2025 al mojarse un cuaderno puede hacer perder los encargos de toda la semana.

## Qué hace el sistema

- Muestra el catálogo de las 4 categorías del local (escolares, regalos, cosméticos e internet) con búsqueda rápida y filtros
- Permite al administrador ver las reservas activas ordenadas por fecha de recojo y el total del día
- Registra reservas para retiro en tienda validando datos, fechas y stock, y actualiza existencias al confirmar o cancelar
- Funciona desde el navegador en el mostrador o en la computadora del área de internet

## Cómo se usa

1. Abre el sistema en el navegador (`http://localhost/PS_TiendaLibreriaInternet/`).
2. Para consultar o reservar: busca por nombre o categoría, revisa disponibilidad y envía la reserva con los datos de recojo.
3. Para ver el día: entra al panel administrativo con usuario y contraseña.
4. Para cerrar o cancelar: marca la reserva como entregada al entregar en tienda, o cancélala si el cliente desistió.

## Para instalarlo (parte técnica)

Requiere PHP 8 y MySQL/MariaDB (incluidos en XAMPP).

1. Copia la carpeta del proyecto en `htdocs` de XAMPP, con el nombre `PS_TiendaLibreriaInternet`.
2. Inicia Apache y MySQL, abre `http://localhost/phpmyadmin/`, crea o importa `esquema.sql` (`level_up_store`) y cambia la contraseña inicial del usuario `admin` en la tabla `usuarios`.
3. Revisa los datos de conexión a la base de datos en tu configuración PHP.
4. Abre `http://localhost/PS_TiendaLibreriaInternet/`.

## Estado del proyecto

Proyecto formativo en desarrollo (UMSA · Sede Colquencha), funcional en entorno local. No incluye facturación electrónica, control automático de tiempo en equipos de internet, envío automático por WhatsApp ni gestión de múltiples sucursales (ver los límites en la propuesta).