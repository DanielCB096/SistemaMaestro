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

- **Producción:** servicio `centrofitgymservice` en **1.7.13**, healthy desde el 2026-11-28 09:09.
- **1.7.13:** desplegado con MSI, respaldo verificado y rollback en `D:\GymRollback\20261128_pre_1.7.13`. `/health` 200, 41 tablas, `audit.view`, endpoints sin token en 401. Pendiente el humo con credenciales reales (login owner/MFA, acceso y pago).
- **1.7.14:** preparada y **validada en staging** (2026-11-29): D (historial) + corrección TOTP Base32; MSI de 48.18 MB, 142/142 pruebas y MFA de punta a punta con código calculado. **Pendiente desplegar en producción.**
- **Historial de membresía (D):** **fusionado a `main`** (`013f717`). Build 0 errores, **138/138** pruebas; **prueba viva en staging OK**: alta, dos renovaciones encadenadas, congelar/reanudar, cancelar con motivo, pago y reasignación con crédito; la línea de tiempo del modal mostró fecha, plan, importe, motivo y usuario. **No va en el MSI 1.7.13**; se entrega en 1.7.14 con el backfill marcado. El alta con plan ya registra `created`.
- **MFA del owner:** **desactivado y reactivado el 2026-11-29** con los códigos de respaldo (9 disponibles), porque la app no mostraba la entrada; el secreto TOTP se genera en Base64 y las apps esperan Base32. La contraseña no se tocó y el servicio sigue healthy. Se corrige en 1.7.14 y se reconfigura con QR y códigos nuevos.
- **Cobranza (C1):** rama `feat/collections-shadow` con cobranza en modo aviso y exportación; **no fusionada**.
- **Siguiente:** desplegar 1.7.14, reconfigurar MFA con QR Base32, preparar el backfill de D y evaluar C1 en sombra.

Documentos de trabajo en el repo `gym-dotnet`:

- [`docs/pruebas-staging-2026-11-28.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/pruebas-staging-2026-11-28.md)
- [`docs/pruebas-staging-2026-11-29.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/pruebas-staging-2026-11-29.md)
- [`docs/despliegue-1.7.13-2026-11-28.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/despliegue-1.7.13-2026-11-28.md)
- [`docs/release-1.7.13.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/release-1.7.13.md)
- [`docs/handoff-casa.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/handoff-casa.md)
- [`docs/pendientes.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/pendientes.md)
