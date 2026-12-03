# Plan de puesta en producción

## Sistema de gestión de inventario y reservas — Internet Librería Level Up Store

Basado en Orosz, *The Software Engineer's Guidebook*, cap. 17 (*Shipping to Production*), y adaptado al despliegue real del sistema en **Colquencha, La Paz - Bolivia**.

---

## 1. Localhost no es producción

El sistema actual se ejecuta de forma local en **XAMPP** (Apache + PHP 8 + MySQL). Para que los clientes de Colquencha puedan consultar el catálogo y registrar reservas desde sus celulares y los propietarios administren el inventario desde el mostrador, hacen falta tres elementos que en `localhost` no existen:

| En localhost | En producción |
|---|---|
| La máquina es local (XAMPP) | Se necesita un **servidor (hosting compartido con PHP 8 y MySQL)** activo 24/7 |
| La URL es `localhost` | Se necesita un **dominio** (por ejemplo `.bo`) accesible desde cualquier navegador |
| Solo accede quien desarrolla | Accede **cualquier persona en internet**, por lo que la validación en servidor, las consultas preparadas y la autenticación del panel (`api/auth.php`) son indispensables |

---

## 2. Pasos de despliegue, en orden

1. **Contratar el hosting y dominio** con soporte para PHP 8 y MySQL/MariaDB (ver costos estimados en `presupuesto.md`).
2. **Subir los archivos del proyecto** (`index.html`, `admin.html`, hojas de estilo, scripts JS, carpeta `imagenes/`, carpeta `api/`, `productos.php`, `pedidos.php`, etc.) mediante el panel del hosting o FTP/SFTP.
3. **Crear la base de datos `level_up_store`** en el servidor, importar `esquema.sql` y **cambiar la contraseña por defecto** (`levelup2026`) del usuario `admin` en la tabla `usuarios`.
4. **Configurar las credenciales de conexión** en `conexion.php` y `api/conexion.php`: reemplazar `root` sin contraseña por un usuario MySQL dedicado con permisos mínimos únicamente sobre `level_up_store`.
5. **Verificar el sistema en línea**:
   - Comprobar la carga del catálogo (`productos.php` y `api/productos.php`), el buscador, el formulario de reserva de 5 campos y el descuento automático de stock.
   - Comprobar los tres estados de respuesta (cargando, éxito y error) y verificar que `admin.html` y `api/reservas.php` respondan `401` sin sesión iniciada.
   - Validar la vista móvil desde `360 px` de ancho y probar las rutas críticas en navegador.
6. **Programar el respaldo automático** de la base de datos (ver `respaldo.sh`).

---

## 3. Cambios en `conexion.php` y `api/conexion.php`

En producción nunca debe usarse `root` sin contraseña:

```php
// En localhost (XAMPP):
$host    = '127.0.0.1';
$base    = 'level_up_store';
$usuario = 'root';
$clave   = '';

// En producción (hosting):
$host    = 'localhost';
$base    = 'level_up_store';
$usuario = 'levelup_app';          // usuario propio con permisos mínimos sobre level_up_store
$clave   = 'CLAVE_SEGURA_AQUI';    // contraseña fuerte generada para el servidor
```

Las credenciales reales de producción **no se suben al repositorio Git** (`.gitignore` debe proteger archivos de configuración sensibles); se mantiene una plantilla de ejemplo sin contraseñas y los valores reales se configuran directamente en el servidor.

---

## 4. Operación y vigilancia después del lanzamiento

El trabajo no termina al publicar la página; en operación diaria en tienda se debe vigilar:

| Qué vigilar | Cómo aplicarlo en Level Up Store |
|---|---|
| **Disponibilidad del sitio** | Verificar periódicamente que el catálogo cargue y configurar un monitor gratuito de tiempo en línea que avise si el hosting cae. |
| **Errores de servidor** | Revisar el `error_log` de PHP/Apache para detectar fallos de conexión o consultas antes de que afecten a los clientes. |
| **Respaldos al día** | Confirmar que `respaldo.sh` genere copias periódicas de `level_up_store`, evitando la pérdida de reservas como ocurrió con el cuaderno físico en diciembre de 2025. |
| **Contingencia sin internet** | Si se corta la señal en Colquencha, anotar temporalmente en un cuaderno de contingencia y cargar las salidas al sistema apenas vuelva la conexión. |

---

## 5. La regla del rollback

Antes de subir cualquier actualización a producción, debe existir una forma rápida de **volver atrás** si algo falla:

- **Código:** cada cambio estable queda respaldado en el historial de **Git**, permitiendo restaurar la versión anterior en minutos.
- **Datos:** las reservas, productos y stock quedan protegidos en el respaldo más reciente de MySQL generado por `respaldo.sh`.

> Nunca se actualiza producción sin saber cómo revertir tanto el código como la base de datos.
