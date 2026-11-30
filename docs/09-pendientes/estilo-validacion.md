# Validación de campo: Estilo Maestro

- **Producto:** [Estilo Maestro](../03-producto/estilo-maestro.md)
- **Estado:** pendiente; el MVP 0.2.0 y el paquete de piloto ya existen
- **Meta:** 4 preventas con anticipo de $500 MXN antes de invertir en ventas

## Paquete de piloto

```powershell
cd C:\proyectos\estilo-maestro
./empaquetar-piloto.ps1
```

Genera `artifacts\piloto\EstiloMaestro-0.4.0-win-x64.zip` con:

- `EstiloMaestro.exe` autocontenido.
- `wwwroot` del front.
- `INSTALAR.txt` y `GUIA-RAPIDA.html`.
- `REGISTRO-PILOTO.csv`.
- `SHA256.txt`.

Se copia a USB y se instala acompañado. No se publica en GitHub.

## A quién visitar

- Barberías y estéticas con **4 a 8 estaciones**.
- PC o laptop en recepción (no solo celular).
- Venta de productos de reventa y comisiones a empleados.

## Guion de 15 minutos

1. ¿Cómo calculan hoy la comisión de cada estilista? ¿Cuánto tarda y quién lo hace?
2. ¿Qué pasó la última vez que la caja no cuadró o una comisión no coincidió?
3. ¿Cómo registran los turnos: papel, WhatsApp, agenda, memoria?
4. ¿Qué pasa cuando se cae el internet? ¿Siguen cobrando?
5. Mostrar la demo: turno → cobro con servicio y producto → comisión → ticket → corte con PIN.
6. Preguntar: si esto funcionara en su recepción, ¿cuánto pagaría por la licencia?
7. Ofrecer licencia fundador con anticipo de $500 y entrega en 45 días.

## Evidencia que se registra

| Dato | Cómo |
|---|---|
| Estaciones y PC en recepción | Observación directa |
| Tiempo actual de cálculo de comisiones | Minutos por quincena |
| Pérdida o pleito reciente | Relato concreto, no opinión |
| Uso real de la demo | La usan sin que se les pida |
| SmartScreen o antivirus | Captura o nota del paso |
| Ticket impreso | Prueba con la impresora del negocio |
| Anticipo | $500 MXN con comprobante |
| Objeción principal | Textual |

## Criterios

- **Éxito:** 4 anticipos de 15 visitas; al menos 8 dueños describen una
  pérdida concreta por comisiones o caja.
- **Señal de apoyo:** 3 de 5 usan la demo en la tercera semana.
- **Cancelación:** menos de 4 anticipos, o más de 70% de los locales objetivo
  sin PC en recepción.

## Antes del release público

1. 15 visitas y 4 preventas cobradas.
2. Instalación en 2 equipos Windows limpios, sin .NET ni SDK.
3. Venta, ticket, respaldo, restauración y `health.json` correctos.
4. SHA-256 y pasos de SmartScreen documentados.
5. Si piden instalador: Inno Setup, no WiX.

## Qué no hacer en la validación

- No publicar binarios en GitHub ni anunciar el producto como terminado.
- No regalar licencias sin anticipo.
- No prometer reservas en línea, recordatorios por WhatsApp ni app para
  estilistas.
- No instalar en un local sin respaldo y sin explicar cómo se restaura.
- No contar una demo como venta.
