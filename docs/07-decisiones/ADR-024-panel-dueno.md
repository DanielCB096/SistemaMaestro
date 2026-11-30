# ADR-024 — Panel del dueño: app Windows de solo lectura

- **Fecha:** 2026-11-30
- **Estado:** Implementado en WPF 0.1.0 (2026-11-30); pendiente MSI y piloto
- **Repositorio:** <https://github.com/DanielCB096/panel-dueno>
- **Producto:** [Panel del dueño](../03-producto/panel-dueno.md)
- **Relacionado:** [ADR-023](ADR-023-reporte-salud.md)

## Contexto

POSale, Centro Fit y Taller ya escriben `health.json`, pero el dueño no tiene una
vista única. Se evaluaron cuatro opciones: app Windows, panel web local con PWA
en LAN, PWA con archivos exportados y panel dentro de cada producto.

ChatGPT y Claude recomendaron la app Windows; Gemini defendió el teléfono por
LAN. La LAN exige emparejamiento, HTTPS válido, firewall y una superficie de
soporte que el equipo todavía no puede sostener para tres pilotos.

## Decisión

1. Construir primero una **app Windows de escritorio, solo lectura**.
2. Leer `health.json` desde `%ProgramData%\SistemaMaestro\health\` con respaldo en
   `instances.json` y selector manual.
3. No abrir bases, no llamar APIs de producto, no escribir en sus carpetas.
4. Mostrar semáforo por producto y global, licencia, respaldo verificado y avisos
   accionables.
5. No incluir LAN, nube, cuentas, push ni acciones de escritura en el MVP.
6. Reevaluar una PWA LAN solo después del piloto, con emparejamiento por QR,
   token revocable, HTTPS válido y firewall de red privada.

## Consecuencias

- La primera versión no requiere puertos ni certificados.
- Los productos deben publicar una copia de `health.json` en ProgramData o
  registrar su ruta.
- El panel puede mostrar “Desconocido” cuando el archivo está viejo o inválido;
  eso es preferible a un falso verde.
- El panel no debe convertirse en un ERP: no muestra ventas, socios ni caja.

## Alternativas descartadas

- **Panel web LAN ahora:** seguridad y soporte prematuros.
- **PWA con archivos manuales:** nadie exporta archivos cada semana.
- **Panel dentro de cada producto:** no da la vista cruzada que se busca.
