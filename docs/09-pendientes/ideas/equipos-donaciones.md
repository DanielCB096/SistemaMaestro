# Idea — Donaciones por equipos rojo y azul

**Estado:** idea, no aprobada. **No implementar todavía.**  
**Fecha:** 2026-11-29  
**Origen:** idea del dueño durante el cierre de 1.7.14.

## Concepto

- Dos equipos, **rojo** y **azul**, compiten durante un periodo (evento, mes o campaña).
- Ciertas donaciones o aportaciones se capturan en pantalla y se asignan a uno de los equipos.
- La pantalla muestra el avance, el total por equipo y posiblemente el ganador.
- El objetivo es engagement: competencia amistosa, causa benéfica o dinámica de comunidad.

## Preguntas abiertas

1. **Origen del dinero:** efectivo en recepción, tarjeta, transferencia o una alcancía física.
2. **Quién elige el equipo:** el donante en el momento, recepción, o una regla automática (por monto, hora o sorteo).
3. **Contabilidad:** cómo se registra en caja, si genera recibo, cómo se concilia y si es deducible.
4. **Pantalla:** dónde se muestra (TV, kiosco, panel), qué datos son públicos y cómo se actualiza.
5. **Reglas:** duración, empate, mínimo por donación, límite por persona, reinicio y auditoría.
6. **Anti-fraude:** quién puede capturar, cómo se evita duplicar o alterar donaciones.
7. **Privacidad:** si se muestran nombres o solo totales.
8. **Producto:** ¿es una función de gym-dotnet, de POSale o un módulo aparte?

## Dependencias posibles

- Pagos y caja (si la donación entra al flujo de cobro).
- Kiosco o pantalla (si la captura es pública).
- Reportes y auditoría (totales por equipo y periodo).

## Siguiente paso (si se retoma)

Hacer un descubrimiento de una página: origen del dinero, quién elige el equipo, reglas del evento y dónde se muestra. Después decidir si es una función del producto o un experimento separado.
