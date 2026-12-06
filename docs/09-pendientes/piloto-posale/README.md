# Kit de piloto POSale — preparado para cuando haya tienda

**Estado:** kit generado 2026-12-06 (POSale 1.0.0, 552/552 pruebas); **no iniciado** porque todavía no hay tienda piloto. Pendientes de campo: C1 instalación limpia, C2 segundo equipo/licencia, C3 corte de energía, C4 escáner y C5 operación autónoma del dueño.  
**Decisión:** el piloto de POSale sigue siendo la prioridad comercial, pero se ejecuta cuando exista una tienda disponible. Mientras tanto se inicia la validación de Taller & Servicio Express.  
**Documentación base:** [`tienda/SistemaTienda/docs/08-piloto`](https://github.com/DanielCB096/tienda/tree/main/SistemaTienda/docs/08-piloto).

## Qué contiene este kit

| Documento | Para qué |
|---|---|
| [checklist-campo.md](checklist-campo.md) | Las 5 verificaciones técnicas y de operación antes de instalar en la tienda |
| [prospectos.md](prospectos.md) | Lista de 10 prospectos, guion de contacto y criterios de calificación |
| [acuerdo-piloto.md](acuerdo-piloto.md) | Acuerdo de piloto de 1 hoja, listo para revisar con abogado |
| [one-pager.md](one-pager.md) | Oferta comercial de una página para el dueño |
| [tracker-30-dias.md](tracker-30-dias.md) | Seguimiento diario y semanal: ventas, caja, incidentes, ayuda del desarrollador |
| [guion-arranque.md](guion-arranque.md) | Secuencia día −7, −1 y 0, enlazada al kit de `tienda` |

## Puerta de arranque

El piloto **no arranca** hasta cumplir:

1. Tienda calificada y con consentimiento firmado.
2. Las 5 verificaciones de [checklist-campo.md](checklist-campo.md) aprobadas.
3. Paquete de Windows y licencia de prueba listos.
4. Respaldo cifrado y tarjeta de recuperación probados.
5. Canal y horario de soporte acordados.

## Reglas

- Una tienda, una caja, un dispositivo. Sin nube ni sincronización.
- Datos reales solo con consentimiento.
- Respaldo diario verificado y copia semanal fuera del equipo.
- Ninguna actualización durante el piloto salvo falla crítica y con respaldo previo.
- Cada incidente se registra sin datos personales de clientes.
- El desarrollador no debe resolver la operación normal: desde la semana 3 el dueño trabaja sin ayuda y se cuenta cada intervención.

## Decisión al día 30

Continuar si:

- 2 negocios autónomos durante 10 de sus últimos 14 días operativos.
- ≥75% de ventas diarias registradas en POSale.
- Cero pérdidas de datos.
- Al menos 1 negocio dispuesto a pagar.

Detener o extender según [`tienda/SistemaTienda/docs/08-piloto/criterios-de-exito.md`](https://github.com/DanielCB096/tienda/blob/main/SistemaTienda/docs/08-piloto/criterios-de-exito.md).

## Orden cuando aparezca la tienda

1. Completar [prospectos.md](prospectos.md) y calificar.
2. Entregar [one-pager.md](one-pager.md) y firmar [acuerdo-piloto.md](acuerdo-piloto.md).
3. Ejecutar [guion-arranque.md](guion-arranque.md) y [checklist-campo.md](checklist-campo.md).
4. Abrir [tracker-30-dias.md](tracker-30-dias.md) el día 0.
5. Revisión semanal y decisión al día 30.
