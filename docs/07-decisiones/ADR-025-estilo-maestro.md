# ADR-025 — Cuarto producto: Estilo Maestro

- **Fecha:** 2026-11-30
- **Estado:** Aceptado; MVP 0.1.0 implementado, validación de campo pendiente
- **Producto:** [Estilo Maestro](../03-producto/estilo-maestro.md)
- **Origen:** [Debate del cuarto sistema](../03-producto/debate-cuarto-sistema-2026-11-30.md)
- **Relacionado:** [ADR-020](ADR-020-taller-aprobacion-whatsapp.md), [ADR-024](ADR-024-panel-dueno.md)

## Contexto

La suite tiene POSale (tienda), Centro Fit (gimnasio) y Taller (servicios). Se
evaluaron tres verticales para 2027: servicios técnicos/HVAC, barberías/estéticas
y lavanderías.

HVAC tiene mayor ticket, pero exige captura en campo y sincronización. Para un
solo desarrollador, eso multiplica soporte. Lavanderías es barato de construir,
pero el ticket no sostiene el soporte y se parece a Taller.

## Decisión

1. Construir **Estilo Maestro** para barberías y estéticas establecidas.
2. Un solo dispositivo en recepción, sin sincronización ni nube.
3. Reusar el patrón de Taller (ASP.NET Core + SQLite + React) y el núcleo
   compartido para licencia, respaldo y salud.
4. Cinco funciones de MVP: agenda, cobro, comisiones, caja y núcleo.
5. No integrar Odoo, ERPNext ni Cal.com; se escribe sobre el stack propio.
6. Validar con 4 preventas antes de vender; el MVP no sustituye la validación.

## Consecuencias

- La suite cubre cuatro verticales con el mismo contrato de licencia y salud.
- El panel del dueño pasa a vigilar cuatro productos (0.2.0).
- El producto comparte reglas de dinero, respaldo y avisos con los demás.
- Riesgo principal: competencia SaaS gratuita y disposición a pagar. Por eso la
  validación con anticipos es condición, no un paso opcional.
- Segundo riesgo: el producto se parece a POSale. Se diferencia por turnos,
  comisiones y liquidación, no por inventario.

## Alternativas descartadas

- **HVAC ahora:** mayor ingreso, pero captura en campo y sync.
- **Lavanderías:** ticket bajo y traslape con Taller.
- **Integrar un ERP open source:** otro stack, otro soporte.
