# Núcleo delgado de SistemaMaestro

**Fecha:** 2026-11-30
**Estado:** licencias y reporte de salud integrados en los cuatro productos; manifiesto en POSale y disponible para los demás.
**Repo:** <https://github.com/DanielCB096/sistema-maestro-core> (tag `v0.1.0`).
**Decisión:** [ADR-021](../07-decisiones/ADR-021-nucleo-licencias.md).

## Principio

No construir una plataforma universal. Extraer solo lo que ya está duplicado,
es estable y no arrastra la base de datos ni la UI de un producto.

> Un núcleo que se pueda entender en una tarde y probar sin instalar ningún
> producto.

## Alcance

| Rebanada | Qué comparte | Estado |
|---|---|---|
| 1. Licencias | Formato firmado, verificación, prueba, avisos | **En implementación** |
| 2. Manifiesto de versión | Versión, esquema, hash, firma y rollback | Después |
| 3. Contrato de respaldo/salud | `health.json`, resumen de licencia y respaldo | **Implementado 0.3.0** |
| 4. Panel del dueño | App Windows que lee `health.json` | **Implementado** (WPF 0.2.0) |

## Fuera de alcance

- Multi-tenant, nube obligatoria, sincronización.
- Un motor de base de datos o un esquema universal.
- Un shell de UI compartido.
- CFDI, nómina o contabilidad.
- Reemplazar las reglas de negocio de POSale, Centro Fit, Taller o Estilo Maestro.

## Rebanada 1 — Licencias

### Problema

POSale ya tiene licencia offline firmada, pero vive dentro de su repositorio.
Taller no tiene licencia. Centro Fit tiene su propio camino. Copiar el código en
cada producto garantiza tres formatos y tres herramientas distintas.

### Diseño

- **Payload genérico** (JSON):
  `version`, `product`, `customer`, `licenseId`, `issued`, `type`, `seats`,
  `supportUntil`, `features`, `notes`.
- **Sobre portable:** payload en base64 + firma RSA-PSS/SHA-256.
- **Llave pública por producto** incrustada en la app; llave privada solo en la
  máquina del proveedor, fuera del repositorio.
- **Sin atadura al hardware.** La licencia es perpetua; el soporte tiene fecha.
- **Nunca bloquea la operación.** El núcleo devuelve un estado con aviso; el
  producto decide cómo mostrarlo.
- **Prueba de 30 días** desde la primera apertura, con el estado persistido por
  el producto (el núcleo no escribe archivos).
- **Compatibilidad POSale:** el lector acepta los nombres en español
  (`producto`, `cajas`, `licenciaId`, `emitida`, `soporteHasta`) además del
  formato nuevo, para no invalidar licencias ya emitidas.

### Contrato

```csharp
var verificacion = LicenseVerifier.Verify(contenido, publicKeyPem, "taller");
var estado = LicenseEvaluator.Evaluate(
    verificacion.License,
    verificacion.IsValid,
    firstRun: DateTime.Today.AddDays(-10),
    now: DateTime.Today,
    supportWarningDays: 30);
```

`estado.Level`: `licensed`, `trial`, `trial_expired`, `invalid`,
`support_expired` (aviso, no bloqueo).

### Herramienta

CLI `sistema-maestro`:

```bash
sistema-maestro keygen --private ~/.sistema-maestro/private.pem --public public.pem
sistema-maestro issue --product taller --customer "Taller X" --license-id T-001 \
  --seats 1 --support-until 2027-11-30 --private ~/.sistema-maestro/private.pem \
  --out licencia.sml
sistema-maestro verify --public public.pem --file licencia.sml --product taller
```

## Por qué licencias primero

- Es el requisito comercial inmediato de Taller y del resto del catálogo.
- Tiene pruebas claras y no toca bases de datos.
- Permite validar el patrón de extracción antes de intentar respaldos o panel.
- Es reversible: un producto puede seguir con su licencia actual mientras migra.

## Manifiesto 0.2.0

- Payload: producto, versión, esquema, fecha, URL, SHA-256, canal y notas.
- Firma RSA-PSS/SHA-256 y verificación con la llave pública del producto.
- CLI `manifest create` / `manifest verify`.
- Evaluador: actualización disponible, respaldo por esquema y rechazo de downgrade.
- No descarga ni instala: cada producto conserva su instalador y rollback.

## Reporte de salud 0.3.0

- `health.json` con producto, versión, esquema, licencia, último respaldo y avisos.
- `HealthCodec` valida, lee y calcula SHA-256/tamaño del respaldo.
- CLI `health show`, `health verify`, `health backup`.
- No se firma ni se envía solo: es local y lo lee soporte/panel.

## Siguientes rebanadas

1. **Manifiesto de versión** con el mismo sobre firmado: producto, versión,
   esquema mínimo, hash del paquete y notas.
2. **Contrato de salud/respaldo** para que el soporte vea versión, licencia y
   último respaldo sin leer la base.
3. **Panel del dueño** solo cuando existan 3 productos con clientes reales.

## Riesgos

| Riesgo | Mitigación |
|---|---|
| Copiar una licencia a otro negocio | Se acepta; el control real es soporte y relación comercial |
| Llave privada filtrada | Vive fuera del repo; rotación documentada |
| Formatos divergentes | Un solo codec y pruebas de compatibilidad |
| Núcleo se vuelve plataforma | Cada rebanada debe resolver duplicación real y probarse sola |
