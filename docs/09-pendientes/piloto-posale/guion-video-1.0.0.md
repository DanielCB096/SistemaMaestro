# Guion del video — POSale 1.0.0

Tres piezas, mismo material grabado:

| Pieza | Duración | Para quién | Uso |
|---|---|---|---|
| **A. Demo comercial** | 6–8 min | Dueño de tienda | WhatsApp, reunión, página de venta |
| **B. Corte de 60 s** | 60 s | Prospecto frío | Estado de WhatsApp, primer mensaje |
| **C. Manuales por módulo** | 2–4 min c/u | Cliente ya instalado | Se enlazan desde los manuales |

## 1. Antes de grabar

1. Instala el paquete en una carpeta limpia y carga los datos demo (ver
   `verificacion-windows-1.0.0.md`, punto 0). Datos listos:
   - Tienda **Abarrotes La Esquina**, 53 productos, 6 clientes, 5 proveedores.
   - Venta del día con efectivo, una con tarjeta, un fiado con abono.
   - Un producto con stock bajo y otro agotado.
   - Un gasto pagado de caja y el corte del día anterior cerrado.
2. Deja la app maximizada a 1920x1080, escalado de Windows al 125 % y el tema claro.
3. Cierra notificaciones (modo concentración) y cualquier pestaña con datos personales.
4. OBS: 1080p30, captura de ventana "POSale", cursor visible, sin micrófono abierto
   mientras grabas si vas a narrar después.
5. Graba el cursor **lento**: cada clic se piensa un segundo. Nada de carreras.
6. Graba por bloques (una escena por archivo). Así puedes repetir solo lo que falla.

## 2. Reglas del video

- Se muestra **una** acción por escena; no encadenes tres módulos en un plano.
- Todo lo que digas debe verse en pantalla en ese momento.
- Nunca muestres datos de un cliente real, ni la ruta completa con el nombre del equipo.
- Si algo falla en vivo, corta la escena y repítela; no edites el resultado de un cobro.
- Di precios solo si el video es para el prospecto, nunca en los manuales del cliente.

## 3. Pieza A — Demo comercial (6–8 min)

### Escena 0 — Portada (10 s)
**Pantalla:** logo y nombre POSale sobre fondo claro.
**Texto en pantalla:** "Punto de venta para abarrotes · funciona sin internet".
**Narración:** "Así se ve un día completo en una tienda con POSale."

### Escena 1 — Arranque y acceso (20 s)
**Haces:** abrir la app desde el acceso directo, escribir el PIN.
**Se ve:** ventana nativa, sin consola, sin pedir internet.
**Narración:** "Arranca en segundos, sin internet y sin instalar nada más. El dueño
entra con su PIN; el empleado con el suyo."

### Escena 2 — Inicio (25 s)
**Haces:** entras; recorres con el cursor las tarjetas.
**Se ve:** ventas de hoy, cobrado, efectivo esperado, stock bajo, último respaldo.
**Narración:** "Lo primero que ve el dueño: cuánto vendió, cuánto debe haber en caja,
qué se está agotando y cuándo fue el último respaldo."

### Escena 3 — Venta en efectivo con cambio (45 s)
**Haces:** Vender → buscas "arroz" → agregas → Cobrar → efectivo $100 → Confirmar.
**Se ve:** cambio calculado, ticket con QR, "Venta #N registrada y stock actualizado".
**Narración:** "Busca sin acentos, cobra en efectivo, el cambio se calcula solo y el
stock baja al instante."

### Escena 4 — Tarjeta y venta mixta (35 s)
**Haces:** nueva venta → Cobrar → tarjeta (comisión 3.5%) → y otra mixta.
**Se ve:** la comisión se descuenta de la utilidad, no se le cobra al cliente.
**Narración:** "Con tarjeta registra la comisión del banco. Y si el cliente paga una
parte en efectivo y otra con tarjeta, lo reparte sin descuadrar la caja."

### Escena 5 — Descuento con permiso (30 s)
**Haces:** descuento por producto en % → pide PIN del dueño → aplica.
**Narración:** "El empleado puede dar descuento solo con autorización, y queda
registrado quién lo autorizó."

### Escena 6 — Fiado y abono (40 s)
**Haces:** venta a fiado de Doña María → Clientes → abono de $50 → estado de cuenta.
**Narración:** "El fiado se carga al cliente y el abono se descuenta del saldo. Cada
cliente tiene su estado de cuenta y su límite de crédito."

### Escena 7 — Ticket en espera (30 s)
**Haces:** guardas un ticket → cierras la app → la abres → retomas.
**Narración:** "Si el cliente se olvidó el dinero, el ticket queda en espera. Cierras
la app, la vuelves a abrir y ahí sigue, sin apartar el producto."

### Escena 8 — Anulación y reembolso (35 s)
**Haces:** Ventas → abres una venta → Anular → escribes `ANULAR`.
**Se ve:** stock devuelto y reembolso por el mismo método, con retiro de caja si fue efectivo.
**Narración:** "Si hay que anular, el stock regresa y el dinero sale por donde entró.
Nada de ajustes a mano."

### Escena 9 — Inventario y entradas (40 s)
**Haces:** Inventario → Nuevo producto → y luego a un producto existente: Registrar entrada.
**Narración:** "Alta de productos, entradas de proveedor que actualizan el costo, mermas,
ajustes y el historial de cada movimiento."

### Escena 10 — Importar catálogo (30 s)
**Haces:** Importar CSV/Excel → eliges archivo → vista previa con filas buenas y con error → confirmar.
**Narración:** "Para arrancar rápido, importa todo el catálogo desde Excel. Antes de
guardar ves qué filas entran y cuáles no, y el lote se puede revertir."

### Escena 11 — Proveedores y compras (30 s)
**Haces:** Proveedores → compra con costo nuevo → pago.
**Narración:** "Las compras suben el stock y actualizan el costo; los pagos bajan el
saldo del proveedor."

### Escena 12 — Gastos (25 s)
**Haces:** Gastos → nuevo gasto pagado de la caja.
**Narración:** "La luz, el agua, la renta: cada gasto se registra y el de efectivo sale
de la caja del día."

### Escena 13 — Caja y corte (45 s)
**Haces:** Caja → conteo por billetes y monedas → cerrar corte con diferencia $0.00.
**Se ve:** desglose guardado e historial de cortes.
**Narración:** "Al cerrar, cuenta billetes y monedas; si falta o sobra, pide
justificación. Queda el desglose y el historial de cortes."

### Escena 14 — Reportes (40 s)
**Haces:** Reportes → por día → utilidad bruta → exportar CSV y PDF.
**Narración:** "Reportes por día con costo, comisión y utilidad. Se exportan a Excel o
PDF para el contador."

### Escena 15 — Respaldo y restauración (35 s)
**Haces:** Ajustes → Crear respaldo → muestra "Copia local verificada" → tarjeta de recuperación.
**Narración:** "Cada día respalda solo, y se puede cifrar con una clave que solo tiene el
dueño. Si se pierde el equipo, se restaura en otro con la tarjeta."

### Escena 16 — Usuarios y permisos (30 s)
**Haces:** entras como empleado: no ve costos, no ve utilidades, no puede anular.
**Narración:** "El empleado vende y cobra, pero no ve costos ni utilidades, y no puede
anular ventas ni cerrar caja."

### Escena 17 — Cierre (15 s)
**Pantalla:** logo + "POSale · $5,900 instalación única · soporte $400/mes · 30 días de prueba".
**Narración:** "POSale. Vende rápido, controla tus fiados y cierra tu caja con
confianza, incluso sin internet."

## 4. Pieza B — Corte de 60 s

Solo escenas 2, 3 y 14, con texto grande y sin narración (música suave):

1. Inicio: "Todo el día en una pantalla" (10 s).
2. Venta en efectivo con cambio (25 s).
3. Reportes: utilidad del día (15 s).
4. Cierre con logo y teléfono (10 s).

## 5. Pieza C — Manuales por módulo

Un video por módulo, sin introducción comercial, grabado con datos demo y narración
en segunda persona:

| Video | Escenas base | Duración |
|---|---|---|
| Vender y cobrar | 3, 4, 5, 7, 8 | 3 min |
| Inventario y compras | 9, 10, 11 | 3 min |
| Clientes y fiado | 6 | 2 min |
| Caja, gastos y corte | 12, 13 | 3 min |
| Reportes | 14 | 2 min |
| Respaldos y restauración | 15 | 2 min |
| Usuarios y permisos | 16 | 2 min |
| Instalación Windows | nueva toma del instalador | 4 min |
| Instalación Android | nueva toma en tablet | 3 min |

Se enlazan desde `manual-dueno.md`, `manual-cajero.md` e `instalacion-android.md`.

## 6. Revisión antes de publicar

- [ ] No aparece ningún nombre, teléfono o saldo real.
- [ ] Los totales que se dicen coinciden con los de pantalla.
- [ ] No hay notificaciones, ni cursor perdido, ni pantallas en blanco.
- [ ] Se entiende sin audio (texto en pantalla en cada escena).
- [ ] El video comercial no muestra la ruta de datos ni la versión del esquema.
- [ ] Cada video de manual termina con "si algo no cuadra, no lo arregles a mano: llama a soporte".

## 7. Nombres de archivo

```
POSale-demo-1.0.0.mp4
POSale-corte-60s-1.0.0.mp4
POSale-manual-vender-1.0.0.mp4
POSale-manual-inventario-1.0.0.mp4
POSale-manual-fiado-1.0.0.mp4
POSale-manual-caja-1.0.0.mp4
POSale-manual-reportes-1.0.0.mp4
POSale-manual-respaldos-1.0.0.mp4
POSale-manual-usuarios-1.0.0.mp4
POSale-manual-instalacion-windows-1.0.0.mp4
POSale-manual-instalacion-android-1.0.0.mp4
```
