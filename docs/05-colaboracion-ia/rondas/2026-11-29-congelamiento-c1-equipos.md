# Ronda — congelamiento, C1 y equipos rojo/azul (2026-11-29)

**Modelos usados:** ChatGPT (producto y monetización), Claude (arquitectura, datos y riesgo) y Gemini (operación y UX). Los tres respondieron por la interfaz web, en dos rondas.  
**Contexto enviado:** gym-dotnet 1.7.14 en producción, healthy, base sin socios todavía; sistema local sin nube, presupuesto bajo, dueño + agentes de IA. Sin credenciales, datos de clientes ni bases reales.

## Ronda 1

- **ChatGPT:** extender el vencimiento por los días congelados; terminar C1 y probarla en sombra con datos ficticios sin fusionar; parkear rojo/azul.
- **Claude:** extender sin prorrateo, con reglas anti-abuso y auditoría; posponer C1 hasta tener socios reales; descartar rojo/azul por ahora.
- **Gemini:** extender con límites fijos (mínimo 7, máximo 30 días); posponer C1 30 días; descartar rojo/azul del software y, si se quiere, hacerlo físico.

## Ronda 2 — convergencia

Los tres criticaron las propuestas y cedieron en:

- **C1:** ChatGPT aceptó posponerlo en vez de probarlo con datos ficticios. Claude y Gemini mantuvieron que una prueba en sombra sin socios no valida nada.
- **Rojo/azul:** ChatGPT aceptó descartarlo del software; Claude propuso el pizarrón físico y Gemini lo respaldó como alternativa sin tocar caja.
- **Congelamiento:** hubo acuerdo total en extender; la discusión quedó en los límites (fijos vs configurables).

## Consenso

| Decisión | Veredicto único | MVP (máx. 3) | Métrica | No hacer |
|---|---|---|---|---|
| **Congelamiento** | Extender el vencimiento por los días realmente congelados, sin prorrateo | 1) Calcular días en servidor al reanudar. 2) Límites iniciales 7–30 días y un evento por ciclo. 3) Auditoría con fechas, días y usuario | Cero diferencias entre vencimiento y original + días congelados; cero disputas en mostrador | Prorratear dinero, congelar en retroactivo, editar fechas a mano |
| **C1 (cobranza)** | Posponer; rama aislada y sin fusionar | 1) Lista de vencidos y por vencer. 2) Exportación CSV. 3) Registro de contacto o promesa de pago | Revisar al llegar a 30 socios activos o 30 días de operación; reactivar si toma menos de una semana | Probar con datos ficticios, enviar mensajes automáticos, recargos |
| **Rojo/azul** | Descartar del software; si se prueba, pizarrón físico | Ninguna función en el sistema | Reabrir solo con 50+ socios y un evento concreto | Tablas, conceptos de caja, pantalla pública o marcador en el sistema |

## Desacuerdos

- **Límites del congelamiento:** Claude propuso 7–30 días fijos; Gemini, mínimo 5 y máximo 30 con un evento por ciclo; ChatGPT, límites configurables por el dueño. **Recomendación:** empezar con 7–30 fijos y auditados; parametrizar solo si la operación lo pide.
- **C1:** ChatGPT quería una prueba en sombra con datos ficticios; Claude y Gemini la rechazaron. Prevaleció posponer.
- **Rojo/azul:** parkear (ChatGPT) vs descartar (Claude/Gemini). Prevaleció descartar del software; el pizarrón físico queda como opción sin código.

## Recomendación única

1. **Congelamiento primero:** es el único defecto de integridad que afecta a cada socio desde el día uno y el de menor esfuerzo.
2. **C1 después de operar:** no invertir más hasta tener socios y vencimientos reales.
3. **Rojo/azul fuera:** no agregar superficies de caja o pantalla antes de validar el negocio.

## Siguiente paso verificable

Implementar el congelamiento en una rama, con una prueba que verifique que el vencimiento se recorre exactamente por los días congelados y que la auditoría registra fechas, días y usuario. No desplegar hasta que la suite completa quede verde y se pruebe en staging.

> Las respuestas son opinión, no evidencia. Cualquier afirmación técnica se verifica contra el código y las pruebas antes de decidir.
