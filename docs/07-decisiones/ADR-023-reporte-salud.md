# ADR-023 — Reporte de salud compartido

- **Fecha:** 2026-11-30
- **Estado:** Implementado en el núcleo 0.3.0 e integrado en Taller 0.4.0, POSale y Centro Fit (2026-11-30)
- **Repositorio:** <https://github.com/DanielCB096/sistema-maestro-core>
- **Relacionado:** [ADR-021](ADR-021-nucleo-licencias.md), [ADR-022](ADR-022-manifiesto-version.md)

## Contexto

Soporte necesita saber, sin abrir la base ni pedir acceso remoto:

- qué producto y versión está instalado,
- qué esquema usa,
- si la licencia está activa o en prueba,
- cuándo fue el último respaldo y si se verificó,
- qué avisos tiene la instalación.

Hoy cada producto guarda algo distinto y el dueño no tiene una vista común. Un
panel del dueño sin un contrato de datos sería una integración a medida por
producto.

## Decisión

1. Agregar un **reporte de salud** JSON (`health.json`) al núcleo.
2. Campos: producto, versión, esquema, fecha, licencia resumida, último respaldo,
   avisos y notas.
3. El producto **escribe** el archivo; el núcleo solo lo lee, valida y calcula el
   hash/tamaño del respaldo.
4. El reporte **no se firma** en esta versión: es local y se usa para soporte y
   panel. Si se transporta fuera del equipo, se hará con el paquete de soporte y
   su propio control.
5. El núcleo no abre SQLite, SQL Server ni la red.

## Consecuencias

- Taller, POSale y Centro Fit pueden publicar el mismo formato.
- El panel del dueño se puede construir después leyendo `health.json`.
- El reporte no sustituye el respaldo ni la verificación de integridad; solo
  registra el resultado.
- Incluye rutas locales y datos del cliente; no se envía automáticamente.
- La integración exige que cada producto actualice el archivo al arrancar, al
  respaldar y al cambiar licencia.

## Alternativas descartadas

- **Panel leyendo directamente cada base:** acopla el panel a tres esquemas y
  requiere credenciales.
- **Telemetría en la nube:** contradice el modo offline y la privacidad.
- **Reporte firmado con la llave del producto:** útil para transporte, pero
  innecesario para un archivo local; se puede añadir sin cambiar el formato.
