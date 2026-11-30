# Changelog

## 2026-11-30 - POSale 1.0.0 piloto en draft

- Paquete POSale 1.0.0 win-x64 generado (112.7 MB) y adjunto como release draft `v1.0.0-piloto`.
- No es público; solo accesible con permisos del repositorio `tienda`.
- SHA-256 documentado en el handoff para casa.
- Prueba en Windows limpio queda pendiente en casa.


## 2026-11-30 - Panel 0.3.0 y handoff

- Panel 0.3.0: paquete de soporte ZIP con salud saneada, diagnóstico y equipo.
- Sin clientes, folios, rutas locales ni ventas; 11 pruebas.
- Paquete POSale preparado desde el script; prueba limpia y respaldo Centro Fit en casa.
- Handoff con pasos exactos en `docs/09-pendientes/handoff-casa.md`.


## 2026-11-30 - Iniciativa 2027: blindaje y piloto

- ChatGPT, Claude y Gemini: no abrir un quinto vertical; asegurar Centro Fit y validar POSale.
- Elegida "Blindaje y piloto": respaldo SQL Server, restauración, ZIP de soporte, instalación POSale y hoja de piloto.
- Estilo y Taller quedan congelados. Sin MSI ni actualizador.
- El respaldo se implementa y prueba en la PC de casa por falta de SQL Server aquí.


## 2026-11-30 - Estilo Maestro congelado en 0.6.0

- ChatGPT, Claude y Gemini: detener el desarrollo y validar en campo.
- No se implementan historial multi-día, descuento con PIN ni multi-estación.
- Sin MSI ni release público; se usa el paquete 0.6.0 por USB.
- Se reanuda código con 2 preventas de $500; bitácora de 5 visitas lista.


## 2026-11-30 - Estilo Maestro 0.6.0

- Descuento y propina por venta; comisión sobre el neto y ticket detallado.
- Recordatorio del próximo turno y avisos opcionales del navegador.
- Código de recuperación de PIN de 8 dígitos; se muestra una sola vez.
- Esquema v5; 35 pruebas; migración verificada desde 0.5.0.
- Tag `v0.6.0`.


## 2026-11-30 - Estilo Maestro 0.5.0

- Respaldo automático diario al abrir; no duplica el del mismo día.
- Agenda rechaza empalmes por empleado según la duración del servicio.
- Cancelar exige motivo y responsable; el turno libera el horario.
- Esquema v4; 30 pruebas; migración verificada desde 0.4.0.
- Tag `v0.5.0`.


## 2026-11-30 - Estilo Maestro 0.4.0

- Clientes con historial, visitas y total; turnos y ventas ligados al cliente.
- Reposición de stock con motivo y aviso de stock bajo.
- Reportes por rango con desglose por empleado, servicio y día; exportación CSV.
- Esquema v3; 24 pruebas; migración verificada desde 0.3.1 con ventas existentes.
- Tag `v0.4.0`.


## 2026-11-30 - Estilo Maestro 0.3.1 instalado

- Configuración inicial guiada: negocio, dueño, PIN y catálogo de ejemplo opcional.
- Instalación limpia sin datos de muestra; guía para el primer servicio y estados vacíos.
- El servicio abre el navegador, evita segunda instancia y avisa si el puerto está ocupado.
- Instalado en `C:\EstiloMaestro`; panel en verde con versión 0.3.1 y respaldo verificado.
- 18 pruebas; tag `v0.3.1`.


## 2026-11-30 - Sin release público de Estilo Maestro

- ChatGPT, Claude y Gemini: 0 de 3 aprueba MSI; 2 de 3 rechaza release público ahora.
- Se arma paquete de piloto por USB con exe, guía, registro y SHA-256.
- El release público espera 15 visitas, 4 preventas e instalación en 2 equipos limpios.


## 2026-11-30 - Estilo Maestro 0.2.0

- PIN de dueño con PBKDF2-SHA256 para cerrar caja y liquidar comisiones.
- Ticket térmico de 32 columnas con nombre del negocio e impresión desde el navegador.
- Lista de ventas del día con reimpresión; 15 pruebas.
- Kit de validación de campo con guion, hoja de preventa y registro de visitas.


## 2026-11-30 - Estilo Maestro 0.1.0

- Cuarto producto: barberías y estéticas con agenda, cobro, comisiones y caja.
- ASP.NET Core + SQLite + React, núcleo 0.4.0; 10 pruebas; publicado como v0.1.1.
- Panel del dueño 0.2.0 con cuatro productos y `estilo.json`.
- ADR-025 y página de producto; validación de campo pendiente.


## 2026-11-30 - Debate del cuarto sistema

- ChatGPT, Claude y Gemini, dos rondas: HVAC, estéticas y lavanderías.
- Recomendación: barberías/estéticas establecidas (4-8 estaciones con PC); HVAC queda como segunda apuesta sin app de campo.
- No integrar Odoo/ERPNext/Cal.com; escribir sobre el stack y validar con 4 preventas antes de codificar.


## 2026-11-30 - Debate de la siguiente rebanada

- ChatGPT, Claude y Gemini, dos rondas: gana "confianza operativa".
- Respaldo verificado de Centro Fit, restauración real y paquete de soporte en un clic.
- Actualizador firmado unificado se pospone; panel sigue de solo lectura.
- Hallazgo: "Verificado" por hash no es "restaurable"; se debe rotular distinto.


## 2026-11-30 - Panel del dueño 0.1.0

- App WPF de solo lectura: semáforo global, tarjetas, avisos y copiar diagnóstico.
- Lee `%ProgramData%\SistemaMaestro\health\` o una carpeta elegida; `instances.json` para rutas propias.
- 8 pruebas; verificado en vivo con el reporte real de Taller y con ejemplos.
- Repo nuevo `panel-dueno`, tag `v0.1.0`; pendiente MSI, icono, firma y piloto.


## 2026-11-30 - Publicación para el panel del dueño

- Núcleo 0.4.0: `HealthPanelRules` (verde/ámbar/rojo/gris) y `HealthPublisher`; 41 pruebas.
- Taller 0.4.1, POSale y Centro Fit publican su estado en `%ProgramData%\SistemaMaestro\health\`.
- Probado en vivo con Taller: `taller.json` con versión, esquema y licencia.
- Siguiente: app Windows de solo lectura.


## 2026-11-30 - Diseño del panel del dueño

- Tres IAs debatieron app Windows, panel LAN y alternativas; se elige app Windows de solo lectura.
- Lee `health.json` de los tres productos, con semáforo, licencia, respaldo y avisos.
- LAN/PWA queda como fase 2 con emparejamiento y HTTPS válido; no en el MVP.
- Diseño y criterios en `docs/03-producto/panel-dueno.md` y ADR-024.


## 2026-11-30 - Los tres productos publican health.json

- POSale escribe `health.json` al arrancar con licencia y último respaldo; 552 pruebas.
- Centro Fit escribe `health.json` al arrancar y expone `/api/health/report`; 181 pruebas.
- Taller ya lo publica desde 0.4.0; el núcleo 0.3.0 es el contrato común.
- Siguiente: panel del dueño de solo lectura con los tres reportes.


## 2026-11-30 - Taller 0.4.0 publica su salud

- Taller escribe `health.json` al arrancar, respaldar e importar licencia; `GET /api/health/report`.
- Reporte con producto, versión, esquema, licencia y último respaldo verificado.
- 36 pruebas; núcleo 0.3.0; primer producto con el contrato de salud.


## 2026-11-30 - Reporte de salud 0.3.0

- Contrato `health.json` con producto, versión, esquema, licencia, último respaldo y avisos.
- CLI `health show/verify/backup`; 29 pruebas en el núcleo. Sin integrar todavía en productos.


## 2026-11-30 - Centro Fit usa el núcleo de licencias

- Centro Fit integra `SistemaMaestro.Core` como submódulo, con `/api/license`, servicio de licencia y página de importación.
- Prueba de 30 días, avisos y permiso `admin.settings`; nunca bloquea accesos ni operación.
- 143 pruebas en GymService. POSale también verifica el manifiesto firmado (550 pruebas).
- Los tres productos del catálogo usan el mismo núcleo de licencias.


## 2026-11-30 - POSale usa el núcleo de licencias

- POSale integra `SistemaMaestro.Core` como submódulo y `LicenciaFirma` como adaptador, conservando el formato `.poslic` y las licencias ya emitidas.
- El núcleo 0.2.3 acepta `firma` legado y fechas ISO con zona; 546 pruebas en POSale y CI con submódulos.
- Centro Fit queda como único producto sin integrar licencias del núcleo.


## 2026-11-30 - Manifiesto de versión 0.2.0 en el núcleo

- Manifiesto firmado con producto, versión, esquema, URL, SHA-256, canal y notas.
- CLI `manifest create`/`verify` y evaluador de actualización con respaldo por esquema.
- Núcleo multi-target `net8.0;net10.0`; 22 pruebas. Sin integrar todavía en productos.


## 2026-11-30 - Licencias del núcleo integradas en Taller 0.3.0

- Taller usa `SistemaMaestro.Core` como submódulo: prueba de 30 días, licencia `.sml`, aviso de soporte y licencia inválida sin bloquear.
- 34 pruebas en Taller y CI con submódulos; POSale/Centro Fit siguen con su licencia actual.


## 2026-11-30 - Núcleo delgado: licencias compartidas

- Primer repositorio del núcleo (`sistema-maestro-core`) con licencias offline firmadas, compatibilidad con POSale y CLI de emisión.
- 13 pruebas, CLI y paquete NuGet como artefacto de CI en <https://github.com/DanielCB096/sistema-maestro-core>; sin integrar todavía en productos.
- Decisión y alcance en ADR-021; siguiente rebanada: manifiesto de versión.


## 2026-11-30 - Taller pausado tras el MVP 0.2.0

- Taller & Servicio Express queda funcional en `v0.2.0` (aprobación de cotización, devoluciones, 27 pruebas) y pausado hasta el piloto.
- No se agregan funciones nuevas; el siguiente paso es instalarlo en 3 talleres y validar durante 14 días.


## 2026-11-30 - Taller 0.2.0: aprobación de cotización implementada

- Estados `esperando_aprobacion` y `rechazado`, versiones de cotización y registro de decisión.
- Cuota de diagnóstico impresa en recepción; rechazo con devolución del anticipo excedente.
- Migración v2, 27 pruebas y UI de aprobación; pendiente piloto real.


## 2026-11-30 - Taller: aprobación de cotización por WhatsApp

- Tres IAs coincidieron en construir ahora el núcleo de recotización: estados `esperando_aprobacion` y `rechazado`, cuota de diagnóstico y devolución del anticipo excedente.
- Sin API de WhatsApp: enlace `wa.me`, registro manual de envío y evidencia textual.
- Diseño y plan en ADR-020; pendiente de aprobación para implementar.


## 2026-11-28 — Trabajo activo: gym-dotnet

- Se prepara el kit completo del piloto POSale (checklist de campo, prospectos, acuerdo, one-pager, tracker y guion de arranque) para ejecutarlo cuando exista tienda.
- Taller & Servicio Express queda aprobado para validación pero **en pausa**; se retoma después de gym-dotnet.
- **gym-dotnet pasa a ser el trabajo activo:** 1.7.13 validado en staging (healthy, `audit.view`), producción sigue en 1.7.9.
- Historial de membresía reaplicado en `feat/membership-history-reapply` (`c862a5c`, grafo `c11739f`): build 0 errores, 138/138 pruebas, 43 tablas y `GYM_MEMBERSHIP_EVENTS` en staging. Falta prueba viva con credenciales, backfill y merge.
- Próximo: desplegar 1.7.13 en ventana, probar D en vivo y después evaluar C1 en sombra.

## 2026-11-28 — Decisión de continuidad: piloto POSale primero

- Ronda de dos pasos con ChatGPT, Claude y Gemini vía Chrome y la extensión `browse`.
- Los tres coinciden en **A: validación de campo + piloto POSale**; validación comercial en paralelo y mínima.
- 2 negocios piloto del mismo segmento; Android con tope de 2 días y congelado si bloquea; Clara, Taller y gimnasio congelados 30 días.
- Métrica: 2 negocios autónomos 10 de 14 días, ≥75% de ventas en POSale, cero pérdida de datos y al menos 1 dispuesto a pagar.
- Síntesis en [`docs/01-plan/decision-30-dias-2026-11-28.md`](docs/01-plan/decision-30-dias-2026-11-28.md).

## 2026-11-28 — Revisión de estado

- `tienda/main` en `35b2e55`, CI en verde (run `46085358495`).
- Se actualiza el índice de ADRs con ADR-011 a ADR-018 (restauración guiada, gastos, descuentos, costo en entradas, reembolsos, licencia, Clara y Taller & Servicio Express).
- El README refleja POSale funcionalmente completo en Windows, Clara 1.5.1 y el vertical propuesto.
- Las PR #38 y #39 quedaron cerradas sin merge; sus ramas se conservan.
- Se registran los pendientes consolidados de POSale y el handoff de Clara.

## 2026-11-25 — Revisión de estado y documentación

- Se actualiza el índice de ADRs con ADR-003 a ADR-010.
- El README deja de decir “Fase 0” y refleja H1–H6 implementados, POSale y piloto preparado.
- El roadmap agrega el estado real por hito y las puertas de campo pendientes.
- Se documentan las PR #38 y #39 como abiertas y atrasadas respecto a `main`.
- Revisión de GitHub: `tienda/main` en `c76d07a`, CI en verde; `SistemaMaestro/main` en `e382857`.

## 2026-11-30 — Taller & Servicio Express 0.1.0

- MVP implementado en <https://github.com/DanielCB096/Taller-Servicio-Express>: órdenes, estados, anticipos, liquidación, ticket y WhatsApp.
- Backend .NET 10 + SQLite con respaldo verificado; frontend React; 17 pruebas y CI.
- Siguiente paso: piloto de 14 días con 3 talleres, sin agregar funciones.

## 2026-11-27 — Siguiente producto: Taller & Servicio Express

- Tres IAs debatieron dos rondas y coincidieron en un vertical de órdenes de reparación para celulares/electrónica, con Maestro Central solo como pieza interna.
- Decisión y alternativas en [ADR-018](docs/07-decisiones/ADR-018-taller-servicio-express.md).
- Producto, MVP, precio y validación en [taller-servicio-express.md](docs/03-producto/taller-servicio-express.md).
- Nueva skill `preguntar-a-las-ias` para repetir este tipo de debate desde el navegador.

## 2026-11-27 — Clara 1.5.1: paquete de despliegue y handoff

- Iconos y manifest corregidos (seguían siendo de la app de tareas); tema verde y nombre de finanzas.
- `_headers` para Cloudflare Pages, cabeceras de `sw.js` en Netlify y guía de despliegue.
- `HANDOFF.md` y kit del piloto: instalación, llamadas, privacidad, checklist y CSV de seguimiento.
- 91 pruebas verdes.

## 2026-11-27 — Clara 1.5.0: offline real y decisión de pausar

- Service worker con precache atómico, navegación desde caché, aviso de nueva versión y recarga única; verificado sin conexión.
- Se retiró “Categorías: próximamente” y se aclaró el alcance de “te queda libre”.
- Tres IAs concluyeron pausar el desarrollo y validar con 3–5 dueños; plan, métricas y criterios de cancelación documentados.
- 91 pruebas verdes.

## 2026-11-27 — Clara 1.4.0: cierre semanal y almacenamiento medido

- Tarjeta “Tu semana” en el panel: entró, salió, queda libre, comparación con la semana anterior, top 3 de gastos y presupuestos al 80 %.
- Ajustes muestra el tamaño de los datos y el porcentaje de 5 MB.
- Benchmark reproducible: 10 años = 48 % de localStorage, 20 años = 96 %; no se migra a IndexedDB.
- 91 pruebas verdes.

## 2026-11-27 — Clara 1.3.0: respaldos verificables y modo ejemplo

- La copia exportada incluye huella de integridad y conteos; “Probar un respaldo” la valida sin escribir.
- Exportación por Web Share (WhatsApp, correo) o descarga, con estado de la última copia en ajustes.
- Modo ejemplo en memoria para explorar la app sin guardar ni exportar datos falsos.
- 86 pruebas verdes. Detectado pendiente: el service worker no se registra desde la app.

## 2026-11-27 — Clara 1.2.0: captura rápida y datos protegidos

- Captura en tres toques (monto, categoría frecuente, guardar) y repetir el último movimiento.
- Escritura verificada en doble clave, copia interna antes de migrar y recuperación guiada si el documento se daña o viene de una versión futura.
- 79 pruebas verdes; documentado en `docs/03-producto/clara-finanzas.md`.

## 2026-11-27 — Clara entra al catálogo como producto independiente

- Clara se define como PWA de finanzas personales del dueño, separada de POSale y Centro Fit, con repo propio y frontera de datos estricta ([ADR-017](docs/07-decisiones/ADR-017-clara-independiente.md)).
- README corregido (ya no es gestor de tareas), Git inicializado, tags `v1.0.0` y `v1.1.0`; 63 pruebas verdes.
- 1.1.0 agrega recordatorio de respaldo, botón para posponerlo y `navigator.storage.persist()`.
- Ficha de producto y plan de validación en [clara-finanzas.md](docs/03-producto/clara-finanzas.md).

## 2026-11-27 — Licencia offline

- POSale agrega licencia perpetua firmada RSA-PSS, prueba de 30 días y avisos sin bloqueo; herramienta de emisión `SistemaTienda.Licencias` ([ADR-016](docs/07-decisiones/ADR-016-licencia-offline.md)).
- 10 pruebas nuevas; suite completa: 545. Verificado en Windows el 2026-11-27.

## 2026-11-27 — Simulación de un día completo

- `DiaCompletoTests` valida un día con todos los tipos de venta, descuentos, reembolsos, abono, gasto, merma y compra contra reportes y caja.
- El escenario `demo` incluye descuentos, una anulación reembolsada y un reembolso parcial.
- 535 pruebas. Verificado en Windows el 2026-11-27.

## 2026-11-27 — Reembolso de ventas anuladas

- El detalle de la venta anulada registra reembolsos por método y en partes; el efectivo genera retiro de caja y el fiado no se reembolsa ([ADR-015](docs/07-decisiones/ADR-015-reembolso-anulacion.md)).
- Esquema v22; 9 pruebas nuevas; suite completa: 534. Verificado en Windows el 2026-11-27.

## 2026-11-27 — Costo del catálogo al registrar entradas

- La entrada de inventario actualiza `Productos.Costo` con el costo capturado, con casilla para conservar el actual y bitácora atómica ([ADR-014](docs/07-decisiones/ADR-014-costo-entrada.md)).
- El dueño puede aplicar un precio sugerido que conserva el margen en pesos; la casilla está desmarcada por defecto.
- 11 pruebas nuevas; suite completa: 525. Verificado en Windows el 2026-11-27.

## 2026-11-26 — Ventas por día

- Reportes agrupa las ventas no anuladas por día con total, costo+comisión y utilidad bruta; se incluye en CSV y PDF.
- 1 prueba nueva; suite completa: 514. Verificado en Windows el 2026-11-26.

## 2026-11-26 — Descuento por producto

- El POS aplica descuentos por producto en % o monto, con atajo para toda la venta, solo para dueño y encargado; IVA y comisión sobre el neto ([ADR-013](docs/07-decisiones/ADR-013-descuento-por-producto.md)).
- Esquema v20/v21; 13 pruebas nuevas; suite completa: 513. Verificado en Windows el 2026-11-26.

## 2026-11-26 — Reportes por producto/categoría y edición de gastos

- Reportes agrega productos más vendidos y ventas por categoría; CSV y PDF incluyen ambos desgloses.
- Los gastos se pueden editar (concepto, monto, método, origen y observaciones) mientras no estén en un corte cerrado ([ADR-012](docs/07-decisiones/ADR-012-edicion-gastos.md)).
- 7 pruebas nuevas; suite completa: 499.

## 2026-11-26 — Historial de ventas por rango

- Pestaña **Ventas** con filtros Desde/Hasta, Hoy y Este mes; resumen del rango y fecha/hora por venta.
- El detalle, la reimpresión y la anulación siguen disponibles para las ventas del rango.
- 3 pruebas nuevas; suite completa: 492.

## 2026-11-26 — Restauración guiada en instalación nueva y arranque fallido

- El asistente inicial ofrece **Restaurar un respaldo** cuando aún no hay usuarios; después se entra con el PIN del respaldo.
- La pantalla de arranque fallido permite restaurar sin sesión con confirmación y clave, en vez de dejar al dueño sin salida ([ADR-011](docs/07-decisiones/ADR-011-restauracion-sin-sesion.md)).
- La restauración desde Ajustes ahora cierra la app también en Android para que la base restaurada se abra limpia.
- 6 pruebas nuevas; suite completa: 489.
- Verificado en Windows el 2026-11-26: botón del asistente, explorador propio, confirmación y PIN del respaldo. Windows usa un explorador con accesos rápidos y filas de solo contorno; Android mantiene el selector.

## 2026-11-25 — Marca POSale e icono

- Nombre visible de la app: **POSale**; el repositorio, ApplicationId, carpeta de datos y manifiesto conservan `SistemaTienda` para no romper respaldos ni actualizaciones ([ADR-010](docs/07-decisiones/ADR-010-marca-posale.md)).
- Icono SVG nuevo: canasta, etiqueta de precio y signo de peso en verde, crema y contorno casi negro; incluye foreground adaptativo y splash.
- Paquete de Windows renombrado a `POSale-<versión>-win-x64.zip`.
- Corregido el icono adaptativo: fondo solo verde y canasta únicamente en el foreground; el icono aparece a la izquierda de POSale en login, asistente, Ajustes e instancia duplicada.
- Verificado el icono a 24–256 px en Windows; pendiente Android.

## 2026-11-25 — Piloto preparado

- Plan de 30 días, instalación/día 0, checklist imprimible, capacitación, tarjeta del cajero, guion semanal, registro de incidencias, privacidad y criterios de éxito en `tienda/SistemaTienda/docs/08-piloto`.
- `scripts/piloto-preparar.ps1` arma el kit con la app, el instalador y la documentación; valida el manifiesto y calcula SHA-256.
- El piloto queda listo para ejecutarse con una tienda real; no se inició ninguna instalación real.

## 2026-11-25 — H6.3: búsqueda medida y escaneo sin pérdida

- 3000 productos medidos en Windows Release: 33.52 ms para sugerencias, 28.08 ms para nombre y 0.07 ms para código exacto.
- Camino rápido para texto ASCII y una sola normalización por producto y consulta; tope de 200 resultados en la búsqueda por nombre.
- 5 pruebas nuevas cubren prefijos del escáner, código antes que nombre y acentos ([ADR-009](docs/07-decisiones/ADR-009-onboarding-tickets-busqueda.md)).
- Suite completa: 483.
- Verificado en Android el 2026-11-25 (POCO X6 Pro 5G / Android 16) con 3053 productos: búsqueda `cafe`, código completo, tickets que sobreviven reinicio, cobro, descarte y bitácora. Se corrigió el formato de moneda en **En espera**. También se verificaron la vista previa 3/2/1, la importación del lote #2 y su reversión con stock 0 y bitácora. Pendiente medición instrumentada y escáner físico.

## 2026-11-25 — H6.2: tickets en espera

- Carritos persistidos en SQLite (`TicketsEspera` y `TicketEsperaLineas`, esquema v19), sin reservar stock.
- POS con **Guardar en espera** y **En espera**; al retomar se recalculan precios y stock, se avisan cambios y se bloquea si el producto no está disponible.
- Máximo 10 tickets, descarte manual auditado y liberación a los 30 minutos si un cajero cierra la app sin cobrar ([ADR-009](docs/07-decisiones/ADR-009-onboarding-tickets-busqueda.md)).
- La venta cierra el ticket en la misma transacción; un ticket ajeno o ya cobrado revierte la venta completa.
- 10 pruebas nuevas; suite completa: 478.

## 2026-11-25 — H6.1: importación con vista previa y lotes

- Vista previa obligatoria de CSV/XLSX antes de escribir; se confirman las filas válidas.
- Lote auditable (`Importaciones`, esquema v18) con hash, conteos y estado; productos y movimientos iniciales ligados al lote.
- Reversión compensatoria: devuelve el stock, desactiva productos y deja bitácora; se bloquea si el lote ya tuvo movimientos ([ADR-009](docs/07-decisiones/ADR-009-onboarding-tickets-busqueda.md)).
- Plantilla CSV compartible con dos ejemplos.
- 9 pruebas nuevas; suite completa: 468. Pendiente H6.2 (tickets en espera) y H6.3 (búsqueda medida).

## 2026-11-25 — H5: instalación, actualización y reversión

- Paquete de Windows con `manifiesto.json` (versión de app y esquema) y scripts `h5-empaquetar.ps1` / `h5-instalar.ps1`.
- `ActualizadorEsquema` respalda, migra, verifica con un arranque de prueba y restaura el respaldo si algo falla; la versión anterior de los datos sigue operativa ([ADR-008](docs/07-decisiones/ADR-008-instalacion-actualizacion.md)).
- Instalación por versiones con puntero `actual.json` y `-Revertir` para volver a la carpeta anterior sin tocar los datos.
- Los CSV neutralizan fórmulas y el filtro por día local quedó fijado con una prueba de borde.
- 17 pruebas nuevas; suite completa: 459.

## 2026-11-25 — H4.2b: bitácora atómica ampliada

- Inventario (entrada, merma, ajuste), productos, clientes, proveedores, usuarios/PIN/permisos y configuración escriben su bitácora en la misma transacción ([ADR-007](docs/07-decisiones/ADR-007-bitacora-transaccion.md)).
- Si la bitácora falla, la operación se revierte: el stock y los saldos quedan intactos.
- Los respaldos siguen registrándose después de crear el archivo, porque viven fuera de SQLite.
- 7 pruebas nuevas; suite completa: 442.

## 2026-11-25 — H4.2: bitácora atómica

- La bitácora de venta, anulación, abono, gasto, movimiento de caja, corte, compra y pago se escribe en la misma transacción que la operación ([ADR-007](docs/07-decisiones/ADR-007-bitacora-transaccion.md)).
- Si la bitácora falla, la operación se revierte: no quedan movimientos de dinero sin auditoría.
- Pendiente: inventario, altas/ediciones, usuarios y respaldos.

## 2026-11-25 — H4.1: caja y reportes caracterizados

- 5 pruebas de caracterización de caja y reportes con un escenario completo (ventas efectivo/tarjeta/mixto/fiado, abono, ingreso, retiro y gastos).
- Bug corregido: un gasto de caja pagado con tarjeta reducía el efectivo esperado. Ahora caja exige efectivo y el corte filtra por método ([ADR-006](docs/07-decisiones/ADR-006-gasto-caja-efectivo.md)).
- La venta mixta no se duplica en el reporte: 240 + 260 + 200 = 700.
- 435 pruebas en total. CI en verde (run `45666381652`) y fusionada a `main` (`95fea70`).
- Pendiente de H4: bitácora dentro de la transacción.

## 2026-11-25 — H3: caracterización del inventario

- 6 pruebas de caracterización: tras alta, entrada, merma, ajuste, venta, anulación y compra, el stock coincide con el log de movimientos.
- `ProductosDescuadrados()` para diagnóstico y línea en el paquete de soporte.
- Esquema v17: reconciliación de `Productos.Stock` con los movimientos.
- Decisión en [ADR-005](docs/07-decisiones/ADR-005-stock-movimientos.md): el log es la verdad; la caché se actualiza en la misma transacción.
- 430 pruebas en total. CI en verde (run `45660429181`) y fusionada a `main` (`2d58b70`).

## 2026-11-25 — Cierre H2.3b y verificación Android

- El asistente inicial ofrece activar el cifrado con tarjeta de recuperación; el paquete de soporte se cifra con la misma clave.
- **Android verificado** en POCO X6 Pro 5G (Android 16): el asistente generó la clave, el respaldo automático y el manual se guardaron como `.db.stb`, la clave sobrevivió al reinicio (Keystore) y la restauración cifrada creó `antes-restaurar`.
- 2 pruebas nuevas (424 en total). CI en verde (run `45652514886`) y fusionada a `main` (`9f7fe92`).
- Pendiente: restaurar en otro equipo con la tarjeta, prueba de restauración guiada en el asistente y bloqueo en Android.

## 2026-11-24 — H2.3: respaldos cifrados

- Clave de respaldo de 120 bits en DPAPI/SecureStorage y tarjeta de recuperación; AES-256-GCM + PBKDF2-SHA256 (600k).
- Los respaldos nuevos (manuales y automáticos) se cifran como `.db.stb`; restaurar pide la clave y no toca la base si falla.
- Los respaldos viejos sin cifrar se pueden restaurar con aviso.
- Esquema v16 (`RespaldoCifradoActivado`); 14 pruebas nuevas (422 en total). CI en verde (run `45512214039`) y fusionada a `main` (`dc7b80c`).
- Pendiente H2.3b: activación guiada en el asistente, cifrar el paquete de soporte y verificar en Android.

## 2026-11-24 — H2.2: bloqueo de sesión y errores

- Esquema v15 en `tienda`: `ConfiguracionTienda.MinutosInactividad` (2–15, por defecto 5) y `EstadoAcceso` para el bloqueo del login.
- **5 intentos fallidos bloquean el acceso 3 minutos**, con estado persistido en SQLite y bitácora de cada fallo.
- **Bloqueo por inactividad:** modal que conserva el carrito, se desbloquea con PIN y permite cambiar de usuario.
- **Manejador global de errores** con registro en `logs/errores.log`.
- 5 pruebas nuevas (408 en total). CI en verde (run `45501565476`) y fusionada a `main` (`06a7c11`).

## 2026-11-24 — H2.1: permisos por acción

- Se implementa la matriz del [ADR-003](docs/07-decisiones/ADR-003-permisos-accion.md) en `tienda`, rama `feat/h2-permisos-accion`.
- `AgregarClienteFiado` y `AgregarProveedor` ahora exigen permiso; se cierra el hueco que permitía a un empleado crear registros llamando al servicio.
- `VerCostos` es por usuario: el dueño lo concede a un encargado desde **Ajustes → Usuarios y PIN**. Sin él, el encargado no ve costos, utilidad ni la pestaña Reportes.
- Exportar CSV/PDF exige `ExportarDatos`; los reportes con costo exigen además `VerCostos`.
- Las pestañas se arman por permiso: el empleado solo ve Inicio, Vender, Inventario, Ventas y Ajustes.
- 13 pruebas nuevas (matriz y manifiesto de métodos públicos); 403 en total. CI en verde (run `45496679264`) y fusionada a `main` (`881bfc8`).

## 2026-11-24 — QR del ticket legible (P7)

- Se corrige el QR en `tienda`, rama `fix/ticket-qr-escaneo` (`28f66e4`): ya no incluye productos, baja de 89×89 a 49×49 módulos y se muestra como imagen de 240 dp.
- Evidencia: el PNG y una captura de pantalla (258×258 px) se decodificaron con `pyzbar` y devolvieron tienda, folio, fecha, total y método.
- Pruebas: 390 en verde; dos pruebas nuevas impiden que el QR vuelva a crecer. CI en verde (run `45479446077`) y fusionada a `main` (`28f66e4`).
- **Validado** el 2026-11-24: un teléfono real escaneó el QR desde la pantalla maximizada y devolvió el resumen esperado. P7 cerrado.
- Pendiente: escaneo con la cámara de un teléfono físico.

## 2026-11-24 — Búsqueda dinámica en el POS (P8)

- Se cierra **P8** en `tienda`, rama `feat/pos-busqueda-dinamica` (`c57fef0`): el buscador de **Vender** sugiere productos desde dos caracteres, con espera de 250 ms y hasta ocho coincidencias.
- `InventoryService.SugerirProductos` ordena por código exacto, prefijo de código, prefijo de nombre, inicio de palabra y coincidencia interna; ignora acentos y mayúsculas.
- Al agregar desde la lista se limpia el buscador; si el producto no tiene stock, la lista y el texto se conservan. El escaneo por código y Enter siguen igual.
- Verificado en Windows: sugerencias al escribir, orden por prefijo, escaneo de código, rechazo de stock 0 y lista de Enter. 7 pruebas nuevas; 389 en total. Android compila sin advertencias. CI verde (run `45471273678`) y fusionada a `main` (`c57fef0`).

## 2026-11-24 — P3, ruta de respaldo accionable y datos de prueba
- Se completa **P3** (prueba con dueño no técnico) en la app de Windows aislada `com.sistematienda.p3`. Resultado positivo: flujo entendido y recomendado; hallazgos en `docs/09-pendientes/p3-resultados-2026-11-24.md`.
- Se cierra **P6** en `tienda`, rama `fix/p3-respaldo-ruta` (`53a35fe`, fusionada en `main` `290cde6`): copiar ruta de respaldos, abrir la carpeta, lista de respaldos recientes con restauración directa y aviso con **Abrir carpeta** al exportar. Verificado en Windows, incluida la restauración desde la lista con `antes-restaurar`. CI de `main` en verde (run `45463281513`).
- Se agrega `SistemaTienda.Semilla` en `tienda` (`d0e3c53`, merge `290cde6`): escenarios `limpio`, `configurado` y `demo`, con seguridad para no tocar la app real ni sobrescribir sin `--reset`. 4 pruebas nuevas; 382 en total. CI verde (run `45464387127`).
- `scripts/p3-preparar.ps1` acepta `-Semilla` y usa la base limpia por defecto, porque el asistente de primera vez solo se valida desde cero.
- Android local: el JDK 17 vigente está en `%LOCALAPPDATA%\jdk17`; `JAVA_HOME` y `ANDROID_HOME` deben exportarse en cada sesión.

## 2026-11-24 — Verificación Android y onboarding

- Se verifica H1 en un POCO X6 Pro 5G (Android 16 / HyperOS 3.0):
  - Exportar respaldo: **pasa** (share sheet + archivo en caché).
  - Restaurar respaldo: **pasa** (respaldo previo y datos conservados).
  - Paquete de soporte: **falla** porque el ZIP se copia sobre sí mismo en caché.
- Corrección en `tienda`, rama `fix/android-soporte-cache` (`67af2a5`): `CarpetaExportacion.EsMismaRuta` evita la autocopia. 378/378 pruebas. CI en verde en el run `45424725218`.
- Se documenta la compilación Android con SDK .NET 10.0.100 local, `maui-android`, APK con ensamblados embebidos y la restricción de instalación de Xiaomi.
- Se crea `AGENTS.md` y `docs/08-agentes/ONBOARDING.md` con el checklist obligatorio para cualquier agente que continúe desde otro dispositivo.
- Se añade `scripts/preparar-entorno.ps1` para copiar skills, instalar graphify y verificar .NET, Android SDK, Java y adb.
- Se añade `docs/06-referencias/h1-android.md` con resultados y pasos de retest.

## 2026-11-23 — Verificación manual de H1

- Se consulta a ChatGPT, Claude y Gemini el criterio de aceptación manual de H1; respuestas en `docs/05-colaboracion-ia/rondas/2026-11-23-verificacion-h1/`.
- Se ejecuta la verificación manual en Windows con una base aislada: exportar, restaurar, respaldo previo, archivo corrupto, dos instancias y paquete de soporte sin/con base.
- Hallazgo: `C:\Users\PC\Documents` no permite crear archivos en este equipo; la exportación fallaba con `FileNotFoundException`.
- Corrección en `tienda` (`546900f`): `CarpetaExportacion` elige la primera carpeta escribible (Documentos → Escritorio → Descargas) y se agregan 3 pruebas. Total: **376/376**.
- CI de `f748af8` en verde en el run `45320190550` (Windows y Android); la PR #40 queda lista para decisión de merge.
- **H1 mergeado a `main`:** PR #40, merge commit `41c5983`; documentación del merge en `84dc8e1`. Deuda post-merge: Android, otro equipo, corte de energía y dueño no técnico.
- La verificación manual de Windows pasa en su núcleo; quedan pendientes Android, otro equipo físico, corte de energía y prueba con un dueño no técnico.
- Se actualizan el estado de H1, la skill `backup-recovery` y la PR #40.

## 2026-11-23 — Skills de los agentes y graphify

- Se consulta a ChatGPT, Claude y Gemini sobre el catálogo de skills para los agentes que trabajan el código; se guardan las respuestas completas en `docs/05-colaboracion-ia/rondas/2026-11-23-skills/`.
- Se consolida el catálogo en `docs/08-agentes/catalogo-skills.md`: 6 skills P0, 4 P1 de ejecución, 2 documentos de contexto y 1 herramienta.
- Se crean las 6 skills P0 en `docs/08-agentes/skills/`: `protocolo-de-cambio`, `sqlite-local`, `dinero-y-reglas-caja`, `testing-dotnet`, `seguridad-permisos` y `backup-recovery`.
- Se agrega `ADR-002 — Catálogo de skills` en estado propuesto.
- Se instala `graphify` en OpenCode y se genera el grafo AST de `tienda` (2,531 nodos, 8,160 aristas, 124 comunidades).
- Se documenta que las sesiones web de ChatGPT, Claude y Gemini no cargan skills locales; usan el catálogo como contexto.
- Se corrige el estado de H1: el job de pruebas pasó, pero el job MAUI falló en “Compilar para Windows” (run `45293159856`); la rama sigue sin fusionar y sin PR.
- Se corrige el fallo de compilación MAUI de H1 en `10fb923`: `Application.Current` ambiguo con `SistemaTienda.Application`; verificado en local con Windows y 373/373 pruebas. CI confirmado en verde en los runs `45301168757`, `45301104936` y `45302432719` (Windows y Android).
- Se abre la PR #40 de H1: <https://github.com/DanielCB096/tienda/pull/40>. Queda pendiente la verificación manual y el merge.

## 2026-11-23 — Documentación inicial

- Se crea el repositorio de diseño `SistemaMaestro`.
- Se añade el informe técnico comparativo de `tienda` y `gym-dotnet`.
- Se añade el plan maestro v2 con decisiones, producto, roadmap de 90 días y riesgos.
- Se añaden el Decision Brief v1 y el ADR-001 propuesto.
- Se documentan el modelo de documentos/pagos/caja, hardware, actualizaciones y CFDI.
- Se documenta el protocolo de colaboración con IA y la ronda del 2026-11-23.
- Se añade la política de cuotas: si un plan gratuito se agota, se espera al restablecimiento.
- ChatGPT, Claude y Gemini aprueban la ruta incremental y autorizan H1; precios y piloto quedan condicionados a validación real.
- H1 implementado en `tienda` (`feat/h1-respaldo-restauracion`, implementación `4e89fe0`, estado `8a4fe0c`): respaldo exportable, restauración, paquete de soporte, WAL, `busy_timeout` e instancia única. 373 pruebas en verde; job de pruebas en CI aprobado; job MAUI en progreso al apagar el equipo. Ver `SistemaTienda/docs/estado-h1.md` en la rama.
- **Verificación Android completada (2026-11-24):** exportar respaldo, restaurar, paquete sin base y paquete con base pasan en POCO X6 Pro 5G / Android 16. Corrección `fix/android-soporte-cache` (`67af2a5`, 378/378 pruebas, CI verde) fusionada a `main` por fast-forward. Evidencia en `docs/06-referencias/h1-android.md`.
- **Entorno de agentes:** 6 skills P0 + graphify instaladas en OpenCode y `~/.agents/skills`; SDK .NET 10.0.100 local con `maui-android`, Android SDK 36, platform-tools y JDK 17.
- **Limpieza Android:** `chore/instancia-unica-warnings` (`82aa23e`) deja la compilación Android en 0 advertencias; 378/378 pruebas y CI verde (run `45442442966`). Fusionada a `main`.
- **Pendientes post-H1 anotados:** otro equipo/tablet, corte de energía real, dueño no técnico y acceso de colaborador en GitHub. Ver `docs/09-pendientes/h1-post-merge.md`.
- **P3 preparado:** app Windows aislada `com.sistematienda.p3`, acceso directo de prueba, guion del participante, hoja de observación y scripts de preparación/limpieza en `scripts/`.
- **P3 completado (2026-11-24):** el participante completó el flujo y recomendaría el sistema. Hallazgos: ruta de respaldo poco accionable (P6), QR del ticket no escaneable (P7) y falta de búsqueda dinámica en POS (P8). Ver `docs/09-pendientes/p3-resultados-2026-11-24.md`.
