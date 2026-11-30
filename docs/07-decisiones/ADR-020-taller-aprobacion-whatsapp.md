# ADR-020 — Aprobación de cotización por WhatsApp en Taller

- **Fecha:** 2026-11-30
- **Estado:** Implementado en Taller 0.2.0 (2026-11-30); pendiente validar con talleres
- **Producto:** [Taller & Servicio Express](../03-producto/taller-servicio-express.md)
- **Diseño completo:** <https://github.com/DanielCB096/Taller-Servicio-Express/blob/main/docs/whatsapp-aprobacion.md>

## Contexto

En el MVP, el técnico puede editar el total después del diagnóstico, pero no hay
un flujo para avisar al cliente ni para registrar su aprobación. En la práctica,
cuando la reparación cuesta más que la cotización inicial, el taller resuelve por
llamada o WhatsApp fuera de la app. Eso deja dos riesgos:

- Se repara sin autorización documentada.
- El cliente rechaza y no hay claridad sobre cuánto cobrar por el diagnóstico.

Se consultó a ChatGPT, Claude y Gemini en dos rondas. Las tres coincidieron en
construir **solo el núcleo de recotización y aprobación** ahora, y dejar la
automatización para después del piloto.

## Decisión

1. Agregar los estados **`esperando_aprobacion`** y **`rechazado`**.
2. Si el total supera el estimado inicial, la orden se bloquea en
   `esperando_aprobacion` hasta registrar una decisión.
3. La aprobación es un registro sobre una **versión de cotización**, no un estado.
   Al aprobar, la orden vuelve a `diagnostico` y sigue el flujo normal.
4. Si el cliente rechaza, el total se ajusta a la **cuota de diagnóstico**
   configurada en recepción; el excedente del anticipo se devuelve mediante una
   tabla `refunds`, no con pagos negativos.
5. La evidencia mínima es texto de respuesta + canal + fecha real + usuario;
   la captura es opcional.
6. Sin API de WhatsApp: se usa `wa.me` y el envío se registra manualmente.

## Consecuencias

- Migración v2: `orders.diagnosis_fee_cents`, `quote_versions`, `refunds`.
- Nuevos bloqueos: reparar sin aprobación vigente y entregar con saldo neto
  distinto de cero.
- El corte resta devoluciones y muestra el neto por método.
- El ticket de recepción debe informar la cuota de diagnóstico.
- Se requieren pruebas nuevas para gate, aprobación, rechazo, devolución y corte.
- Validar el texto legal con un abogado antes del piloto; no es asesoría legal.

## Métrica

≥90 % de las recotizaciones registran decisión antes de reparar, captura en
<60 segundos y cero disputas por cobros sin aprobación.

## Alternativas descartadas

- **WhatsApp Business API / bots:** costo, aprobación de plantillas y dependencia
  de Meta; no hace falta para 3 pilotos.
- **Pago negativo en la misma tabla:** rompe la regla de pagos positivos y
  ensucia el corte; se prefiere una tabla de devoluciones.
- **Solo monto aprobado sin versión:** no prueba qué se envió ni soporta cambios
  posteriores.
