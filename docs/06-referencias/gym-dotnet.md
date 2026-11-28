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

## Estado 2026-11-28

- **Producción:** servicio `centrofitgymservice` en **1.7.9**, healthy.
- **1.7.13:** MSI y ZIP generados. Validado en staging sobre una copia de producción: `/health` 200, versión 1.7.13, 42 tablas y permiso `audit.view`. **Pendiente la ventana de despliegue con UAC.**
- **Historial de membresía (D):** **fusionado a `main`** (`013f717`). Build 0 errores, **138/138** pruebas; staging con 43 tablas y `GYM_MEMBERSHIP_EVENTS`. **Prueba viva en staging OK (2026-11-28):** alta, dos renovaciones encadenadas, congelar/reanudar, cancelar con motivo, pago y reasignación con crédito; la línea de tiempo del modal mostró fecha, plan, importe, motivo y usuario. El alta con plan ahora registra `created`. Pendientes: backfill marcado y decidir si el congelamiento recorre el vencimiento.
- **Cobranza (C1):** rama `feat/collections-shadow` con cobranza en modo aviso y exportación; **no fusionada**.
- **Siguiente:** desplegar 1.7.13 en ventana con UAC; después evaluar C1 en sombra y preparar el backfill de D.

Documentos de trabajo en el repo `gym-dotnet`:

- [`docs/pruebas-staging-2026-11-28.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/pruebas-staging-2026-11-28.md)
- [`docs/release-1.7.13.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/release-1.7.13.md)
- [`docs/handoff-casa.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/handoff-casa.md)
- [`docs/pendientes.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/pendientes.md)
