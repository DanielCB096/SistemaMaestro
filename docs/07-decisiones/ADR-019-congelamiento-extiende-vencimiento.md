# ADR-019 — El congelamiento extiende el vencimiento

- **Fecha:** 2026-11-29
- **Estado:** aceptado e implementado en 1.7.15
- **Producto:** Centro Fit Gym Manager (`gym-dotnet`)
- **Ronda de IAs:** [`2026-11-29-congelamiento-c1-equipos.md`](../05-colaboracion-ia/rondas/2026-11-29-congelamiento-c1-equipos.md)

## Contexto

Al congelar una membresía, el sistema guardaba las fechas de pausa pero al reanudar **no recorría el vencimiento**: el socio perdía los días que había pagado. En mostrador eso genera reclamos y arreglos manuales.

Se consultó a ChatGPT, Claude y Gemini. Los tres coincidieron en extender el vencimiento y descartar el prorrateo; discutieron los límites y la forma de evitar abusos.

## Decisión

1. **Extender el vencimiento** por los días realmente congelados. No se prorratea dinero ni se emiten saldos a favor.
2. **Ventana planeada de 7 a 30 días.** Un congelamiento fuera de ese rango se rechaza.
3. **Días reales:** al reanudar se abonan los días transcurridos entre el inicio y la reanudación, sin pasarse del fin planeado. Si el socio reanuda antes, solo recibe los días que estuvo pausado.
4. **Solo membresías activas** se congelan y solo membresías congeladas se reanudan.
5. **Auditoría:** el evento `resumed` guarda vencimiento anterior, vencimiento nuevo y días abonados; el evento `frozen` guarda la duración planeada.

## Consecuencias

- El vencimiento es predecible y explicable en mostrador.
- No hay movimientos de caja adicionales por el congelamiento.
- Quedan pendientes, si la operación lo pide: limitar a un congelamiento por ciclo y validar que no se registren pausas retroactivas.
- La regla es determinista: se puede conciliar `vencimiento = original + Σ días congelados`.

## Alternativas descartadas

| Alternativa | Por qué no |
|---|---|
| Dejar el comportamiento anterior | El socio pierde días pagados; genera reclamos y ajustes manuales |
| Prorratear el cobro | Toca caja, notas de crédito y conciliación; complejidad innecesaria para el mismo resultado |

## Evidencia

- Implementación: commit `cc04cd9`, versión **1.7.15**.
- Pruebas: **150/150**, con casos de rango, extensión y días reales.
- Staging: [`pruebas-staging-congelamiento-2026-11-29.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/pruebas-staging-congelamiento-2026-11-29.md).
- Producción: [`despliegue-1.7.15-2026-11-29.md`](https://github.com/DanielCB096/gym-dotnet/blob/main/docs/despliegue-1.7.15-2026-11-29.md): 7 días → `2026-12-29` a `2027-01-05`.
