# Estilo Maestro — mejoras después de la instalación

> **Desarrollo congelado en 0.6.0.** No se implementa nada de esta lista hasta
> tener **2 preventas cobradas**. La prioridad es la [bitácora de 5 visitas](estilo-bitacora-5-visitas.md).

- **Fecha:** 2026-11-30
- **Versión probada:** 0.6.0 instalada en `C:\EstiloMaestro`
- **Actualizado:** 2026-11-30; flujo diario completo, descuentos, propinas, recordatorios y recuperación de PIN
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

## Completado en 0.5.0

| Mejora | Evidencia |
|---|---|
| **Respaldo automático diario** | Un respaldo al abrir; el segundo arranque del día no duplica |
| **Validación de empalmes** | 17:30 contra turno de 17:00 rechazado; 20:00 permitido |
| **Cancelar con motivo y responsable** | Turno cancelado visible en agenda y horario liberado |
| **Migración con datos existentes** | 0.4.0 → 0.5.0 conservó ventas, clientes y caja |

## Completado en 0.6.0

| Mejora | Evidencia |
|---|---|
| **Descuento y propina** | Venta de $150 con $30 de descuento y $20 de propina: total $140, comisión $48 |
| **Recordatorio del próximo turno** | Banner en agenda con cliente, servicio y hora |
| **Recuperación de PIN** | Código de 8 dígitos mostrado una vez; PIN restablecido y validado |
| **Migración con datos existentes** | 0.5.0 → 0.6.0 conservó ventas, clientes y caja |

## Pendientes priorizados

### P1 — Antes de vender

| # | Mejora | Por qué | Esfuerzo | Criterio |
|---|---|---|---|---|
| 1 | **Validación de campo** | 4 preventas deciden si el producto se queda | S | 15 visitas y 4 anticipos de $500 |

### P2 — Calidad de operación

| # | Mejora | Por qué | Esfuerzo |
|---|---|---|---|
| 2 | **Historial de ventas** de varios días con reimpresión | Solo se ve el día actual | S |
| 3 | **Multi-estación** en la misma PC o tablet | Varias recepcionistas o cajas | L |
| 4 | **Descuento con PIN** | Evitar descuentos sin autorización | S |

### P3 — Distribución y soporte

| # | Mejora | Por qué | Esfuerzo |
|---|---|---|---|
| 5 | **Icono del ejecutable** y acceso directo | La app se ve genérica | S |
| 6 | **Bandeja del sistema** o servicio Windows | Cerrar la consola apaga el sistema | M |
| 7 | **Inno Setup** con accesos directos | El piloto va por USB; después hará falta instalador | M |
| 8 | **Prueba con impresora térmica física** de 58 mm | El ticket está probado en pantalla, no en papel | S |
| 9 | **Firma de código** | Solo cuando las ventas la justifiquen | L |

## Recomendación

El flujo diario y los controles de dueño ya están completos. Lo que sigue no es
más producto: es **validación de campo**. Llevar el paquete 0.6.0 a 15 barberías,
conseguir 4 anticipos de $500 y anotar fricciones reales.

Si la validación avanza, el siguiente bloque técnico es **historial de ventas de
varios días + descuento con PIN**, y después multi-estación. Sin preventas no se
justifica Inno Setup ni firma de código.

## Lo que no se debe hacer todavía

- Multi-sucursal, nube, app para estilistas o reservas en línea.
- CFDI, nómina o inventario por mililitro.
- Release público o MSI antes de las 4 preventas.
