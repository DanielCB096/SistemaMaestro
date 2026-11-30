# Debate: cuarto sistema de SistemaMaestro

- **Fecha:** 2026-11-30
- **Modelos:** ChatGPT (mercado y monetización), Claude (arquitectura y esfuerzo), Gemini (operación y UX)
- **Método:** dos rondas; propuestas independientes y crítica cruzada.
- **Estado:** aprobado; MVP 0.1.0 construido (ADR-025). La validación de campo sigue pendiente.

## Pregunta

¿Qué cuarto sistema conviene agregar en 2027, con futuro y viable para un solo
desarrollador? ¿Escribirlo o integrar una herramienta open source?

Restricciones: offline, Windows primero, sin nube, sin multi-sucursal, sin CFDI,
dueños no técnicos, soporte caro, Taller pausado.

## Ronda 1 — candidatos

| Modelo | Candidato principal | Esfuerzo | Mercado | Riesgo |
|---|---|---|---|---|
| ChatGPT | **Servicios técnicos/HVAC**: órdenes, equipos, cotizaciones, anticipos, preventivos | M | Amplio, ticket alto | Competencia SaaS madura |
| Claude | **Barberías y estéticas**: caja, turnos, comisiones, corte semanal | M | Amplio, ticket bajo | Fresha gratis; muchos usan celular |
| Claude | **Lavanderías**: ticket doble, estados, anticipos | S | Medio | Poca disposición a pagar; se traslapa con Taller |
| Gemini | **Lavanderías y tintorerías** | S | Medio | Margen estrecho del dueño |
| Gemini | **Estéticas y barberías** | M | Amplio | Competencia SaaS; UX exigente |
| Gemini | **Veterinarias** | M | Medio | Riesgo regulatorio y competencia barata |

## Ronda 2 — crítica cruzada

| Tema | ChatGPT | Claude | Gemini |
|---|---|---|---|
| Elección | HVAC | **Cambia a HVAC** | Estéticas (4–8 estaciones con PC) |
| Lavanderías | Descartar por ticket bajo | Descartar por demanda incierta | Descartar por margen estrecho |
| Estéticas | No invertir sin prueba de pago | Ya no es primera opción | Sí, solo locales consolidados |
| HVAC | Apuesta principal | Apuesta principal | Rechaza por captura en campo |
| Open source | No Odoo/ERPNext/Cal.com | No; solo FullCalendar como componente | No; máximo una librería UI |
| Sincronización | No | Permitiría subida única desde el teléfono | No: rompe el modelo offline |

## Acuerdos

1. **Escribir el producto**, no integrar Odoo, ERPNext ni Cal.com: traen otro
   stack, otro soporte y rompen el equipo de una persona.
2. Un solo nicho inicial, no un vertical genérico.
3. Nada de app móvil, GPS, rutas ni sincronización bidireccional en el MVP.
4. Validar con preventas antes de escribir el producto.
5. Reusar el núcleo: licencias, `health.json`, panel, respaldos y permisos.
6. Nada de CFDI, nómina, contabilidad ni portal del cliente.

## Desacuerdos

- **HVAC vs estéticas.** ChatGPT y Claude eligen HVAC por ticket y recurrencia.
  Gemini lo rechaza porque el técnico trabaja en azoteas, no frente a una PC, y
  resolverlo exige captura móvil y sincronización.
- **Captura en campo.** Claude propone que el teléfono capture sin conexión y
  suba datos nuevos al Wi-Fi de la oficina. Eso ya es sincronización de un solo
  sentido: más complejidad, conflictos y soporte.
- **Estéticas.** ChatGPT duda de la disposición a pagar por Fresha gratis;
  Gemini responde que solo aplica a locales con recepción fija y PC, no al
  micro-negocio que vive del celular.

## Veredicto

**Barberías y estéticas establecidas, con 4–8 estaciones y PC en recepción.**

Por qué:

- Es el único candidato que respeta “un solo dispositivo, sin sync”: todo ocurre
  en el mostrador.
- Reutiliza POSale (caja, tickets, permisos, PIN, respaldos) y agrega solo dos
  piezas: turnos y comisiones.
- El dolor es concreto y medible: comisiones calculadas a mano, discusiones de
  quincena y robo hormiga.
- Es más rápido de validar y construir que HVAC, sin deuda de campo.

**Dissent explícito:** ChatGPT y Claude prefieren HVAC. Su argumento es válido
(mayor ticket y mantenimiento recurrente), pero exige resolver la captura del
técnico fuera de la oficina o aceptar un flujo de papel. Para un solo
desarrollador, eso es exactamente el tipo de complejidad que multiplica soporte.
HVAC queda como segunda apuesta, solo con flujo de oficina y sin app de campo.

**Lavanderías: descartado.** Es barato de construir, pero el ticket y la
disposición a pagar no sostienen el soporte, y se parece demasiado a Taller.

## MVP — 5 funciones

1. Catálogo de servicios y productos de reventa, con precio y stock simple.
2. Turnos del día por estación o estilista en un solo equipo (walk-in y cita
   local), sin reservas web.
3. Cobro en mostrador con ticket y servicio asignado al empleado.
4. Comisión automática por empleado y servicio, con liquidación semanal
   protegida por PIN.
5. Corte de caja, respaldo verificable, `health.json`, panel y licencia offline
   desde el núcleo.

## Validación en 30 días (sin escribir el producto)

- Visitar 15 estéticas o barberías con 4+ estaciones y PC en recepción.
- Llevar una maqueta navegable que calcule comisiones reales e imprima un ticket
  térmico.
- Meta: **4 preventas con anticipo de $500 MXN** para licencia fundador.
- Señales de apoyo: 8 de 15 dicen que comisiones o caja les cuestan dinero o
  pleitos; 3 de 5 usan la maqueta en la semana 3.

**Cancelación:** menos de 4 anticipos, o más de 70% de los locales objetivo sin
PC en recepción. En ese caso no se construye y el año se dedica a vender POSale y
Centro Fit.

## Qué NO construir

- Agenda en línea, reservas web, recordatorios por API de WhatsApp o SMS.
- App para estilistas, sincronización multi-dispositivo o nube.
- Programa de lealtad, puntos o marketplace.
- Nómina, IMSS o CFDI.
- Inventario complejo de productos químicos por mililitro.
- Integrar Odoo, ERPNext o Cal.com; como máximo una librería de calendario MIT.

## Nota sobre datos de mercado

Las cifras de competidores, precios y tamaño de mercado citadas por los modelos
**no se verificaron** en este documento. Son hipótesis para la validación de
campo, no evidencia.
