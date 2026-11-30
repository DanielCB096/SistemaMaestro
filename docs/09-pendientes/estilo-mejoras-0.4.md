# Estilo Maestro — mejoras después de la instalación

- **Fecha:** 2026-11-30
- **Versión probada:** 0.4.0 instalada en `C:\EstiloMaestro`
- **Actualizado:** 2026-11-30; clientes, reposición y reportes ya implementados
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

## Completado en 0.4.0

| Mejora | Evidencia |
|---|---|
| **Directorio de clientes** con visitas, total e historial | Cliente Carlos Ramírez con venta y cita ligadas |
| **Reposición de productos** con stock bajo | Peine de madera de 2 a 5; aviso ≤ 3 |
| **Reporte por periodo** con empleado, servicio, día y CSV | Reporte del día con $510 y $96 de comisión |
| **Migración con datos existentes** | 0.3.1 → 0.4.0 conservó la venta E-000001 y la caja |

## Pendientes priorizados

### P1 — Para poder operar una semana real

| # | Mejora | Por qué | Esfuerzo | Criterio |
|---|---|---|---|---|
| 1 | **Respaldo automático diario** | Hoy el respaldo es manual | S | Un respaldo por día al abrir y aviso si falla |
| 2 | **Recordatorio local de turnos** | Reduce ausencias sin depender de WhatsApp | M | Aviso en la agenda del día y del siguiente |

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

El siguiente bloque debería ser **respaldo automático diario + validación de
empalme de turnos + cancelar con motivo**. Son cambios pequeños que evitan
pérdidas y pleitos; después, propinas y recordatorios.

La validación de campo con 15 visitas y 4 preventas sigue siendo la puerta para
el release público, no una función más.

## Lo que no se debe hacer todavía

- Multi-sucursal, nube, app para estilistas o reservas en línea.
- CFDI, nómina o inventario por mililitro.
- Release público o MSI antes de las 4 preventas.
