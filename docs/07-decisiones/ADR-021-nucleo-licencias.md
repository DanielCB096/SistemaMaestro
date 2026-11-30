# ADR-021 — Núcleo delgado: licencias compartidas

- **Fecha:** 2026-11-30
- **Estado:** Aceptado; licencias integradas en Taller, POSale y Centro Fit (2026-11-30)
- **Hito:** Núcleo SistemaMaestro
- **Repositorio:** <https://github.com/DanielCB096/sistema-maestro-core>

## Contexto

POSale tiene licencia offline firmada dentro de su repositorio. Taller no tiene
licencia y Centro Fit sigue su propio camino. Copiar la misma lógica en cada
producto crea tres formatos, tres herramientas y tres oportunidades de error.

El plan maestro v2 y ADR-001 pospusieron un núcleo universal para no distraer la
venta de POSale. Ese riesgo sigue vigente: un kernel que intente abarcar base de
datos, UI y sincronización sería un proyecto de meses.

## Decisión

1. Crear un **núcleo delgado** en un repositorio propio
   (`sistema-maestro-core`), sin dependencias de producto.
2. Primera rebanada: **licencias offline**.
   - Payload genérico firmado con RSA-PSS/SHA-256.
   - Compatibilidad de lectura con el formato actual de POSale.
   - Prueba de 30 días y avisos; **nunca bloquea**.
   - Llave privada fuera del repositorio; llave pública por producto.
3. Cada producto integra el paquete y conserva su política de UI. El núcleo no
   escribe archivos ni conoce SQLite, MAUI ni ASP.NET.
4. No se construyen todavía: manifiesto de actualización, respaldos, panel del
   dueño ni multi-tenant. Van como rebanadas posteriores, cada una con prueba
   propia.

## Consecuencias

- Taller puede emitir licencias sin copiar POSale.
- POSale mantiene sus licencias actuales y migra cuando quiera.
- Hay una sola herramienta para generar llaves, emitir y verificar.
- El repositorio del núcleo no reemplaza la documentación de negocio de
  SistemaMaestro.
- Si una rebanada no se usa en dos productos, no se extrae.

## Alternativas descartadas

- **Copiar el código de POSale a cada producto:** rápido hoy, triple costo de
  mantenimiento mañana.
- **Kernel universal completo:** contradice ADR-001 y el tamaño del equipo.
- **Servicio de licencias en la nube:** obliga a internet y añade una dependencia
  que los clientes no aceptaron.
