# Referencia — `gym-dotnet`

**Repositorio:** <https://github.com/DanielCB096/gym-dotnet>  
**Producto:** gestión integral de gimnasio.  
**Stack:** .NET 10 Windows Service + ASP.NET Core/Kestrel + React 19 + SQL Server.

## Arquitectura real

- Servicio Windows que aloja Kestrel.
- 18 controladores, 16 módulos, 164 endpoints.
- `DataCenter` estático como localizador de servicios; sin DI de dominio.
- 42 tablas `GYM_*` + `ANXO_SEQUENCES`; entidades generadas desde `_ModelGym.xml`.
- Autenticación opaca con sesiones, PBKDF2 210k, MFA TOTP y RBAC.
- Frontend React con `CrudPage`, `useApiList` y kit UI.

## Fortalezas

- Seguridad y operación más maduras: MFA, sesiones, rate limiting, backups offsite, cuenta virtual.
- Módulos de negocio completos: socios, membresías, acceso, clases, rutinas, fisio, mantenimiento, finanzas.
- Scripts de respaldo, verificación, HTTPS e instalador.
- Base de componentes y patrones reutilizables.

## Problemas principales

- No compila de forma reproducible sin librerías GymCore externas y sin `LICENSE`.
- Estado global estático; API con `Dictionary<string, object>` sin DTOs.
- Sin migraciones versionadas; secuencias manuales.
- Carreras en ventas, caja, accesos y finanzas.
- CFDI incompleto, hardware POS no validado, soporte/actualizaciones en campo no resueltos.
- Documentación desactualizada.

## Papel en la migración

Fuente de reglas y patrones (identidad, MFA, backups, operación, componentes UI). No se usa como base directa hasta resolver licencia y reproducibilidad.

## Estado 2026-11-29

- **Producción:** servicio `centrofitgymservice` en **1.7.18**, healthy desde el 2026-12-06 15:57.
- **1.7.18:** `health.json` tolerante a permisos: si no puede escribir junto a la instalación, avisa y publica igualmente la copia del panel. Desplegado; 182/182 pruebas. Evidencia: [`despliegue-1.7.18-2026-12-06.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/despliegue-1.7.18-2026-12-06.md).
- **1.7.17:** licencias offline del núcleo, página **Licencia** y `health.json` para el panel. Desplegado con respaldo y rollback; licencia en prueba de 30 días, `/api/health/report` 200 e importación inválida 400. Evidencia: [`despliegue-1.7.17-2026-12-06.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/despliegue-1.7.17-2026-12-06.md).
- **1.7.15:** congelamiento que **extiende el vencimiento** por los días reales (ventana 7–30, sin prorrateo). Desplegado con respaldo y rollback; prueba real de 7 días → `2026-12-29 → 2027-01-05`; datos temporales eliminados. Evidencia: [`despliegue-1.7.15-2026-11-29.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/despliegue-1.7.15-2026-11-29.md).
- **1.7.16:** corrige los hallazgos de la simulación: acceso manual validado (excepción auditada), **Congelar/Reanudar** en la UI y permisos granulares de reportes (incluye listado/borrado de programados). **174/174** pruebas, build de frontend y verificación en producción; datos temporales eliminados. Evidencia: [`despliegue-1.7.16-2026-11-29.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/despliegue-1.7.16-2026-11-29.md).
- **1.7.14:** desplegado con MSI, respaldo verificado y rollback en `D:\GymRollback\20261129_pre_1.7.14`. `/health` 200, 14/14 módulos, 42 tablas y `audit.view`. El primer MSI se generó sin `wwwroot/index.html` (panel 404); se restauró el frontend y se reconstruyó el MSI. Evidencia: [`despliegue-1.7.14-2026-11-29.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/despliegue-1.7.14-2026-11-29.md).
- **1.7.13:** desplegado el 2026-11-28 con respaldo verificado; sirvió de base para 1.7.14.
- **Historial de membresía (D):** **desplegado en 1.7.14**. Build 0 errores, **142/142** pruebas; prueba viva en staging OK: alta, dos renovaciones encadenadas, congelar/reanudar, cancelar con motivo, pago y reasignación con crédito; la línea de tiempo del modal mostró fecha, plan, importe, motivo y usuario. El alta con plan ya registra `created`. **Backfill:** no aplica, la base no tiene membresías históricas (0).
- **MFA del owner:** **activo y verificado** el 2026-11-29 10:23: login con el código de la app, 10 códigos nuevos intactos y secreto **Base32**. Los códigos anteriores quedaron inválidos. La corrección se validó en staging y se desplegó en 1.7.14.
- **Humo de producción:** **aprobado** el 2026-11-29 con un socio temporal: alta con plan, pago/renovación ($500), acceso manual y línea de tiempo de D; datos eliminados y conteos de vuelta en 0. Evidencia: [`pruebas-produccion-2026-11-29.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/pruebas-produccion-2026-11-29.md).
- **Simulación de día real (2026-11-29):** 9 socios, pagos cash/card/transfer, accesos, congelamiento, cancelación y caja ($7,300 esperado vs $7,295 contado). Hallazgos **corregidos en 1.7.16**: acceso manual validado, UI de congelar/reanudar y permisos granulares de reportes. Datos eliminados. Evidencia: [`pruebas-produccion-dia-simulado-2026-11-29.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/pruebas-produccion-dia-simulado-2026-11-29.md).
- **Pendiente menor:** al cerrar caja con faltante, el sistema muestra la diferencia pero no pide confirmación adicional antes de cerrar. No bloquea operar; queda para una versión futura.
- **Cobranza (C1):** rama `feat/collections-shadow` con cobranza en modo aviso y exportación; **pausada** y etiquetada `c1-shadow-pausado-2026-11-29`. Se reevalúa con 30 socios activos o 30 días.
- **Siguiente:** probar una licencia válida, operar y captar socios; C1 con 30 socios o 30 días.

Documentos de trabajo en el repo `gym-dotnet`:

- [`docs/pruebas-staging-2026-11-28.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/pruebas-staging-2026-11-28.md)
- [`docs/pruebas-staging-2026-11-29.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/pruebas-staging-2026-11-29.md)
- [`docs/pruebas-produccion-2026-11-29.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/pruebas-produccion-2026-11-29.md)
- [`docs/pruebas-produccion-dia-simulado-2026-11-29.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/pruebas-produccion-dia-simulado-2026-11-29.md)
- [`docs/despliegue-1.7.13-2026-11-28.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/despliegue-1.7.13-2026-11-28.md)
- [`docs/despliegue-1.7.14-2026-11-29.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/despliegue-1.7.14-2026-11-29.md)
- [`docs/pruebas-staging-2026-11-29-hallazgos.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/pruebas-staging-2026-11-29-hallazgos.md)
- [`docs/despliegue-1.7.15-2026-11-29.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/despliegue-1.7.15-2026-11-29.md)
- [`docs/despliegue-1.7.16-2026-11-29.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/despliegue-1.7.16-2026-11-29.md)
- [`docs/despliegue-1.7.17-2026-12-06.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/despliegue-1.7.17-2026-12-06.md)
- [`docs/despliegue-1.7.18-2026-12-06.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/despliegue-1.7.18-2026-12-06.md)
- [`docs/pruebas-staging-2026-12-06-licencias.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/pruebas-staging-2026-12-06-licencias.md)
- [`docs/licencia-nucleo.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/licencia-nucleo.md)
- [`docs/operacion-primer-dia.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/operacion-primer-dia.md)
- [`docs/release-1.7.13.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/release-1.7.13.md)
- [`docs/handoff-casa.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/handoff-casa.md)
- [`docs/pendientes.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/pendientes.md)
