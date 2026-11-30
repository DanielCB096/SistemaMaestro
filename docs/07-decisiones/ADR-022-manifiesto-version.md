# ADR-022 — Manifiesto de versión firmado en el núcleo

- **Fecha:** 2026-11-30
- **Estado:** Implementado en `sistema-maestro-core` 0.2.3 e integrado en POSale (2026-11-30); disponible para Taller y Centro Fit
- **Repositorio:** <https://github.com/DanielCB096/sistema-maestro-core>
- **Relacionado:** [ADR-021](ADR-021-nucleo-licencias.md), [actualizaciones](../../04-operacion/actualizaciones.md)

## Contexto

POSale ya tiene un manifiesto de versión y un actualizador con respaldo y
rollback. Taller y Centro Fit no tienen un formato común. Copiar el manifiesto
en cada producto vuelve a crear tres formatos y tres validaciones distintas.

La primera rebanada del núcleo (licencias) demostró que se puede compartir un
payload firmado sin arrastrar base de datos ni UI. El manifiesto es la siguiente
pieza natural: describe una versión publicada y permite decidir si conviene
actualizar.

## Decisión

1. Agregar al núcleo un **manifiesto de versión firmado** con RSA-PSS/SHA-256.
2. Campos: producto, versión de app, versión de esquema, fecha, URL del paquete,
   SHA-256, canal y notas.
3. El núcleo ofrece:
   - `ManifestCodec.Create/Verify`.
   - `ManifestCodec.ComputeSha256` para calcular el hash del paquete.
   - `ManifestEvaluator` para decidir si hay actualización, si requiere respaldo
     por cambio de esquema y si se rechaza un esquema menor.
4. El núcleo **no descarga, no instala y no reinicia**. Cada producto conserva su
   instalador y su política de rollback.
5. No se implementa todavía un servidor de actualizaciones ni una nube.

## Consecuencias

- Taller podrá publicar un `.smlm` firmado con el mismo mecanismo de licencias.
- POSale podrá migrar su manifiesto actual a este formato con un adaptador.
- El producto sigue siendo responsable de respaldar antes de aplicar un cambio
  de esquema.
- Un manifiesto con esquema menor se rechaza; uno con esquema mayor exige
  respaldo.
- La llave privada sigue fuera del repositorio.

## Alternativas descartadas

- **Manifiesto sin firma:** cualquiera podría publicar una actualización.
- **Actualizador compartido completo:** demasiado alcance; cada producto tiene
  instaladores y ciclos distintos.
- **Servicio central de actualizaciones:** obliga a internet y a mantener
  infraestructura que el cliente no pidió.
