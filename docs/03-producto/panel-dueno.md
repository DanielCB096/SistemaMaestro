# Panel del dueño — diseño

**Fecha:** 2026-11-30
**Estado:** implementado en WPF 0.3.0 (2026-11-30) con cuatro productos y paquete de soporte; pendiente MSI, icono, firma y piloto.
**Repositorio:** <https://github.com/DanielCB096/panel-dueno>
**Decisión:** [ADR-024](../07-decisiones/ADR-024-panel-dueno.md).

## Problema

El dueño tiene POSale, Centro Fit, Taller y Estilo Maestro en la misma PC, pero
no tiene una vista única de:

- qué producto está instalado y en qué versión,
- si la licencia está activa o en prueba,
- cuándo fue el último respaldo **verificado**,
- qué requiere atención.

Los cuatro productos escriben `health.json`; el panel los lee y los resume.

## Debate de las IAs

| IA | Recomendación | Argumento |
|---|---|---|
| ChatGPT | **A: app Windows** | El dueño la abre cuando algo falla; una app local no abre puertos ni añade soporte |
| Claude | **A primero**, B después | Menor superficie de ataque; LAN exige emparejamiento, HTTPS y firewall |
| Gemini | **B: servicio + PWA LAN** | El dueño supervisa desde el teléfono, no desde el mostrador |

**Resolución:** empezar por **A (app Windows)**. La LAN queda como fase 2 solo si
el piloto demuestra que el dueño realmente quiere verla desde el teléfono. No se
acepta HTTP con tokens en LAN: si se hace, será con emparejamiento por QR,
token revocable, HTTPS válido y firewall solo en red privada.

## Arquitectura

```text
POSale ─┐
Centro Fit ─┼─ health.json ──> %ProgramData%\SistemaMaestro\health\
Taller ─┤                         │
Estilo ─┘                         │
                                  ▼
                        Panel del dueño (Windows)
                        lectura, reglas y semáforo
```

- **Solo lectura.** No abre SQLite ni SQL Server, no llama a las APIs de los
  productos, no escribe en sus carpetas.
- **Descubrimiento:**
  1. `%ProgramData%\SistemaMaestro\health\{producto}.json` (convención).
  2. `%ProgramData%\SistemaMaestro\instances.json` para instalaciones con rutas
     personalizadas.
  3. Selector manual de carpeta para soporte.
- **Publicación:** implementada. Taller 0.4.1, POSale, Centro Fit y Estilo Maestro
  escriben `taller.json`, `posale.json`, `centrofit.json` y `estilo.json` en `%ProgramData%\SistemaMaestro\health\`
  al arrancar, al respaldar y al cambiar licencia. Si no hay permiso, el producto
  sigue funcionando y el panel muestra gris. `instances.json` queda para rutas
  personalizadas.
- **Validación:** contrato del núcleo; archivo ausente, viejo o inválido se
  muestra como **Desconocido** (gris), nunca como correcto.
- **Antigüedad:** `generatedAt` mayor a 24 h se marca gris/ámbar; un “todo OK”
  viejo es el falso verde más peligroso.
- **Privacidad:** el panel no muestra clientes, ventas, socios, rutas internas,
  cadenas de conexión ni claves. El botón “copiar diagnóstico” genera un texto
  sin datos personales.

## Reglas del semáforo

| Estado | Regla |
|---|---|
| 🔴 Rojo | Licencia inválida, prueba vencida, respaldo no verificado o con más de 7 días |
| 🟡 Ámbar | Soporte por vencer (<30 días), respaldo entre 3 y 7 días, avisos del producto |
| 🟢 Verde | Licencia válida o prueba vigente, respaldo verificado hace ≤3 días, sin avisos graves |
| ⚪ Gris | Producto no instalado, archivo ausente, inválido o con más de 24 h sin actualizar |

Los umbrales son configurables por el proveedor; el dueño no los edita.

## MVP — 5 funciones

1. **Semáforo global** en lenguaje humano: “Todo en orden”, “Requiere atención” o “Problema urgente”.
2. **Tarjeta por producto**: instalado, versión, esquema y última actualización.
3. **Licencia**: estado, cliente/folio y días restantes de prueba o soporte.
4. **Respaldo**: fecha, antigüedad y si fue verificado; nunca confundir “generado” con “verificado”.
5. **Avisos accionables**: qué pasa y qué hacer, más un botón para copiar un diagnóstico sin datos sensibles.

## Qué NO construir

- Ventas, caja, socios, asistencia, gráficas o cualquier dato del negocio.
- Acciones de escritura: renovar, respaldar, reiniciar servicios o cerrar turnos.
- Nube, cuentas, sincronización, push o acceso desde internet.
- LAN en la primera versión. Fase 2 solo con emparejamiento y HTTPS válido.
- Multi-sucursal, roles finos o historial.
- Auto-actualizador propio en el MVP.

## Métrica con 3 dueños

- **3 de 3** detectan un respaldo vencido inyectado en menos de 30 segundos, sin ayuda.
- **2 de 3** abren el panel por iniciativa propia al menos 2 veces por semana en las semanas 3–4.
- **Cero** tickets de instalación que requieran visita.
- **Cero falsos verdes** en las pruebas.

Si solo lo abren cuando soporte se lo pide, no se invierte en la versión LAN.

## Plan de implementación

1. **Publicar health.json en la carpeta común** desde los tres productos (o registrar ruta). — **Hecho**
2. **Reglas del panel en el núcleo**: `HealthPanelRules` con pruebas de semáforo y antigüedad. — **Hecho (0.4.0)**
3. **App Windows** de solo lectura con descubrimiento y tarjetas. — **Hecho (WPF 0.1.0)**
4. **Instalador MSI** y guía de instalación. — Guía lista; MSI pendiente.
5. **Piloto con 3 dueños**; decidir LAN después.

## Implementación 0.3.0

Commit `7da6916`, tag `v0.3.0`, CI verde. Incluye `estilo.json` y **Paquete de soporte**:
ZIP con salud saneada, diagnóstico y equipo; sin clientes, folios, rutas ni ventas.

- Repo `panel-dueno`: WPF sobre `net10.0-windows`, lógica en `PanelDueno.Logic` y 8 pruebas.
- Lee `%ProgramData%\SistemaMaestro\health\` o una carpeta elegida; `instances.json` para rutas propias.
- Semáforo global, tarjetas, avisos, “qué hacer” y copiar diagnóstico sin datos sensibles.
- Verificado en vivo con los reportes reales de Taller y Estilo Maestro, y con reportes de ejemplo.
- Agregar un producto exige sumarlo a `PanelLoader.KnownProducts` y a sus pruebas.
- Pendiente: MSI, icono, firma de código y piloto.

## Riesgos

| Riesgo | Mitigación |
|---|---|
| Falso verde por archivo viejo | `generatedAt` y umbral de 24 h; gris si no se actualiza |
| Producto apagado | El archivo viejo se marca gris, no verde |
| Rutas movidas | `instances.json` y selector manual |
| Datos sensibles | Solo campos del contrato; diagnóstico sin clientes ni rutas |
| LAN insegura | No se implementa hasta resolver emparejamiento y HTTPS |
| Panel se vuelve ERP | Regla de solo lectura y alcance cerrado |
