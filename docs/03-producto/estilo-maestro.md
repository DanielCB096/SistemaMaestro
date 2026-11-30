# Estilo Maestro

**Tipo:** cuarto producto de la suite.
**Estado:** congelado en 0.6.0 el 2026-11-30 hasta completar validación de campo (0 visitas, 0 preventas); pendiente validación de campo y piloto.
**Repositorio:** <https://github.com/DanielCB096/estilo-maestro>
**Commit del MVP:** `8f186d8`, tag `v0.6.0`; CI verde.
**Distribución:** sin release público ni MSI; paquete de piloto por USB ([debate](debate-release-2026-11-30.md)).
**Siguiente paso:** validación de campo ([decisión](debate-cierre-2026-11-30.md)); 2 preventas para reanudar código.
**Instalación de prueba:** `C:\EstiloMaestro`, datos en `%LocalAppData%\EstiloMaestro`.
**Nicho inicial:** barberías y estéticas establecidas, de 4 a 8 estaciones y con PC en recepción.

## Problema

- Comisiones calculadas a mano y discutidas cada quincena.
- Caja que no cuadra y robo hormiga de productos.
- Turnos anotados en papel o WhatsApp, sin historial.
- Software en la nube que deja de cobrar cuando falla el internet.

## Alcance del MVP

1. Configuración inicial: negocio, dueño y PIN; catálogo de ejemplo opcional.
2. Agenda del día por empleado, con cliente y servicio, sin empalmes y con cancelación motivada.
3. Clientes con teléfono, notas, visitas, total e historial de ventas.
4. Cobro de servicios y productos con folio, descuento, propina y ticket.
5. Comisión automática por línea, reporte por periodo y liquidación.
6. Caja con fondo, gastos, retiros y corte con diferencia.
7. Reposición de stock con motivo y aviso de stock bajo.
8. Reportes por rango con desglose por empleado, servicio y día; CSV.
9. PIN de dueño (PBKDF2-SHA256) para cerrar caja y liquidar comisiones.
10. Ticket térmico de 32 columnas con nombre del negocio configurable.
11. Recordatorio del próximo turno y avisos opcionales del navegador.
12. Código de recuperación de PIN de 8 dígitos.
13. Respaldo automático diario y respaldo manual verificado.
14. Licencia y `health.json` del núcleo.

## Reglas

- Dinero en centavos enteros.
- Venta atómica: venta, líneas, stock y turno en una transacción.
- Servicio: cantidad 1. Producto: limitado por stock.
- La comisión se congela en la venta.
- Un día solo puede tener un corte cerrado.
- La licencia nunca bloquea.

## Stack

- ASP.NET Core `net10.0` + SQLite + React/Vite.
- Mismo patrón que Taller: servicio local, front compilado y API.
- Núcleo `sistema-maestro-core` 0.4.0 como submódulo.

## Lo que no incluye

- Reservas en línea, recordatorios por API de WhatsApp, app para estilistas.
- Sincronización multi-dispositivo o nube.
- Lealtad, nómina, CFDI o inventario avanzado.
- Integración de Odoo, ERPNext o Cal.com.

## Validación pendiente

Guion y criterios en [estilo-validacion.md](../09-pendientes/estilo-validacion.md).


Antes de vender:

- 15 visitas a estéticas/barberías con 4+ estaciones y PC.
- Maqueta o demo con comisiones reales y ticket térmico.
- Meta: 4 preventas con $500 de anticipo.
- Cancelar si hay menos de 4 anticipos o más de 70% sin PC en recepción.

## Métricas del MVP

- 35 pruebas de reglas en verde.
- Venta de $400 con comisión de $106 verificada en vivo.
- Corte de $850 esperado y contado con diferencia $0.
- PIN configurado; corte sin PIN rechazado y con PIN aceptado.
- Ticket generado con folio, líneas y total; impresión desde el navegador.
- `health.json` y `estilo.json` publicados para el panel.
- Instalación limpia: guía para agregar el primer servicio y estados vacíos.
- Migración de 0.5.0 a 0.6.0 con datos existentes: ventas, clientes y caja intactas.
- Venta con descuento de $30 y propina de $20: total $140, comisión $48.
- Ticket con subtotal, descuento, propina y total.
- Recordatorio del próximo turno en la agenda.
- Código de recuperación mostrado una vez; PIN restablecido con él.
- Respaldo diario: se crea uno al abrir y no se duplica en el mismo día.
- Empalme rechazado: 17:30 contra un turno de 17:00; 20:00 permitido.
- Cancelación con motivo y responsable; el horario queda libre.
- Cliente Carlos Ramírez con historial de venta y cita ligada.
- Reposición de Peine de madera de 2 a 5 y aviso de stock bajo.
- Reporte del día con ventas, comisiones, empleado, servicio y CSV.
- Panel del dueño: Estilo Maestro en verde con versión 0.6.0 y respaldo verificado.
