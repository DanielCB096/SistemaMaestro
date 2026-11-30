# Pendiente: confianza operativa

- **Fecha:** 2026-11-30
- **Estado:** ampliada a [Blindaje y piloto](blindaje-y-piloto.md); respaldo pendiente en la PC de casa
- **Origen:** [Debate de la siguiente rebanada](../03-producto/debate-siguiente-rebanada-2026-11-30.md)
- **Decisión:** respaldo verificado de Centro Fit + restauración real + paquete de
  soporte en un clic. El actualizador firmado unificado se pospone.

## Alcance

| # | Entregable | Criterio de aceptación |
|---|---|---|
| 1 | Respaldo de SQL Server en Centro Fit, diario y manual, retención configurable | Un respaldo automático aparece con fecha, tamaño y hash en `health.json` |
| 2 | Verificación real: `RESTORE VERIFYONLY` + restauración a base temporal y conteo de filas clave | La base temporal abre, cuenta y se elimina sin tocar la base viva |
| 3 | Estado en `health.json` y panel: último respaldo, hash, verificación y última restauración probada | El panel distingue “hash verificado” de “restauración probada” |
| 4 | ZIP de soporte en un clic desde el panel, con vista previa | El ZIP contiene salud, versiones, manifiesto, logs y resultado del respaldo; sin datos de clientes |
| 5 | Avisos de renovación 30/15/0 en panel y productos | El aviso aparece sin bloquear; la activación sigue en cada producto |

## Orden

1. Centro Fit: respaldo y verificación (semanas 1–3).
2. Panel: ZIP de diagnóstico y etiquetas correctas (semanas 3–5).
3. Restauración real de Centro Fit y un POSale en máquina limpia (semana 6).
4. Piloto con 2–3 clientes y medición de tickets (semanas 6–8).

## Evidencia exigida

- Fecha, hash y número de filas de cada restauración probada.
- Captura del panel con “Restauración probada” y su fecha.
- Conteo de tickets resueltos solo con el ZIP.

## Fuera de alcance

- Instalador maestro y actualizador con rollback.
- Acciones del panel sobre los productos.
- Cobro formal de “Care” antes de la restauración probada.
- Cambios de esquema o del contrato de salud más allá de campos aditivos.

## Nota sobre la etiqueta actual

El panel llama “Verificado” a que el SHA-256 coincide. Eso no prueba que el
respaldo se pueda restaurar. Mientras no exista restauración probada, la etiqueta
debe ser **“Hash verificado”**.
