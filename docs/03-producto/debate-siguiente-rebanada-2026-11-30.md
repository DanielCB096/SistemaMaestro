# Debate: siguiente rebanada de SistemaMaestro

- **Fecha:** 2026-11-30
- **Modelos:** ChatGPT (producto y monetización), Claude (arquitectura y esfuerzo), Gemini (operación y UX)
- **Método:** dos rondas; propuestas independientes y crítica cruzada con resúmenes neutrales.
- **Estado:** aprobada como siguiente rebanada; ver [pendiente](../09-pendientes/confianza-operativa.md). Aún no cambia código.

## Pregunta

¿Qué construir en los próximos 60–90 días para reducir soporte y aumentar
ingresos sin romper el núcleo delgado?

Restricciones dadas: un desarrollador + IA, offline obligatorio, Windows
primero, dueños no técnicos, Taller pausado. Sin nube, telemetría, LAN/PWA,
CFDI, multi-sucursal, IA embebida ni reescritura de stacks.

## Ronda 1 — propuestas

| Modelo | Propuesta principal | Esfuerzo | Riesgo |
|---|---|---|---|
| ChatGPT | **Care**: respaldo automático, verificación, restauración guiada, diagnóstico y panel; vender mantenimiento anual ($249–399 MXN/mes experimental) | M | Medio |
| ChatGPT | **Update**: instalador/actualizador firmado, paquetes versionados, rollback | L | Alto |
| ChatGPT | **Care Panel**: ampliar WPF con estado y diagnóstico | S | Bajo |
| Claude | **Respaldo verificado de SQL Server en Centro Fit** con restauración probada | M | Medio |
| Claude | **Diagnóstico en un clic** + actualizador firmado común | S / L | Bajo / Alto |
| Claude | **Renovación y avisos de licencia** en el panel | S–M | Bajo |
| Gemini | **Panel 0.2 con “rescate en 1 clic”**: respaldo SQL Server y ZIP de soporte | S–M | Bajo |
| Gemini | **Instalador + actualizador unificado** con manifiesto extendido | M | Medio |
| Gemini | **Activación/renovación express** de licencias desde el panel | S | Bajo |

## Ronda 2 — crítica cruzada

Propuestas neutrales enviadas: **A** confianza operativa (respaldo SQL Server +
restauración probada + diagnóstico + semáforo), **B** instalación y actualización
firmada unificada, **C** ingresos y activación.

| Tema | ChatGPT | Claude | Gemini |
|---|---|---|---|
| Orden | A + parte pequeña de C; B después | A + avisos/renovación; B después | A primero; actualizador ligero en días 31–75 |
| Instalador maestro | Descartarlo por ahora | Descartarlo; máximo manifiesto de solo verificación | Descartar el instalador pesado; sí actualizador por carpeta/USB |
| Acciones del panel | Mantenerlo de solo lectura | Nada de acciones sobre productos; solo ZIP | Botones “Respaldar ahora” y “Reiniciar servicio” |
| Care | Venderlo como servicio desde el inicio | No venderlo antes de probar A | Esperar 5+ clientes pagando |
| Restauración | Insuficiente `RESTORE VERIFYONLY`; probar en máquina limpia | Restaurar de verdad antes de declarar terminado | Restauración y respaldo diario verificados |

### Convergencia

Los tres eligen **A** como primera prioridad y posponen la actualización firmada
unificada. Dos (ChatGPT y Claude) descartan B para este periodo; Gemini acepta
solo un actualizador ligero por carpeta/USB, no el instalador maestro.

## Acuerdos

1. El riesgo más caro es perder datos, y Centro Fit hoy no tiene respaldo.
2. `RESTORE VERIFYONLY` no demuestra que se pueda recuperar: hace falta una
   restauración real en máquina limpia.
3. El paquete de diagnóstico en un clic es el ahorro de soporte más barato.
4. Un actualizador mal hecho genera más soporte del que ahorra; va después.
5. Las licencias nunca bloquean; ningún cambio puede introducir presión que se
   sienta como bloqueo.
6. El núcleo delgado no cambia: los respaldos viven en cada producto.

## Desacuerdos

- **Acciones desde el panel.** Gemini propone “Respaldar ahora” y “Reiniciar
  servicio”. Claude y ChatGPT prefieren no dar al panel control de los productos.
  Se resuelve: el panel sigue de solo lectura; solo escribe su propio ZIP de
  diagnóstico. El respaldo corre dentro del servicio de Centro Fit.
- **Actualizador en el periodo.** Gemini lo incluye; los otros dos lo posponen.
  Se resuelve: fuera de esta rebanada; como paso previo de bajo riesgo, extender
  el manifiesto firmado a Centro Fit **solo para verificar**, sin aplicar.
- **Cuándo cobrar Care.** ChatGPT lo lanza ya; Claude y Gemini esperan evidencia.
  Se resuelve: primero restaurar de verdad; Care se ofrece después del piloto.
- **Retención.** Gemini propone 7 diarios y 4 semanales; los otros dejan la
  retención configurable. Se resuelve: configurable con ese valor por defecto.

## Recomendación única

**Confianza operativa:** respaldo verificado de Centro Fit, restauración probada
y paquete de soporte en un clic, con el panel mostrando el estado.

Por qué gana:

- Ataca el riesgo catastrófico y el costo de soporte a la vez.
- No toca licencias, firma ni el contrato de salud; solo agrega campos.
- Es vendible como argumento de renovación sin prometer un servicio que aún no
  existe.
- B (actualizador) queda como siguiente fase, con el manifiesto de solo
  verificación como puente.

## MVP — 5 funciones

1. **Respaldo de SQL Server en Centro Fit**: diario y manual, carpeta local,
   retención configurable (por defecto 7 diarios y 4 semanales).
2. **Verificación real**: `RESTORE VERIFYONLY` más una restauración automática a
   una base temporal que se abre, cuenta filas clave y se elimina.
3. **Estado en `health.json` y panel**: último respaldo, tamaño, hash, si se
   verificó y cuándo fue la última restauración probada.
4. **Paquete de soporte en un clic** desde el panel: ZIP con `health.json`,
   versiones, manifiesto, logs recientes y resultado del respaldo; vista previa
   de lo que incluye y sin datos de clientes.
5. **Avisos de renovación**: 30/15/0 días en el panel y en los productos, con
   texto de contacto; la activación sigue donde ya está (POSale, Centro Fit y
   Taller ya importan licencia).

## Hallazgo que cambia la etiqueta

Hoy el panel muestra “Verificado” cuando el hash del respaldo coincide. Eso
prueba que el archivo no cambió, **no** que se pueda restaurar. Se debe rotular
como **“Hash verificado”** y reservar **“Restauración probada”** para cuando
exista una restauración real. Es el falso verde más peligroso del panel actual.

## Plan de 45–60 días

1. Semanas 1–3: respaldo y verificación real en Centro Fit; campos aditivos en
   `health.json`.
2. Semanas 3–5: ZIP de diagnóstico en el panel y vista previa.
3. Semanas 5–6: restaurar de verdad Centro Fit y un POSale en máquina limpia;
   registrar evidencia (fecha, hash, filas).
4. Semanas 6–8: piloto con 2–3 clientes; medir tickets.
5. Después: decidir actualizador firmado con datos, no con intuición.

## Métricas y cancelación

- 2 restauraciones reales exitosas (Centro Fit SQL Server y un POSale) en
  máquina limpia antes de la semana 6.
- ≥80% de los tickets de soporte resueltos solo con el ZIP.
- 100% de instalaciones activas de Centro Fit con respaldo verificado de menos
  de 48 horas.
- **Cancelación:** si una restauración falla dos veces o el respaldo queda
  desactualizado en silencio en más de 1 de cada 10 instalaciones, se detiene
  todo lo demás y se corrige. Si al día 45 el ZIP no redujo tickets, el dolor
  real es la instalación y se replantea hacia B.

## Qué NO construir en esta rebanada

- Instalador maestro, actualizador con rollback o firma del panel.
- Acciones del panel sobre los productos (respaldar, reiniciar, actualizar).
- Cobro o empaquetado formal de “Care” antes de probar la restauración.
- Nube, telemetría, LAN/PWA, CFDI, multi-sucursal, IA embebida.
- Funciones nuevas en Taller.
- Cambios de esquema o del contrato de salud más allá de campos aditivos.

## Verificación contra el repo

- Centro Fit no tiene respaldo de SQL Server: confirmado en `licencia-nucleo.md`.
- Manifiesto firmado solo en POSale: confirmado en el estado de la suite.
- Activación de licencia ya existe en los tres productos: Ajustes en POSale,
  página Licencia en Centro Fit y `POST /api/license` en Taller. Por eso C se
  reduce a avisos y no a un flujo nuevo.
- El panel muestra “Verificado” a partir del hash: confirmado en
  `HealthPanelRules` y `ProductHealth.BackupText`.
