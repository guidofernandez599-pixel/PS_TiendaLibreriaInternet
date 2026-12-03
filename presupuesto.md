# Presupuesto y estimación de costos

## Sistema de gestión de inventario y reservas — Internet Librería Level Up Store

Basado en Dinwiddie, *Software Estimation Without Guessing*, cap. 2 y 3, y alineado con la factibilidad económica de `propuesta LVLUP.md` para el local en **Colquencha, La Paz - Bolivia**.

---

## 1. El método: descomponer y sumar

En lugar de estimar todo el proyecto de golpe, se **descompone** en los entregables reales construidos para la tienda, se estima cada parte en tres escenarios (optimista, probable y pesimista) y se suma el total.

---

## 2. Descomposición por funcionalidad

| Parte | Optimista | Probable | Pesimista |
|---|---:|---:|---:|
| Diseño de base de datos (`esquema.sql`, 62 productos y reservas) | 3 h | 5 h | 8 h |
| Backend PHP con sesiones y transacciones (`api/`, `productos.php`, `pedidos.php`) | 5 h | 8 h | 12 h |
| Frontend conectado, Bandeja de Compras y panel admin (`index.html`, `admin.html`) | 6 h | 9 h | 15 h |
| Pruebas SQL/funcionales, respaldo y documentación (`pruebas.md`, `respaldo.sh`, `deploy.md`) | 3 h | 5 h | 9 h |
| Relevamiento y validación en tienda (entrevistas y revisión de los 3 cuadernos) | 2 h | 3 h | 5 h |
| Ajustes imprevistos | 2 h | 4 h | 8 h |
| **Total** | **21 h** | **34 h** | **57 h** |

---

## 3. De horas a dinero

Para un proyecto integrador académico en Bolivia se toma una tarifa de referencia junior de **35 Bs por hora** (desarrollo realizado como parte del módulo sin cobro de honorarios al cliente, pero cuantificado para valorar el esfuerzo).

| Escenario | Horas | Costo de mano de obra |
|---|---:|---:|
| Optimista | 21 h | 735 Bs |
| **Probable** | **34 h** | **1.190 Bs** |
| Pesimista | 57 h | 1.995 Bs |

---

## 4. Costos de infraestructura (operación en línea)

Valores de referencia tomados de la sección de factibilidad económica en `propuesta LVLUP.md`:

| Concepto | Costo mensual | Costo anual | Nota |
|---|---:|---:|---|
| Hosting compartido con PHP 8 y MySQL | ~29 Bs | 350 Bs | En etapa de desarrollo local (XAMPP) es `0 Bs` |
| Dominio `.bo` | ~21 Bs | 250 Bs | Registro anual |
| Certificado HTTPS | 0 Bs | 0 Bs | Incluido con Let's Encrypt |
| **Total infraestructura** | **~50 Bs/mes** | **600 Bs/año** | |

---

## 5. Presupuesto final estimado

| Concepto | Monto |
|---|---:|
| Desarrollo (escenario probable) | 1.190 Bs |
| Margen de rango por imprevistos (hasta escenario pesimista) | hasta 1.995 Bs |
| Infraestructura, primer año (hosting + dominio `.bo`) | 600 Bs |
| **Total estimado, primer año** | **1.790 a 2.595 Bs** |

**Resumen para el cliente:** *"Entre 1.790 y 2.595 Bs considerando desarrollo e infraestructura del primer año (y solo 600 Bs/año —Bs 50 al mes— de operación recurrente, ya que el desarrollo se realiza dentro del módulo académico), suponiendo que los datos del catálogo y validaciones en tienda se entreguen a tiempo."*
