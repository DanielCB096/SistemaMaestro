# Taller & Servicio Express — plan de validación y MVP

**Estado:** aprobado para validación; **pausado** el 2026-11-28 por decisión del dueño. Se retoma después de gym-dotnet.  
**Decisión:** [ADR-018](../07-decisiones/ADR-018-taller-servicio-express.md).  
**Producto:** [taller-servicio-express.md](../03-producto/taller-servicio-express.md).  
**Regla:** no se escribe el MVP completo hasta tener **3 talleres piloto con pago parcial**.

## Por qué validar antes de programar

El dolor es real, pero el mercado no está probado. Un taller puede decir “sí, me interesa” y no pagar. La validación debe medir:

- Si hoy pierde órdenes, anticipos o saldos.
- Si acepta cambiar la libreta por un sistema.
- Si paga una parte para entrar al piloto.
- Si usa el sistema para la mayoría de sus órdenes.

## Cronograma de 30 días

| Días | Actividad | Meta |
|---|---|---|
| 1–3 | Lista de 15 talleres de celulares, cómputo o electrónica | 15 prospectos |
| 4–10 | 8–15 entrevistas de 20–30 min | 8 reconocen el problema como importante |
| 11–14 | Demo con ticket impreso y tablero | 3 aceptan pilotear con pago parcial |
| 15–30 | Operación real en 3 talleres | ≥2 usan el sistema para ≥80% de sus órdenes |
| 30 | Decisión | Continuar, extender o cancelar |

## Guion de entrevista (20–30 min)

1. ¿Cuántas órdenes recibe al día y dónde las anota?
2. ¿Cuánto cobra de anticipo y cómo lo registra?
3. ¿Cómo avisa al cliente que el equipo está listo?
4. ¿Qué pasa cuando se pierde un accesorio o una orden?
5. ¿Cómo maneja garantías?
6. ¿Qué hace hoy cuando no encuentra una nota?
7. ¿Cuánto dinero pierde al mes por órdenes perdidas, saldos no cobrados o retrabajos?
8. ¿Qué usa hoy: libreta, Excel, WhatsApp, otro sistema?
9. ¿Pagaría por esto? ¿Cuánto y con qué frecuencia?
10. ¿Aceptaría un piloto de 30 días con pago parcial y retroalimentación semanal?

**Regla:** preguntar por pérdidas concretas, no por deseos. No prometer funciones fuera del MVP.

## Lista de prospectos

| # | Taller | Giro | Contacto | Teléfono/WhatsApp | Fuente | Fecha | Dolor principal | Califica | Etapa | Próximo paso |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | | | | | | | | | | |
| 2 | | | | | | | | | | |
| 3 | | | | | | | | | | |
| 4 | | | | | | | | | | |
| 5 | | | | | | | | | | |
| 6 | | | | | | | | | | |
| 7 | | | | | | | | | | |
| 8 | | | | | | | | | | |
| 9 | | | | | | | | | | |
| 10 | | | | | | | | | | |
| 11 | | | | | | | | | | |
| 12 | | | | | | | | | | |
| 13 | | | | | | | | | | |
| 14 | | | | | | | | | | |
| 15 | | | | | | | | | | |

Etapas: `Nuevo` → `Contactado` → `Entrevistado` → `Demo` → `Piloto propuesto` → `Piloto activo` → `Descartado`.

## Demo de 5 minutos

1. Recibir un equipo: cliente, falla, accesorios, precio estimado y fecha promesa.
2. Imprimir ticket con folio y etiqueta.
3. Cambiar estado a “en diagnóstico”, “esperando refacción” y “listo”.
4. Registrar anticipo y mostrar saldo.
5. Generar mensaje de WhatsApp prellenado.
6. Entregar, cobrar saldo y mostrar historial/garantía.
7. Cerrar caja del día.

**Criterio:** el taller entiende el flujo sin explicación técnica y ve el ticket impreso.

## Acuerdo de piloto

- 30 días, un taller, una PC.
- Pago parcial de **$1,500–$2,000 MXN** o precio fundador de **$2,750–$2,900** con 3 meses de soporte.
- Retroalimentación semanal y testimonio si funciona.
- Datos reales con consentimiento.
- Sin CFDI, nube, app móvil ni personalizaciones.
- Al terminar: propuesta de licencia ($4,900–$5,500) y soporte ($300–$350/mes).

## Puerta de decisión

**Continuar al MVP completo si:**

- 3 talleres pagaron la parte del piloto.
- Al menos 2 usan el sistema para ≥80% de sus órdenes al día 30.
- No hay pérdida de órdenes ni saldos.

**Cancelar o replantear si:**

- No hay 3 pilotos con pago al día 14.
- Menos de 2 usan el sistema al día 30.
- El taller pide funciones fuera del alcance antes de pagar.

## MVP — 5 funciones

1. **Recepción con ticket:** cliente, WhatsApp, equipo, falla, accesorios, precio estimado, fecha promesa, folio y etiqueta.
2. **Tablero de estados:** recibido → diagnóstico → esperando refacción → listo → entregado; filtro por técnico.
3. **Anticipos y liquidación:** abono al recibir, saldo visible, cobro al entregar y corte diario.
4. **Aviso por WhatsApp:** `wa.me` con mensaje prellenado, sin API de Meta.
5. **Historial por cliente/equipo + respaldo automático:** reparaciones previas, garantías y copia al cerrar turno.

## Arquitectura propuesta (no implementar todavía)

- Repositorio nuevo `taller`, mismo patrón que POSale: .NET MAUI Windows-first + SQLite.
- Reutilizar de POSale: conexión SQLite/WAL, caja, abonos, tickets, roles, licencia offline, instalador MSI y respaldos.
- Dominio nuevo: `OrdenServicio`, `Cliente`, `Equipo`, `EstadoOrden`, `Anticipo`, `Pago`, `Garantia`.
- Sin inventario avanzado, sin compras, sin proveedores, sin CFDI, sin nube, sin app móvil.
- Respaldo automático y reporte mínimo de salud desde el día 1.

## Qué NO construir

- Inventario avanzado de refacciones o catálogo de proveedores.
- CFDI, contabilidad, nómina o garantías con contrato legal.
- App móvil para técnicos, GPS o rastreo en tiempo real.
- WhatsApp Business API, bots o portal para clientes.
- SaaS multiempresa o personalizaciones por cliente.
- Campos para talleres mecánicos o línea blanca.

## Riesgos

| Riesgo | Mitigación |
|---|---|
| Cada taller pide campos distintos | Un solo subtipo (celulares/electrónica) y conceptos libres, no catálogo |
| Soporte por respaldos rotos | Respaldo automático y reporte mínimo desde el día 1 |
| “Quiero más clientes, no control” | Preguntar por pérdidas concretas, no por deseos |
| Inventario se vuelve ERP | Solo refacciones usadas vs. stock, sin compras ni proveedores |
| Precio percibido alto | Piloto fundador con pago parcial y testimonio |

## Siguiente paso

1. Llenar la lista de 15 talleres.
2. Agendar 8–15 entrevistas.
3. Preparar la demo con ticket impreso.
4. Ofrecer el piloto con pago parcial.
5. Solo si se cierran 3 pilotos, crear el repositorio `taller` y comenzar el MVP.
