# C1 — Cobranza en sombra: pausada

**Estado:** pausada el 2026-11-29. No fusionar, no desplegar.  
**Rama:** `feat/collections-shadow` (remota), 3 commits: cobranza en modo aviso, política de acceso/CSV y exportación a Excel.  
**Etiqueta:** `c1-shadow-pausado-2026-11-29`.

## Decisión

- **Posponer** C1 hasta tener **30 socios activos** o **30 días de operación** con vencimientos reales.
- **No** probarla con datos ficticios: no valida el comportamiento real de pagos.
- **No** fusionarla ni dejarla en el menú de producción.
- Si se retoma, revisar primero el diff contra `main`, actualizar el esquema de pagos/membresías y probar en staging con datos reales anonimizados.

## Por qué

La base de producción no tiene socios. La cobranza depende de patrones reales de morosidad que aún no existen. Mantener la rama aislada cuesta menos que integrar y mantener código sin uso.

## Cómo retomar

1. Revisar `git diff main...feat/collections-shadow`.
2. Actualizar la rama con `main` y resolver el desfase.
3. Correr build y suite completa.
4. Probar en staging con datos reales (no ficticios) y revisar los avisos con recepción.
5. Si aporta, integrar en una versión nueva; si no, archivar la rama.

## Qué no hacer

- Envíos automáticos por WhatsApp/SMS.
- Recargos o moratorios automáticos.
- Fusionar “por si acaso”.
- Mezclar C1 con el arranque del gimnasio.
