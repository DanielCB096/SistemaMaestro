# Debate: ¿seguir con más funciones o congelar Estilo Maestro?

- **Fecha:** 2026-11-30
- **Modelos:** ChatGPT (producto), Claude (arquitectura y esfuerzo), Gemini (operación y UX)
- **Método:** dos rondas.
- **Pregunta:** ¿seguir con historial multi-día, descuento con PIN y multi-estación, o dejar el producto así y validar?
- **Estado:** desarrollo congelado en 0.6.0; validación de campo primero.

## Ronda 1

| Modelo | Veredicto | Argumento |
|---|---|---|
| ChatGPT | **DETENER** | 0 visitas y 0 preventas; el riesgo ya es comercial, no técnico |
| Claude | **DETENER** | Multi-estación es la mayor fuente de bugs; las otras dos son hipótesis |
| Gemini | **DETENER** | Construir más sería procrastinación técnica; el ciclo diario ya está completo |

Ninguno aprobó las tres mejoras. Multi-estación fue la más rechazada.

## Ronda 2

| Tema | Convergencia |
|---|---|
| ¿Detener? | **SÍ, las tres** |
| MSI / instalador | **No antes de la primera venta**; solo si un cliente paga |
| Demostración | Paquete USB/laptop actual de 0.6.0 con datos de ejemplo |
| Ritmo | Primeras 5 visitas esta semana; 15 en 3 semanas |
| Reanudar código | **2 preventas cobradas** ($1,000 MXN) |
| Excepción | Corregir un bloqueo que impida demo o instalación en 2 visitas |

Diferencias menores: Claude proponía preparar instalador antes de visitar; ChatGPT
y Gemini lo rechazaron. Gemini añadió 3 rechazos por la misma carencia como señal
alternativa. Se resuelve: primero 2 preventas; el instalador se hace **después**
del primer cobro, solo para dejar el sistema en la PC del cliente.

## Decisión

1. **Congelar Estilo Maestro en 0.6.0.** No se implementan historial multi-día,
   descuento con PIN ni multi-estación.
2. No hay MSI, release público ni firma de código.
3. La única excepción técnica son arreglos de bloqueo que impidan demostrar,
   instalar o usar una función existente.
4. Salir con la laptop y el paquete actual:
   - demo de 10 minutos con datos ficticios,
   - hoja de precio y condiciones,
   - registro de 5 visitas.
5. Reanudar desarrollo solo con **2 preventas cobradas**; entonces se construye
   lo que esos clientes pidan, no lo que se había supuesto.

## Entregable inmediato

`docs/09-pendientes/estilo-bitacora-5-visitas.md` con una fila por visita:
uso actual, fricción UX, objeción y resultado ($500 o rechazo).

## Qué no hacer

- MSI, release público o firma antes de la primera venta.
- Multi-estación, descuento con PIN o historial multi-día por adelantado.
- Subir de versión, refactorizar o pulir interfaz.
- Contar elogios o promesas como preventas.
- Visitar locales sin PC en recepción esperando convencerlos.
