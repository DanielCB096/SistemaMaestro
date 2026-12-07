# ADR-026 — Impresión de tickets

- **Fecha:** 2026-12-06
- **Estado:** Propuesto; pendiente de decisión y de una impresora física para probar
- **Hito:** Comercialización de POSale

## Contexto

POSale 1.0.2 no imprime. El ticket existe y es correcto —folio, productos, total,
IVA, forma de pago, QR y comisión—, pero solo se muestra, se comparte como imagen o
texto, o se copia. Se detectó al verificar Windows (hallazgo G-1): la función no está
"sin probar", simplemente no existe.

En un abarrotes con mostrador el cliente suele esperar su ticket. Es la objeción más
probable al vender la versión comercial, sobre todo si el sistema reemplaza a una caja
que ya imprimía. Al mismo tiempo, imprimir no puede volverse un requisito para vender:
si la impresora falla, la venta debe seguir.

## Opciones

| # | Opción | Ventaja | Costo / riesgo |
|---|---|---|---|
| 1 | **ESC/POS por USB** (Windows) usando la cola de impresión en modo RAW | Impresoras de 58/80 mm baratas y comunes; sin drivers propios | Solo Windows; hay que probar con la impresora real |
| 2 | **ESC/POS por red** (TCP 9100) | Una impresora para varias cajas; sin driver | Requiere IP fija o reserva DHCP y red local estable |
| 3 | **Guardar el ticket como PDF** y abrirlo | Cero hardware; sirve de respaldo | No sustituye al ticket impreso en mostrador |
| 4 | **Android**: compartir a una app de impresión (RawBT u otra) o Bluetooth ESC/POS | Reusa el "compartir" que ya existe | Depende de una app de terceros; pruebas por modelo |

## Recomendación

1. **Windows primero**, con una interfaz `IImpresoraTicket` y dos implementaciones:
   cola RAW (USB) y TCP 9100 (red). La app elige según la configuración; si no hay
   impresora configurada, el botón no aparece y todo sigue igual.
2. **La impresión nunca bloquea la venta**: si falla, se avisa y el ticket queda
   compartible como hoy.
3. **Android queda fuera de esta decisión**: se mantiene compartir y se documenta que
   la impresión térmica está solo en Windows.
4. Incluir **reimpresión** desde el detalle de la venta y un **ticket de prueba** en
   Ajustes para validar la impresora sin vender.

Esfuerzo estimado: 1–2 días de desarrollo y pruebas, más el tiempo de conseguir la
impresora. Sin hardware no se puede dar por terminado.

## Criterios de aceptación

- Ticket de 58 mm con acentos correctos, totales alineados y corte de papel.
- Reimpresión de una venta del día desde Ventas.
- Ticket de prueba desde Ajustes.
- Con la impresora apagada o sin papel, la venta se registra y solo aparece un aviso.
- Una venta por cada forma de pago impresa correctamente (efectivo, tarjeta, mixto, fiado).

## Consecuencias

- Hay que elegir modelo y conexión antes de implementar. Una impresora de 58 mm con
  USB y red (Ethernet) cubre los dos casos y simplifica las pruebas.
- El piloto puede arrancar sin impresión si el dueño acepta ticket digital; queda
  escrito en el acuerdo y en la capacitación.
- Si más adelante se vende en Android como caja principal, habrá que decidir entre
  Bluetooth ESC/POS propio o depender de una app externa.

## Decisión pendiente

1. ¿El cliente del piloto necesita ticket impreso desde el primer día?
2. ¿Qué impresora tiene o piensa comprar (marca, modelo, USB o red)?
3. ¿La caja de producción será Windows o tablet Android?
