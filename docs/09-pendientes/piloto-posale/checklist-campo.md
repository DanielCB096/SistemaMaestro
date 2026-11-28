# Checklist de campo antes del piloto

**Cuándo:** antes de instalar en la tienda, en un equipo de prueba y en la PC del negocio.  
**Regla:** si una verificación falla, no se arranca el piloto hasta corregirla o documentar la excepción con el dueño.

## Datos de la ejecución

| Campo | Valor |
|---|---|
| Fecha | |
| Versión de POSale | |
| Equipo / Windows | |
| Ejecutó | |
| Revisó | |

## C1 — Instalación limpia

**Objetivo:** demostrar que un equipo sin SDK ni entorno de desarrollo puede instalar y operar.

- [ ] PC limpia, sin .NET SDK, sin Visual Studio y sin la app instalada.
- [ ] Instalar el paquete autocontenido con `h5-instalar.ps1`.
- [ ] Abrir la app sin internet.
- [ ] Crear tienda, PIN y un producto.
- [ ] Vender en efectivo, cerrar caja y crear respaldo.
- [ ] Exportar el respaldo y verificar que existe.
- [ ] Anotar ruta de datos, versión y tiempo total.

**Pasa si:** la app abre, vende, corta y respalda sin instalar dependencias ni pedir internet.

**Evidencia:** captura de la versión, ruta del respaldo y tiempo de instalación.

## C2 — Segundo equipo y licencia offline

**Objetivo:** demostrar que los datos y la licencia se mueven a otro equipo.

- [ ] Instalar POSale en un segundo equipo Windows.
- [ ] Importar la licencia `.poslic` con permiso de dueño.
- [ ] Copiar el respaldo cifrado `.db.stb` y la tarjeta de recuperación.
- [ ] Restaurar en el segundo equipo con la clave.
- [ ] Comparar conteos: ventas, productos, clientes, saldo de fiado y último corte.
- [ ] Verificar que se creó `antes-restaurar`.

**Pasa si:** los conteos coinciden y la app abre con los datos restaurados.

**Evidencia:** tabla de conteos antes/después y nombre del archivo restaurado.

## C3 — Corte de energía real

**Objetivo:** validar WAL, recuperación y consistencia ante una pérdida eléctrica.

Escenarios mínimos, en equipo de prueba con datos ficticios:

- [ ] Corte durante una venta abierta.
- [ ] Corte durante un respaldo.
- [ ] Corte durante una migración de esquema.
- [ ] Corte durante una restauración.
- [ ] Corte durante el cierre de caja.

Para cada uno anotar:

| Escenario | Momento | Estado al reabrir | ¿Venta completa o inexistente? | ¿Respaldo previo intacto? | ¿Base abre sin corrupción? |
|---|---|---|---|---|---|
| Venta | | | | | |
| Respaldo | | | | | |
| Migración | | | | | |
| Restauración | | | | | |
| Corte | | | | | |

**Pasa si:** no hay corrupción, no hay ventas parciales, el respaldo anterior sigue válido y la restauración deja la base anterior o la restaurada.

**Evidencia:** captura del estado al reabrir y `PRAGMA integrity_check` si aplica.

## C4 — Escáner físico

**Objetivo:** validar el flujo real de mostrador con lector.

- [ ] Probar al menos 2 modelos económicos USB o Bluetooth.
- [ ] Confirmar que el lector envía Enter al final.
- [ ] Probar códigos de 13 dígitos y códigos internos cortos.
- [ ] Probar búsqueda por nombre sin acentos.
- [ ] Medir: de escaneo a producto agregado y de cobro a ticket.
- [ ] Probar un código desconocido: la app debe permitir alta rápida o mostrar un mensaje claro.

**Pasa si:** el producto se agrega sin tocar el mouse y el cobro no se bloquea.

**Evidencia:** modelos probados, tiempos y captura del ticket.

## C5 — Operación autónoma del dueño

**Objetivo:** comprobar que el dueño opera sin el desarrollador al lado.

- [ ] El dueño (no el facilitador) crea una venta, un gasto y un corte.
- [ ] El dueño crea un respaldo y lo exporta.
- [ ] El dueño restaura un respaldo en el equipo de prueba.
- [ ] El dueño explica qué hacer si la app no abre o si falta un producto.
- [ ] Registrar cada intervención del desarrollador y el motivo.

**Pasa si:** completa el ciclo sin ayuda verbal y puede explicar la recuperación.

**Evidencia:** video o lista de pasos con marcas de tiempo e intervenciones.

## Firma

| Rol | Nombre | Firma | Fecha |
|---|---|---|---|
| Dueño | | | |
| Facilitador | | | |
| Desarrollador | | | |

## Pendientes abiertos

| # | Pendiente | Dueño | Fecha compromiso |
|---|---|---|---|
| 1 | | | |
| 2 | | | |
| 3 | | | |
