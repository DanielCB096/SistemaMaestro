# Decisión de continuidad — próximos 30 días (2026-11-28)

**Modelos consultados:** ChatGPT (producto y monetización), Claude (arquitectura y riesgo) y Gemini (operación y UX).  
**Método:** dos rondas. Ronda 1 independiente y ronda 2 de crítica cruzada con resumen neutral.  
**Contexto verificado:** POSale funcionalmente completo en Windows (545 pruebas, H1–H6, licencia offline y kit de piloto), Clara 1.5.1 independiente y Taller & Servicio Express solo propuesto (ADR-018).  
**Decisión:** **A — cerrar la validación de campo y ejecutar el piloto de POSale**. La validación comercial (E) va en paralelo, en versión mínima. Clara, Taller y gimnasio quedan congelados 30 días.

## Ajuste del dueño (2026-11-28)

No hay una tienda piloto disponible todavía. Se prepara el [kit de piloto POSale](../09-pendientes/piloto-posale/README.md) para ejecutarlo cuando exista una tienda y se inicia la **validación de Taller & Servicio Express** mientras tanto. El piloto de POSale no se abandona: queda listo y esperando tienda. Taller solo avanza a validación; su MVP completo sigue condicionado a 3 pilotos con pago parcial ([plan](../01-plan/taller-plan-validacion.md)).

**Segundo ajuste (2026-11-28):** Taller & Servicio Express queda **en pausa** y gym-dotnet pasa a ser el trabajo activo. El sistema ya está en producción (1.7.9), 1.7.13 está validado en staging y el historial de membresía está reaplicado y listo para prueba viva. El piloto de POSale sigue esperando tienda. Taller conserva su plan y se retoma después de cerrar gym-dotnet.

## Veredicto

Los tres modelos coincidieron: el mayor riesgo ya no es técnico, es de mercado. POSale tiene 545 pruebas, pero todavía no ha demostrado que un negocio real lo instala, lo usa a diario y paga por él.

No se construyen funciones nuevas durante los próximos 30 días. Solo se corrigen defectos que impidan cobrar o pongan en riesgo los datos.

## Acuerdos

| Tema | Decisión |
|---|---|
| Prioridad | Piloto de POSale |
| Negocios | 2 iniciales del mismo segmento (abarrote o minisúper); tercero como reserva |
| Android | Prueba acotada en la semana 1; si el bloqueo no se resuelve, se congela y el piloto corre 100% Windows |
| Comercial | Acuerdo de piloto de 1 hoja y one-pager en la semana 1; conversación de precio desde la semana 3 y cierre al día 30 |
| Producto | Congelado; solo bloqueadores |
| Clara / Taller / gimnasio | Congelados durante los 30 días |
| Nube, CFDI, multitienda, sincronización | Fuera de alcance |

## Verificaciones de campo (máximo 5)

1. Instalación limpia en una PC ajena al entorno de desarrollo.
2. Funcionamiento en un segundo equipo Windows, incluida la licencia offline.
3. Corte de energía real durante una venta abierta; integridad de SQLite y recuperación.
4. Escáner físico con al menos dos modelos económicos y flujo completo de venta.
5. Operación autónoma del dueño: venta, inventario, corte y respaldo sin ayuda directa.

Android se prueba aparte, con tope de 2 días: bloqueo de pantalla/app y continuidad. No es requisito para arrancar el piloto.

## Plan de 30 días

| Periodo | Actividad | Resultado |
|---|---|---|
| Días 1–4 | Instalación limpia, segundo equipo, corte de energía, escáner y Android acotado | Validación técnica |
| Días 4–5 | Acuerdo de piloto de 1 hoja y one-pager | Formalidad comercial |
| Días 6–10 | Selección y onboarding de 2 negocios; capacitación de 30–60 min | Piloto iniciado |
| Días 11–25 | Operación real; visita o llamada cada 3 días; registrar incidencias y uso autónomo | Evidencia de adopción |
| Días 26–30 | Precio, contrato y decisión con datos | Continuar, corregir o detener |

## Métrica de éxito

Al día 30:

- Al menos **2 negocios** operando POSale de forma autónoma durante **10 de sus últimos 14 días operativos**.
- Al menos **75% de sus ventas diarias** registradas en POSale, sin recordatorios.
- **Cero pérdidas de datos** no recuperables.
- Al menos **1 negocio dispuesto a pagar** el precio ofrecido.

## Condición de cancelación

- Tras contactar 10 prospectos no se consiguen 2 pilotos activos.
- Pérdida o corrupción de datos reproducible que no se corrija y verifique en 10 días.
- Ningún negocio usa POSale por voluntad propia después de 3 semanas.
- Más de 2 bloqueos graves en hora pico que impidan cobrar.

Si se cumple una condición, se detiene la expansión y se reevalúa el foco, incluido mover la atención a Clara.

## Riesgos que no se habían considerado

- **Sesgo del desarrollador presente:** el negocio puede usar el sistema por cortesía o porque el desarrollador resuelve todo. Mitigación: desde la semana 3, el dueño opera sin intervención y se registra cada ayuda manual.
- **Fatiga de captura del catálogo:** si dar de alta cientos de productos es lento, el piloto muere el primer día. Mitigación: alta ultrarrápida desde el primer escaneo (“producto no encontrado → precio y listo”) o importación asistida antes de la instalación.

## Qué no hacer

- No construir Taller & Servicio Express, núcleo ni gimnasio.
- No publicar Clara en paralelo.
- No agregar funciones nuevas por intuición.
- No fijar precio ni contrato definitivo antes de la semana 3.
- No prometer nube, CFDI, multitienda ni sincronización.

## Siguiente paso verificable

Preparar el checklist de validación de campo y la lista de 10 prospectos; agendar la instalación limpia y el corte de energía real en los primeros 4 días. El piloto no arranca hasta que esas verificaciones pasen.

## Referencias

- [Pendientes de POSale](../09-pendientes/tienda-pendientes.md)
- [Piloto de POSale](https://github.com/DanielCB096/tienda/tree/main/SistemaTienda/docs/08-piloto)
- [Handoff de Clara](../09-pendientes/clara-handoff.md)
- [ADR-018 — Taller & Servicio Express](../07-decisiones/ADR-018-taller-servicio-express.md)
