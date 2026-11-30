# Handoff: continuar desde casa

- **Fecha:** 2026-11-30
- **Estado:** panel con paquete de soporte listo; Centro Fit y prueba limpia de POSale pendientes en casa
- **Iniciativa:** [Blindaje y piloto](blindaje-y-piloto.md)

## Lo que ya está en GitHub

| Repo | Estado |
|---|---|
| `panel-dueno` | **0.3.0**, tag `v0.3.0`, commit `7da6916`; ZIP de soporte saneado y 11 pruebas |
| `estilo-maestro` | **0.6.0**, tag `v0.6.0`, congelado hasta 2 preventas |
| `sistema-maestro-core` | **0.4.0**, tag `v0.4.0` |
| `SistemaMaestro` (docs) | Este handoff y la iniciativa 2027 |
| `tienda` | **Release draft** `v1.0.0-piloto` con el ZIP de POSale (no público) |

El ZIP no se versiona en el repo: está adjunto al **release draft** de `tienda`.
Solo lo ven las cuentas con acceso al repositorio; no aparece al público.

## 1. Centro Fit: respaldo SQL Server (prioridad)

Requiere la PC de casa con SQL Server.

1. Implementar respaldo diario (`BACKUP DATABASE ... TO DISK`) con retención 7 días.
2. Copiar el `.bak` a una carpeta local y a USB si está conectada.
3. Verificar con `RESTORE VERIFYONLY` y una restauración real a base temporal.
4. Escribir el resultado en `health.json` (campos aditivos) y publicar al panel.
5. Probar el panel con el reporte real de Centro Fit.

Evidencia: restauración con datos que cuadran y `panel` mostrando “Restauración probada”.

## 2. POSale: instalación limpia

El paquete ya está generado y subido como draft:

- Release: `tienda` → `v1.0.0-piloto`
- Asset: `POSale-1.0.0-win-x64.zip` (112.7 MB)
- SHA-256: `2E1A0DCAF52520E98ED5C13D21A58C0C7D0CE6214334AE958463B8DEF3C0482E`
- En GitHub: **Releases → Drafts** (solo con acceso; no es público)

También se puede regenerar:

```powershell
cd C:\opentelemety\SistemaMaestro
powershell -ExecutionPolicy Bypass -File scripts\h5-empaquetar.ps1 -Version 1.0.0 -Salida dist
```

Luego:

1. Copiar el ZIP y `scripts\h5-instalar.ps1` a un USB.
2. Seguir `SistemaTienda/docs/08-piloto/instalacion-y-dia-0.md`.
3. Probar en un Windows sin SDK ni .NET:
   - instalar,
   - abrir,
   - crear tienda,
   - vender en efectivo,
   - respaldar y restaurar,
   - imprimir ticket,
   - desinstalar conservando datos.
4. Anotar cada paso improvisado; si hay más de uno, corregir la guía.

## 3. Panel: paquete de soporte

El botón **Paquete de soporte** guarda en:

```text
Escritorio\SistemaMaestro-soporte\SistemaMaestro-soporte-<fecha>.zip
```

Contenido: `salud/*.json` saneado, `diagnostico.txt`, `equipo.txt` y `LEEME.txt`.
No incluye clientes, folios, rutas ni ventas.

En casa, probarlo con los reportes reales de Centro Fit y POSale; confirmar que
el ZIP no contiene datos de clientes.

## 4. Piloto POSale

1. Preparar el kit con `scripts/piloto-preparar.ps1`.
2. Visitar 15 tiendas con PC en mostrador.
3. Meta: **1 piloto de POSale** con fecha y responsable.
4. Usar `SistemaTienda/docs/08-piloto/` para instalación, capacitación y bitácora.

## Qué no hacer

- Abrir un quinto producto.
- MSI, actualizador o firma antes de una venta.
- Tocar Estilo Maestro (congelado) o Taller (pausado).
- Subir binarios o datos de clientes a GitHub.
- Cobrar “Care” antes de un segundo cliente.

## Criterio de avance

- Centro Fit con respaldo y restauración probados.
- POSale instalado en un equipo limpio.
- Panel con ZIP probado con reportes reales.
- 1 piloto de POSale comprometido.
