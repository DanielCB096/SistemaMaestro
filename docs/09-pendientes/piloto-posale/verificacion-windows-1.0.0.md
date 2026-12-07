# Verificación manual en Windows — POSale 1.0.0

Objetivo: cerrar las verificaciones marcadas "pendiente" en
`SistemaTienda/docs/07-pruebas/plan-de-pruebas.md` y las pruebas C1, C2, C3 y C5 del
piloto, sobre el paquete real (no sobre el build de desarrollo).

**Marca:** `OK` pasa, `FALLA` no cumple, `N/A` no aplica a esta tienda.
Toda `FALLA` se anota en `registro-incidencias.md` con hora y pantalla.

## 0. Preparación

1. Instala el paquete en una carpeta limpia:

   ```powershell
   powershell -ExecutionPolicy Bypass -File scripts\h5-instalar.ps1 `
     -Paquete "C:\proyectos\proyectos\tienda\dist\POSale-1.0.0-win-x64.zip" `
     -Destino "C:\POSale-pruebas"
   ```

2. Carga datos realistas (53 productos, 6 clientes, 5 proveedores, ventas y gastos):

   ```powershell
   dotnet run --project SistemaTienda\SistemaTienda.Semilla -- `
     --db "%LOCALAPPDATA%\SistemaTienda\com.sistematienda.tienda\Data\tienda.db" `
     --escenario demo --reset --forzar
   ```

   No se puede usar `--escenario demo` sobre la base real de un cliente: la
   herramienta se niega salvo `--forzar`. Úsalo solo en el equipo de pruebas.

3. Para repetir una prueba desde cero: cierra la app y vuelve a ejecutar el comando
   del punto 2.

PIN del escenario demo: el que imprimió el comando (por defecto `1234` para el dueño).

## A. Arranque, imagen y licencia

| # | Paso | Esperado | Resultado |
|---|---|---|---|
| A1 | Abre la app desde el acceso directo | Ventana "POSale", sin consola negra | |
| A2 | Pantalla de acceso | Logo, nombre de la tienda y campo PIN | |
| A3 | PIN incorrecto 5 veces | Bloqueo 3 minutos y aviso, se mantiene al reiniciar | |
| A4 | Entra con PIN correcto | Inicio con fecha en español y rol | |
| A5 | Inicio, aviso de licencia | "Quedan N día(s) de prueba"; ninguna venta bloqueada | |
| A6 | Ajustes → Licencia | Estado, días restantes y botón para cargar `.poslic` | |
| A7 | Deja la app 20 minutos sin uso | Bloqueo por inactividad según configuración (2–15 min) | |
| A8 | Abre la app dos veces | Aviso de instancia única, no dos ventanas | |

## B. Venta

| # | Paso | Esperado | Resultado |
|---|---|---|---|
| B1 | Vender: busca "arroz" sin acentos y con acentos | Encuentra producto; tolera mayúsculas | |
| B2 | Escribe el código `7501000000001` + Enter | Agrega el producto | |
| B3 | Cambia cantidad con + y − | Subtotal y total se recalculan | |
| B4 | Cobro en efectivo con $100 | Cambio correcto | |
| B5 | Venta con tarjeta | Suma comisión 3.5% y no la cobra al cliente | |
| B6 | Venta mixta (efectivo + tarjeta) | Reparte y cuadra el total | |
| B7 | Descuento por producto en % | Requiere permiso de dueño/encargado y baja el total | |
| B8 | Descuento por producto en monto | Reparte por línea, IVA neto correcto | |
| B9 | Descuento a toda la venta | Aplica al total y queda en el ticket | |
| B10 | Ticket: QR y compartir | Genera imagen y texto; totales coinciden | |
| B11 | Imprime ticket en impresora térmica | Sale con acentos y corte de papel | |
| B12 | Venta a fiado con cliente con límite | Respeta el límite y suma al saldo | |
| B13 | Venta a fiado sin límite (0) | Permite sin tope | |

## C. Tickets en espera

| # | Paso | Esperado | Resultado |
|---|---|---|---|
| C1 | Agrega 2 productos y "Guardar en espera" | Carrito vacío y contador "En espera 1" | |
| C2 | Cierra la app y ábrela | El ticket sigue en espera | |
| C3 | Retoma el ticket | Productos y cantidades intactos; **no** reservó stock | |
| C4 | Cambia el precio del producto en Inventario y retoma | Avisa que el precio cambió y recalcula | |
| C5 | Llega a 10 tickets en espera | Rechaza el 11 con mensaje | |
| C6 | Cobra un ticket en espera | Venta atómica y el ticket desaparece de la lista | |

## D. Anulación y reembolso

| # | Paso | Esperado | Resultado |
|---|---|---|---|
| D1 | Ventas → toca una venta → Anular (`ANULAR`) | Pide confirmación escribiendo la palabra | |
| D2 | Anula venta en efectivo | Devuelve stock y genera retiro de caja por el reembolso | |
| D3 | Anula venta con tarjeta | Reembolso por tarjeta, sin mover efectivo | |
| D4 | Anula venta mixta | Reembolso por partes, cada método por separado | |
| D5 | Intenta anular con rol empleado | No permitido | |
| D6 | Revisa Caja e Inicio tras anular | "Anulaciones" y efectivo esperado cuadran | |

## E. Inventario

| # | Paso | Esperado | Resultado |
|---|---|---|---|
| E1 | Alta de producto con código repetido | Rechaza con mensaje claro | |
| E2 | Registrar entrada 10 pzas con costo nuevo | Sube stock y actualiza costo con la casilla marcada | |
| E3 | Registrar entrada conservando el costo | Stock sube, costo no cambia | |
| E4 | Merma de 1 pieza | Baja stock y queda en movimientos | |
| E5 | Ajuste de stock con motivo | Stock al valor capturado y movimiento registrado | |
| E6 | Ver movimientos | Historial con fecha, tipo, usuario y delta | |
| E7 | Importar CSV con una fila buena, un duplicado y una inválida | Vista previa antes de guardar, guarda la buena y reporta las otras por línea | |
| E8 | Revertir el lote importado | Quita solo lo del lote, con reporte | |
| E9 | Descargar plantilla CSV | Encabezados correctos | |
| E10 | Producto con stock bajo | Aparece en "Stock bajo" de Inicio e Inventario | |

## F. Clientes y fiado

| # | Paso | Esperado | Resultado |
|---|---|---|---|
| F1 | Alta de cliente con teléfono | Aparece en el directorio | |
| F2 | Filtro "con saldo" | Solo deudores | |
| F3 | Abono parcial | Baja el saldo y aparece en Caja | |
| F4 | Estado de cuenta | Ventas, abonos y saldo en orden | |
| F5 | Límite de crédito excedido | Bloquea nueva venta a fiado | |
| F6 | Baja lógica del cliente | Ya no se vende a fiado; conserva saldo e historial | |
| F7 | Abono a cliente inactivo | Permitido para liquidar | |
| F8 | Reactivación | Vuelve a operar | |

## G. Proveedores y compras

| # | Paso | Esperado | Resultado |
|---|---|---|---|
| G1 | Alta de proveedor | Aparece en el directorio | |
| G2 | Compra con 2 productos y costo nuevo | Sube stock, guarda lote y actualiza costo | |
| G3 | Pago a proveedor en efectivo | Descuenta de caja y baja el saldo | |
| G4 | Pago con transferencia | Baja el saldo sin mover efectivo | |
| G5 | Estado de cuenta del proveedor | Compras, pagos y saldo correctos | |
| G6 | Baja lógica y reactivación | Igual que clientes | |

## H. Gastos

| # | Paso | Esperado | Resultado |
|---|---|---|---|
| H1 | Gasto pagado del efectivo de la caja | Baja el efectivo esperado | |
| H2 | Gasto con otra fuente (transferencia) | No mueve la caja | |
| H3 | Editar un gasto del día | Cambia monto y concepto | |
| H4 | Cerrar corte y editar un gasto anterior | Bloqueado con mensaje | |
| H5 | Gasto sin concepto o monto 0 | Rechazado | |

## I. Caja y corte

| # | Paso | Esperado | Resultado |
|---|---|---|---|
| I1 | Ingreso de efectivo | Sube el esperado | |
| I2 | Retiro de efectivo | Baja el esperado y pide motivo | |
| I3 | Conteo por billetes y monedas | Total del conteo y desglose guardado | |
| I4 | Cierre con diferencia $0.00 | Cierra sin pedir justificación | |
| I5 | Cierre con diferencia ≠ 0 | Exige justificación | |
| I6 | Historial de cortes | Últimos cortes con desglose consultable | |
| I7 | Abre nuevo periodo | Fondo inicial correcto y esperado reiniciado | |
| I8 | Intenta vender con caja cerrada | Comportamiento esperado documentado (abre periodo o avisa) | |

## J. Reportes

| # | Paso | Esperado | Resultado |
|---|---|---|---|
| J1 | Reporte por día | Total, costo+comisión y utilidad bruta por día | |
| J2 | Filtro por rango de fechas | Solo el rango | |
| J3 | Productos y categorías más vendidos | Orden y totales correctos | |
| J4 | Desglose por método de pago | Efectivo, tarjeta, mixto y fiado cuadran con Caja | |
| J5 | Comparación entre periodos | Variación en pesos y % | |
| J6 | Exportar CSV | Abre en Excel; valores con acentos y sin fórmulas | |
| J7 | Exportar PDF | Legible, con fecha y totales | |
| J8 | Ventas: Desde/Hasta, Hoy, Este mes | Lista filtrada y total del rango | |

## K. Respaldos y restauración

| # | Paso | Esperado | Resultado |
|---|---|---|---|
| K1 | Ajustes → Crear respaldo | Archivo creado y "Copia local verificada" | |
| K2 | Respaldo automático por días | Al abrir la app respalda si toca | |
| K3 | Cifrado de respaldos activo | Respaldo ilegible sin clave; tarjeta de recuperación guardada | |
| K4 | Restaurar con clave en el mismo equipo | Datos vuelven y la app reinicia | |
| K5 | Restaurar sin clave | Rechaza con mensaje claro | |
| K6 | Paquete de soporte cifrado | Se genera y se abre con la clave | |
| K7 | Restaurar en otro equipo (C2) | Funciona con la tarjeta; PIN y datos intactos | |

## L. Usuarios y permisos

| # | Paso | Esperado | Resultado |
|---|---|---|---|
| L1 | Crear encargado y empleado con PIN propio | Ambos entran | |
| L2 | Empleado ve Inventario | No ve costos ni valorizado | |
| L3 | Encargado sin `VerCostos` | Tampoco ve costos | |
| L4 | Concede `VerCostos` al encargado | Los ve sin reiniciar | |
| L5 | Empleado intenta gasto, corte y anulación | Rechazado con mensaje | |
| L6 | Cambia el PIN del dueño | El anterior deja de funcionar | |

## M. Instalación, actualización y energía

| # | Paso | Esperado | Resultado |
|---|---|---|---|
| M1 | Instalación en PC sin SDK (.NET no instalado) | Abre sin pedir runtime (C1) | |
| M2 | Actualización 1.0.0 → 1.0.1 con `h5-instalar.ps1` | Respalda, actualiza y conserva datos | |
| M3 | `-Revertir` | Vuelve a 1.0.0 con los datos del respaldo | |
| M4 | Corte de energía durante una venta (C3) | Al reiniciar no hay venta a medias ni stock inconsistente | |
| M5 | Corte de energía durante el respaldo | El respaldo anterior sigue válido | |
| M6 | Corte durante la migración de esquema | La app restaura sola o avisa sin arrancar dañada | |
| M7 | Borra `logs/` y provoca un error | Se recrea `logs/errores.log` con el detalle | |

## N. Uso sin ayuda (C5)

| # | Paso | Esperado | Resultado |
|---|---|---|---|
| N1 | El dueño hace una venta sin indicaciones | Lo logra en menos de 2 minutos | |
| N2 | Registra un gasto y hace el corte | Lo logra sin ayuda | |
| N3 | Hace un respaldo y lo encuentra | Sabe dónde quedó | |
| N4 | Restaura una copia | Lo logra con la tarjeta | |
| N5 | Anota dudas en una hoja | Cada duda = hueco de manual o de interfaz | |

## Cierre

- Pruebas: ____ / ____ OK, ____ fallas, ____ N/A.
- Fecha: __________  Equipo: ______________________  Versión: 1.0.0
- Fallas abiertas: __________________________________________________
- Con esto se cierran del plan de pruebas: T18, T19, T21, T22, T23, T24, T25, T37,
  T38, T39 y las pruebas C1, C2, C3, C5 del piloto.

## Resultados de la corrida del 2026-12-06 (automatizada)

Método: automatización de la ventana real de Windows (UI Automation) sobre el paquete
instalado en `C:\POSale-pruebas` con datos demo. Script: `scripts/verificacion-ui.ps1`.

| Punto | Resultado | Evidencia |
|---|---|---|
| A2/A4 Acceso con PIN | OK | Entra como Dueño |
| A5/A6 Licencia | OK | "Quedan 30 día(s) de prueba"; sección Licencia en Ajustes |
| B1 Búsqueda sin acentos | OK | "azucar" encuentra Azúcar 1 kg |
| B2 Escaneo por código | OK | Código 7501000000001 agrega Arroz |
| B2b Producto agotado | OK | Bloquea con "No hay stock disponible (stock 0)" |
| B4 Efectivo con cambio | OK | Venta #25, cambio .00 |
| B5 Tarjeta | OK | Venta #26, comisión .98 descontada de utilidad |
| B6 Mixta | OK | Venta #27,  efectivo +  tarjeta, suma validada |
| B7 Descuento por producto | OK | 10% en Sal 1 kg: total .60 |
| B9 Descuento a toda la venta | OK | 20%: total .20 |
| B10 Ticket con QR | OK | Totales, IVA y métodos coinciden |
| C1-C3 Tickets en espera | OK | Se guarda, sobrevive al cierre de la app, retoma sin reservar stock (Azúcar 58) |
| D1-D2 Anulación | OK | Pide motivo y luego "ANULAR"; stock devuelto |
| D2b Reembolso en efectivo | OK | Retiro de caja -.00 visible en Caja |
| E2 Entrada con costo nuevo | OK | Stock 49→59, costo .00→.50, total .00 |
| E4 Merma | OK | Stock 59→58, costo perdido .50 |
| J1-J8 Reportes | OK | Utilidad bruta/neta, métodos, categorías, ventas por día, rango |
| J6 CSV | OK (con reserva) | Archivo correcto; ver hallazgo F-2 |
| J7 PDF | OK (con reserva) | PDF generado; ver hallazgo F-2 |
| K1 Respaldo manual | OK | `tienda-20261206-171550-manual.db` (300 KB) |

### Hallazgos

**F-1 — La versión visible decía "POSale 0.1". CORREGIDO en 1.0.1.**
`AjustesPage.xaml` tenía el texto fijo. Ahora la pantalla lee la versión publicada y
muestra "POSale 1.0.1" (verificado en la corrida del paquete 1.0.1).

**F-2 — Exportar CSV/PDF usaba "compartir". CORREGIDO en 1.0.1.**
En Windows el archivo se guarda en `Descargas` y la app avisa la ruta; en Android sigue
compartiendo. Verificado: `C:\Users\PC\Downloads\reporte-utilidad-20261206-172844.csv`
y el PDF equivalente, con aviso "Se guardó en: …".

**O-1 — Ticket en espera retomado sigue en la lista** con la nota "Retomado por ti (sin
cobrar)" hasta que se cobra. Es correcto, pero debe explicarse en el manual del cajero.

### Pendiente de una pasada manual (no se puede automatizar bien)

- Impresión de ticket: **la función no existe** (ver G-1 en `estado-2026-12-06.md`).

## Resultados de la pasada manual del 2026-12-06

| Punto | Resultado |
|---|---|
| I4 Cierre de corte con diferencia $0.00 | OK: Corte #2, esperado $905.50, contado $905.50, siguiente periodo con $905.50 |
| I5-I7 Historial y nuevo periodo | OK: Corte #2 en historial con rango; periodo nuevo desde las 18:02 con 0 ventas |
| L1 Encargada entra | OK: rol Encargado, sin pestaña Reportes |
| L2-L3 Sin costos | **FALLABA**: mostraba valorizado y costo. Corregido (F-3) y verificado |
| L5 Empleado no anula | OK: en el detalle solo "Ver ticket" y "Cerrar" |
| L1 Empleado sin costos | OK tras F-3; además sin Caja, Reportes, Clientes, Proveedores ni Gastos |
| K4 Restaurar respaldo | OK: revierte al estado del respaldo y guarda `antes-restaurar.db` |
| E7 Importar CSV con filas buenas y malas | OK (tras F-5): vista previa con 1 válida y 2 omitidas por fila; lote #1 |
| E8 Revertir lote | OK: "1 producto(s) desactivados y su stock devuelto"; valorizado vuelve a $22,442 |
| E7b Importar XLSX | OK: 2 productos, lote #2, sin filas omitidas |

**F-5 (corregido en 1.0.1).** Importar catálogo abortaba con `COMException`: el selector
de WinRT no funciona en esta app sin empaquetar. Ahora usa el mismo explorador propio que
ya se usaba para restaurar respaldos (`SelectorRespaldoPage`, generalizado por
extensiones) y en Android sigue con el selector del sistema.

**F-3 (corregido en 1.0.1).** `InventarioPage` no consultaba `VerCostos`; ahora oculta
valorizado, costo y valor en inventario sin el permiso. Nota de alcance: quien registra
una entrada o una merma sigue viendo el costo de ese producto, porque la operación lo
necesita; el catálogo y los reportes respetan el permiso.
