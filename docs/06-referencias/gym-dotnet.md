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

- **Producción:** servicio `centrofitgymservice` en **1.7.14**, healthy desde el 2026-11-29 10:00.
- **1.7.14:** desplegado con MSI, respaldo verificado y rollback en `D:\GymRollback\20261129_pre_1.7.14`. `/health` 200, 14/14 módulos, 42 tablas y `audit.view`. El primer MSI se generó sin `wwwroot/index.html` (panel 404); se restauró el frontend y se reconstruyó el MSI. Evidencia: [`despliegue-1.7.14-2026-11-29.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/despliegue-1.7.14-2026-11-29.md).
- **1.7.13:** desplegado el 2026-11-28 con respaldo verificado; sirvió de base para 1.7.14.
- **Historial de membresía (D):** **desplegado en 1.7.14**. Build 0 errores, **142/142** pruebas; prueba viva en staging OK: alta, dos renovaciones encadenadas, congelar/reanudar, cancelar con motivo, pago y reasignación con crédito; la línea de tiempo del modal mostró fecha, plan, importe, motivo y usuario. El alta con plan ya registra `created`.
- **MFA del owner:** **desactivado temporalmente** el 2026-11-29 para reconfigurarlo con el QR Base32 de 1.7.14 y 10 códigos nuevos. La corrección se validó en staging de punta a punta. La contraseña no se tocó. Pendiente: escanear el QR, guardar códigos y verificar un login con la app.
- **Cobranza (C1):** rama `feat/collections-shadow` con cobranza en modo aviso y exportación; **no fusionada**.
- **Siguiente:** reconfigurar MFA, humo de acceso/pago, backfill de D y evaluar C1 en sombra.

Documentos de trabajo en el repo `gym-dotnet`:

- [`docs/pruebas-staging-2026-11-28.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/pruebas-staging-2026-11-28.md)
- [`docs/pruebas-staging-2026-11-29.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/pruebas-staging-2026-11-29.md)
- [`docs/despliegue-1.7.13-2026-11-28.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/despliegue-1.7.13-2026-11-28.md)
- [`docs/despliegue-1.7.14-2026-11-29.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/despliegue-1.7.14-2026-11-29.md)
- [`docs/release-1.7.13.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/release-1.7.13.md)
- [`docs/handoff-casa.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/handoff-casa.md)
- [`docs/pendientes.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/pendientes.md)
