# Sistema de gestión de inventario y reservas para Internet Librería Level Up Store

**Propuesta de Proyecto Integrador**
Programa Académico Desconcentrado "Técnico Superior en Informática"
UMSA · Sede Colquencha

Autor: Guido Fernandez Ajno
Fecha: noviembre de 2026

---

## Tipo de proyecto

**Proyecto integrador.** Se resuelve un problema concreto de un cliente real construyendo un producto de software funcional, acompañado de la documentación de ingeniería que respalda las decisiones tomadas.

No corresponde a una investigación ni a una monografía: no se estudia el estado del arte de los sistemas de reservas, se construye uno. No es una investigación: no se responde una pregunta abierta, se resuelve un problema conocido.

---

## El punto de partida

Este proyecto continúa el trabajo del módulo de Programación Web, en el que se construyó el frontend: una página funcional, publicada, con los datos del cliente en un archivo JSON.

Para completar el proyecto falta lo siguiente:

| Ya existe | Se construye este módulo |
|---|---|
| el frontend funcionando y publicado | la propuesta que lo justifica |
| los datos en un archivo JSON | una base de datos real |
| "funciona en mi máquina" | requerimientos, pruebas, costos y *deploy* (puesta en producción) |

---

## El cliente

**Internet Librería Level Up Store**, Colquencha. Negocio familiar, en funcionamiento desde 2016. Atiende servicios de internet, librería y también tienda de regalos al público.

**Cómo trabaja hoy:** El inventario de los productos se anota en cuadernos físicos. Quien atiende escribe y memoriza los precios uno por uno, pero son muchos. No hay un registro de inventario que indique qué productos tienen stock disponible; simplemente se nota cuando ya no hay.

**Fuente de esta información:** Entrevista con la propietaria, 14 de noviembre de 2026, en la tienda. Se registró en notas y se validó de forma verbal con ella al día siguiente.

---

## Formulación del problema

Internet Librería Level Up Store registra el inventario en 3 cuadernos físicos: 1 para los regalos, 1 para los materiales escolares y 1 para los cosméticos. Todo eso lo guarda el dueño en un lugar donde el acceso no es fácil. Quien atiende las ventas a veces se olvida del precio y stock de algunos productos, y consultar los cuadernos de los inventarios es complicado ya que a veces el cuaderno no está en la tienda.

Este registro presenta tres dificultades documentadas durante la entrevista del 14 de noviembre de 2026:

**Inventario manual.** Entre el 1 y el 31 de agosto de 2026 se encontraron 24 productos que no fueron registrados en el inventario hasta la fecha, de los cuales se pudo verificar que 10 productos se encontraban con stock y 14 ya se habían agotado. Un total aproximado de 5 clientes por día preguntaron precios y si había disponibles, pero la respuesta suele tardar y, si no hay existencias, la respuesta suele ser "para la siguiente semana". La propietaria indica que 2 de cada 10 clientes suelen irse sin llevarse su producto.

**Lentitud de consulta.** Para verificar precios, stocks o productos nuevos, es necesario revisar los cuadernos hoja por hoja; los productos nuevos se anotan en orden de llegada pero eso hace difícil organizarlos en sus categorías de búsqueda. Quien atiende pierde entre 3 y 10 minutos buscando el cuaderno correcto y revisando los apuntes, lo que causa demoras cuando la tienda tiene varios clientes esperando ser atendidos también.

**Ausencia de respaldo.** Los cuadernos físicos son el único registro del negocio. En diciembre de 2025, uno de los cuadernos de inventario donde también se anotaban los encargos se mojó y se perdieron los datos de las reservas de toda una semana, obligando a reconstruir la información llamando manualmente a los clientes.

### Árbol de problemas

EFECTOS     Pérdida de ventas porque 2 de cada 10 clientes se retiran sin comprar
Demoras en la atención al público de entre 3 y 10 minutos por consulta
cuando el que atiende ve un nuevo producto o si se olvida
Tiempo dedicado a reconstruir información perdida
↑
PROBLEMA    El registro manual del inventario y las reservas de la tienda
CENTRAL     no permite consultar precios ni stocks en tiempo real
↑
CAUSAS      Los productos se anotan por orden de llegada en 3 cuadernos distintos
Los cuadernos a veces son guardados fuera del alcance del mostrador
El registro físico es único y no tiene copias de seguridad


### Problema central

El registro manual del inventario y las reservas de la tienda no permite consultar de forma rápida y confiable los precios ni los stocks disponibles, lo que ocasiona demoras en la atención, pérdida de ventas y riesgo de pérdida de información física.

---

## Objetivos

### Objetivo general

Desarrollar un sistema web de gestión de inventario y reservas para Internet Librería Level Up Store, que permita consultar precios y stocks en tiempo real tanto desde el punto de atención como desde los dispositivos de los clientes y conservar los registros con respaldo en una base de datos.

### Objetivos específicos

1. Diseñar una base de datos relacional que centralice el catálogo de productos (regalos, útiles escolares y cosméticos), sus precios, el stock disponible y el registro de reservas.
2. Implementar el registro de reservas nuevas desde el navegador, con validación de los datos obligatorios.
3. Implementar un buscador y filtro de consulta rápida que permita verificar precios, stock disponible y estado de los productos y reservas en tiempo real.
4. Verificar el funcionamiento del sistema mediante una matriz de casos de prueba que evalúe el registro de productos, el descuento de stock, las consultas y el manejo de errores.

---

## Justificación

**Práctica.** Las tres dificultades identificadas en la tienda tienen solución directa al sustituir los cuadernos dispersos por un registro digital consultable. El tiempo de búsqueda en mostrador, que actualmente toma entre 3 y 10 minutos por cliente, se reduce a una búsqueda instantánea por nombre o categoría, evitando que clientes abandonen el local por falta de respuesta sobre precios o disponibilidad.

**Técnica.** Se opta por una aplicación web porque el negocio ya cuenta con un frontend desarrollado y publicado en el anterior módulo, lo que permite aprovechar el trabajo realizado migrando los datos del archivo JSON hacia una base de datos real. Se usa PHP y MySQL porque funcionan sobre hosting compartido de bajo costo. Además, al ser web, el personal y los clientes pueden consultar el inventario desde el celular o la computadora del mostrador sin necesidad de instalar software adicional.

**Social.** El registro de los datos con respaldo en servidor elimina el riesgo de pérdida de datos por accidentes, como ocurrió en diciembre de 2025 al mojarse el cuaderno con los encargos, protegiendo tanto el capital de trabajo de la familia propietaria como la confianza de los clientes de Colquencha que realizan reservas anticipadas.

---

## Factibilidad

**Técnica.** El sistema requiere un servidor con PHP 8 y MySQL, que es la configuración estándar de cualquier hosting compartido. El desarrollo se realiza de forma local con XAMPP, lo que permite trabajar sin depender de conexión a internet constante. El frontend ya está construido y funcionando con HTML, CSS y JavaScript, con el buscador en tiempo real, filtros por categoría y la bandeja de compras.

*Riesgo técnico identificado:* al funcionar como una aplicación web alojada en un servidor en línea, la consulta y actualización de datos en tiempo real dependen de contar con conexión a internet estable en la tienda. Si ocurre un corte de señal en la zona, el sistema no estará disponible hasta que vuelva el servicio. Este riesgo se reduce manteniendo un cuaderno de contingencia en el mostrador para anotar ventas o reservas durante el corte y cargarlas al sistema apenas se restablezca la conexión.

**Operativa.** El sistema lo van a usar los propietarios y la persona que atiende en el mostrador. Además, los clientes de Colquencha ya pueden revisar el catálogo y armar sus reservas desde su propio celular. En el día a día, la operación del mostrador se reduce a consultar precios o stock en el buscador, registrar las reservas anticipadas y actualizar las cantidades cuando llega mercadería nueva.

*Riesgo operativo identificado:* el control de inventario depende de que se registren las salidas y los nuevos productos en el sistema en ese momento. Si se sigue anotando en los 3 cuadernos físicos "para pasarlo después", el stock en la página quedará desactualizado. Este riesgo se reduce dejando el panel de administración accesible desde el celular y desde la computadora del área de internet de la tienda, sin instalar ningún programa.

**Económica.** El desarrollo se realiza como parte del módulo, sin costo para el cliente. La operación anual estimada es:

| Concepto | Costo anual (Bs) |
|---|---|
| Hosting compartido con PHP y MySQL | 350 |
| Dominio .bo | 250 |
| **Total** | **600** |

Frente a ese gasto anual de Bs 600 (equivalente a Bs 50 al mes), en el mes de agosto de 2026 se identificaron 24 productos sin registro claro de stock y un promedio de 2 de cada 10 clientes diarios que se van sin comprar por falta de confirmación de precio o disponibilidad. Con recuperar apenas unas cuantas ventas perdidas al mes en útiles escolares, peluches o cosméticos, el costo del servicio queda cubierto.

---

## Alcances y límites

### Alcance

El sistema entregado incluye:

- catálogo web con las 4 categorías del negocio: útiles escolares, regalos, cosméticos y servicios de internet
- consulta rápida en tiempo real de precios y stock disponible mediante el buscador y los filtros por categoría
- registro de reservas anticipadas desde el navegador tanto por artículo individual como desde la bandeja de compras, con validación de datos del cliente, cantidad y fecha de recojo
- panel básico de administración para agregar productos nuevos, editar precios, actualizar el stock y marcar reservas como entregadas
- respaldo del registro mediante exportación de la base de datos

### Límites

El sistema **no** incluye, y en cada caso se indica por qué:

- **Facturación electrónica ni pagos en línea.** El negocio opera con ventas al detalle en mostrador y cobros en efectivo o mediante código QR bancario; integrar facturación en línea con el Servicio de Impuestos Nacionales (SIN) o pasarelas de pago excede el tiempo y el alcance de un módulo de cuatro semanas.
- **Control automatizado de tiempo en las máquinas de internet.** Aunque los servicios de internet, PC Gamer e impresiones figuran en el catálogo con sus tarifas por hora y hojas, el bloqueo automático de las computadoras requiere software de red local (tipo cibercontrol) que es ajeno al sistema web de inventario y reservas.
- **Notificaciones automáticas por WhatsApp desde el servidor.** El frontend actual permite abrir un mensaje prellenado hacia el número de WhatsApp de la tienda, pero el envío automático de mensajes desde el backend requiere contratar una API oficial de pago. Queda planteado como mejora futura.
- **Múltiples sucursales.** Internet Librería Level Up Store cuenta con un único local en Colquencha. El diseño de la base de datos permite escalar a futuro si abren otro punto de venta, pero en esta versión se gestiona un solo inventario.

---

## Cronograma de actividades

### Descomposición del trabajo

Propuesta
1.1 Formulación del problema
1.2 Objetivos y justificación
1.3 Factibilidad, alcances y límites
1.4 Cronograma

Análisis
2.1 Instrumento de recolección y entrevista
2.2 Marco teórico
2.3 Requerimientos funcionales y no funcionales
2.4 Historias de usuario

Construcción
3.1 Modelo de datos y base de datos creada
3.2 Endpoints de registro y consulta
3.3 Frontend conectado al backend

Verificación y cierre
4.1 Matriz de casos de prueba ejecutada
4.2 Respaldo y plan de puesta en producción
4.3 Documento final y defensa


### Cronograma

| Semana | Fechas | Paquete | Entregable |
|---|---|---|---|
| 1 | 11 al 17 de noviembre de 2026 | 1.1 a 1.4 | Propuesta completa |
| 2 | 18 al 24 de noviembre de 2026 | 2.1 a 2.4 | Marco teórico y requerimientos |
| 3 | 25 de noviembre al 4 de diciembre de 2026 | 3.1 a 3.3 | Sistema funcionando con base de datos |
| 4 | 5 al 9 de diciembre de 2026 | 4.1 a 4.3 | Sistema respaldado y documento final |

---

## Resumen

Internet Librería Level Up Store, negocio familiar de Colquencha en funcionamiento desde 2016 dedicado a servicios de internet, librería y tienda de regalos, registra su inventario y precios en tres cuadernos físicos separados por rubro. Durante agosto de 2026 se identificaron 24 productos sin control claro de existencias, lo que provoca demoras de entre 3 y 10 minutos por consulta en mostrador y hace que 2 de cada 10 clientes se retiren sin comprar.

Este proyecto desarrolla un sistema web de gestión de inventario y reservas que permite consultar precios y stocks en tiempo real, registrar reservas anticipadas para recojo en tienda y conservar los datos con respaldo. Se construye sobre la página web desarrollada en el módulo de Programación Web, migrando los datos estáticos en formato JSON hacia una base de datos MySQL y conectándola mediante una capa de acceso en PHP.

El funcionamiento se verifica mediante una matriz de casos de prueba que cubre el registro, el descuento de stock, las consultas y los casos de error. Se espera eliminar las demoras de búsqueda en mostrador y evitar la pérdida de registros físicos, como ocurrió en diciembre de 2025 al mojarse uno de los cuadernos.

---

## Introducción

El presente documento describe el desarrollo de un sistema web de gestión de inventario y reservas para Internet Librería Level Up Store, elaborado como proyecto integrador del módulo Proyecto de Software del Programa Académico Desconcentrado "Técnico Superior en Informática" de la UMSA, Sede Colquencha.

El proyecto continúa el trabajo iniciado en el módulo de Programación Web, donde se construyó y publicó la interfaz web del negocio con su catálogo en línea, buscador y bandeja de compras. Aquella primera versión almacenaba los productos en archivos estáticos (JSON y JavaScript), lo que permitía mostrar el catálogo pero no actualizar el stock ni guardar las reservas realizadas por los clientes. Este módulo completa el sistema incorporando una base de datos y la lógica de servidor necesaria para administrar las existencias y las reservas en tiempo real.

El documento se organiza en cinco partes. La primera presenta la propuesta: el problema, los objetivos, la justificación, el alcance y el cronograma. La segunda desarrolla el marco teórico y la recopilación de información mediante entrevistas en la tienda. La tercera detalla el desarrollo: requerimientos, historias de usuario, construcción de la base de datos y pruebas. La cuarta aborda la puesta en producción, los respaldos y los costos operativos. La quinta presenta las conclusiones y recomendaciones.


## Conclusiones

Cada conclusión responde a un objetivo específico y se apoya en evidencia del
propio proyecto.

1. **Se diseñó la base de datos relacional** (`level_up_store`) con categorías,
   proveedores, productos, reservas, detalle de reserva y usuarios, vinculando
   los artículos con su precio, unidad, stock y fecha de retiro. El catálogo
   de las cuatro líneas de la tienda migra desde `datos.json` hacia tablas en
   MySQL, y los casos de prueba de catálogo confirman que los productos,
   precios y existencias provienen de la base de datos.

2. **Se implementó el registro de reservas desde el navegador** con validación
   en el servidor mediante PHP y PDO: las pruebas con campos obligatorios
   vacíos, stock insuficiente o fecha anterior impiden guardar registros
   incompletos o inconsistentes, y descuentan las unidades disponibles al
   confirmar la reserva.

3. **Se implementó la consulta rápida por nombre, categoría y reservas.**
   El sistema filtra productos y muestra su disponibilidad en pantalla, y en
   el panel administrativo distingue el caso en que no existen reservas
   pendientes o coincidencias en lugar de dejar la vista vacía.

4. **Se verificó el sistema** mediante una matriz de casos de prueba que cubre
   catálogo, búsqueda, registro de reservas, control de stock, estados de
   interfaz, caída de conexión con la base de datos y acceso restringido al
   panel administrativo. Los ajustes detectados durante las corridas en XAMPP
   se corrigieron y se validaron en una nueva ejecución.

## Recomendaciones

Las recomendaciones describen lo que quedó fuera del alcance del proyecto y
conviene hacer más adelante.

1. **Capacitar a quienes atienden en el mostrador y en el área de internet**
   en el uso del catálogo y del panel antes de dejar de lado los tres cuadernos
   físicos. Conviene un periodo de uso paralelo breve para registrar ventas y
   reservas al momento y evitar que el stock quede desactualizado.

2. **Automatizar y programar las copias de seguridad** mediante `respaldo.sh`
   cuando el sistema pase a un servidor en línea, guardando respaldos
   periódicos de `level_up_store` fuera del equipo local para evitar pérdidas como lo que ocurrió al mojarse el cuaderno en diciembre del 2025.

3. **Evaluar en una etapa posterior** funciones que quedaron fuera del
   alcance, como facturación electrónica, control automático de tiempo en las
   computadoras de internet o envío automático de mensajes por WhatsApp, solo
   si la operación de la tienda en Colquencha lo requiere.