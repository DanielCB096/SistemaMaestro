# Estilo Maestro — mejoras después de la instalación

- **Fecha:** 2026-11-30
- **Versión probada:** 0.3.1 instalada en `C:\EstiloMaestro`
- **Origen:** recorrido completo de instalación limpia, demo y panel del dueño

## Lo que la instalación reveló y ya se corrigió

| Hallazgo | Corrección |
|---|---|
| El ejecutable no abría el navegador | Se abre solo; `--no-browser` para soporte |
| Arrancaba con “Dueño” y “Estilista 1” como si fueran reales | Configuración inicial obligatoria con nombre del negocio, dueño y PIN |
| El catálogo de ejemplo no se podía quitar | Casilla para empezar limpio; se borran los datos de muestra |
| Sin servicios, la agenda mostraba un selector vacío | Guía “Aún no hay servicios” con botón a Ajustes |
| Se podía guardar un turno sin servicio | El turno exige un servicio activo |
| Ajustes vacío no explicaba nada | “Sin servicios todavía”, “Sin productos todavía” |
| Doble clic abría una segunda instancia y fallaba | Segunda instancia abre el navegador y sale |
| Puerto ocupado mostraba una traza | Mensaje claro en español |
| Sin icono en la pestaña | `favicon.svg` |
| Cerrar caja se podía intentar sin PIN | Botón deshabilitado hasta capturar el PIN |

## Pendientes priorizados

### P1 — Para poder operar una semana real

| # | Mejora | Por qué | Esfuerzo | Criterio |
|---|---|---|---|---|
| 1 | **Directorio de clientes** con historial de visitas y teléfono | Hoy el nombre se escribe en cada turno; el dueño no puede ver “la última vez que vino” | M | Buscar por nombre o teléfono y ver sus últimos 10 servicios |
| 2 | **Reposición de productos** y aviso de stock bajo | Solo se captura stock inicial; no hay forma de reabastecer | S | Entrada de stock con motivo y aviso cuando queda ≤3 |
| 3 | **Reporte semanal/mensual** por empleado y servicio, con exportación | Solo existe el día; el dueño necesita ver la semana | M | Ventas, comisiones y ticket promedio de un rango |
| 4 | **Respaldo automático diario** | Hoy el respaldo es manual | S | Un respaldo por día al abrir y aviso si falla |

### P2 — Calidad de operación

| # | Mejora | Por qué | Esfuerzo |
|---|---|---|---|
| 5 | Validar **empalme de turnos** por empleado | Se pueden agendar dos clientes a la misma hora | S |
| 6 | **Propinas y descuentos** por venta | Común en barbería; hoy no existen | M |
| 7 | **Cancelar turno con motivo** y registrar quién | Hoy se cancela sin rastro | S |
| 8 | **Recordatorio local** de turnos (sin API de WhatsApp) | Reduce ausencias | M |
| 9 | **Recuperación de PIN** con procedimiento de soporte | Si se olvida, hoy no hay salida desde la app | S |
| 10 | **Historial de ventas** de varios días con reimpresión | Solo se ve el día actual | S |

### P3 — Distribución y soporte

| # | Mejora | Por qué | Esfuerzo |
|---|---|---|---|
| 11 | **Icono del ejecutable** y acceso directo | La app se ve genérica | S |
| 12 | **Bandeja del sistema** o servicio Windows | Cerrar la consola apaga el sistema | M |
| 13 | **Inno Setup** con accesos directos | El piloto va por USB; después hará falta instalador | M |
| 14 | **Prueba con impresora térmica física** de 58 mm | El ticket está probado en pantalla, no en papel | S |
| 15 | **Firma de código** | Solo cuando las ventas la justifiquen | L |

## Recomendación

Antes de agregar propinas o recordatorios, construir **clientes + reposición +
reporte semanal**. Son los tres huecos que un dueño nota en la primera semana y
los que más soporte evitan.

## Lo que no se debe hacer todavía

- Multi-sucursal, nube, app para estilistas o reservas en línea.
- CFDI, nómina o inventario por mililitro.
- Release público o MSI antes de las 4 preventas.
