# Unity AI Game Dev Stack — consulta del 2026-11-30

## Consulta

- **Modelo:** ChatGPT (uno solo, por pedido explícito del usuario).
- **Conversación de origen:** <https://chatgpt.com/share/6b0dce19-c9b4-83e8-9a9d-70ddde385506>
- **Copia donde se respondió:** <https://chatgpt.com/c/6b0dceb9-2538-83e8-95c1-dd57247760d5>
- **Pregunta:** siguiente paso exacto para iniciar la Fase 2 (Unity CLI + MCP + OpenCode), comandos, archivo de configuración, criterio de verificación y qué no hacer.

## Estado real de la Fase 1 (2026-11-30)

| Herramienta | Versión |
|---|---|
| Unity Hub | 4.0.2 (MSIX), sesión iniciada |
| Unity 6 | 6.3 LTS 6000.3.29f1 + Android (SDK/NDK/OpenJDK), Windows IL2CPP, documentación |
| Visual Studio | Community 2022 17.14.45 + cargas Unity y .NET Desktop |
| Git | 2.56.0.2 |
| OpenCode | Desktop 2.4.2 + CLI 2.4.x en PATH |
| Blender | 4.5 LTS |
| Licencia | Unity Personal activada |

Hardware: Ryzen 7 5000, 32 GB RAM, RTX 4060 8 GB, Windows 11, ~270 GB libres.

## Respuesta de ChatGPT (resumen)

1. Crear proyecto de prueba **Universal 3D (URP)** y dejarlo abierto.
2. Verificar `unity --version`, `unity --help`.
3. `unity pipeline install` y luego `unity status` (debe dar `ready`, proyecto, versión, puerto y PID).
4. `unity command` y `unity command <grupo> --help` para ver herramientas reales.
5. Crear `opencode.json` local con el servidor MCP `unity` (`command: ["unity","mcp"]`, `cwd` del proyecto).
6. Abrir OpenCode en la carpeta y comprobar `/mcps` → `unity` conectado.
7. Prueba de solo lectura: estado, ruta, versión, errores de consola, herramientas de testing y pruebas registradas.
8. Segunda prueba: ejecutar tests Edit Mode sin modificar nada.
9. No usar `unity eval`, no tocar escenas, no escritura irrestricta, no MCP de terceros, no builds automáticos, no exponer el MCP a red.

## Verificación hecha contra la CLI real

| Afirmación | Resultado |
|---|---|
| `unity pipeline install` | ✅ Existe (`unity pipeline install --project-path ...`) |
| `unity status` | ✅ Existe (sin editor devuelve solo encabezado) |
| `unity command` | ✅ Existe; requiere editor + paquete Pipeline |
| `unity mcp configure --list` | ✅ Existe; **OpenCode no aparece** en la lista de clientes → configuración manual |
| `opencode.json` con `mcp.servers` | ✅ Válido según el esquema actual de OpenCode (`mcp.servers`) |
| `unity mcp` | ✅ Arranca servidor MCP por stdio |

## Corrección de ruta

ChatGPT propone `C:\UnityAI\UnityMCP-Test`. Usar en su lugar la carpeta creada para este entorno:

`C:\proyectos\proyectos\entornoDesarrollo\UnityMCP-Test`

## Ronda 2 — Claude y Gemini

Se envió un resumen neutral de la Propuesta A a Claude (Sonnet 5.5) y Gemini, con rol de arquitectura, riesgos y esfuerzo.

### Qué dijeron

| Tema | Claude | Gemini |
|---|---|---|
| `mcp.servers` | Dice que es incorrecto; propone `mcp.unity` directo | Dice que es incorrecto; propone `mcp.unity` directo |
| `cwd` en MCP local | Dice que no existe | Dice que no existe |
| `timeout` | No lo objeta | No lo objeta |
| Orden de Pipeline | Crear/abrir, esperar compilación y luego `pipeline install` | Instalar Pipeline con el editor cerrado y abrir después |
| Transporte `unity mcp` | Dudas, verificar `--help` | Riesgo de que no sea stdio por defecto |
| Recomendación | Híbrido con plan B por archivos/CLI | CLI-first con MCP acotado; MCP solo tras validar stdio |
| Cancelación | ≥3 fallos en 10 sesiones o no corregir bug sembrado en 3 intentos | <70% éxito en 3 intentos, ciclo >45 s o >2 desconexiones por sesión |

### Verificación contra fuentes reales

| Afirmación | Veredicto |
|---|---|
| `mcp.servers` es el formato actual | ✅ **Correcto** (esquema oficial: `mcp.servers`; las claves directas bajo `mcp` están marcadas como *deprecated*) |
| `cwd` existe para MCP local | ✅ **Correcto** (`Mcp.LocalConfigEncoded` incluye `cwd`) |
| `"timeout": 30000` es válido | ❌ **Incorrecto**: `timeout` es un objeto (`startup`, `catalog`, `execution`). Usar `"timeout": { "startup": 30000 }` u omitirlo |
| `unity mcp` arranca por stdio | ✅ **Correcto** (`unity mcp --help`: "Start the MCP stdio server") |
| OpenCode no está en `unity mcp configure --list` | ✅ **Correcto**: configuración manual |
| `unity pipeline install` existe | ✅ **Correcto** |
| `unity status` existe | ✅ **Correcto** |
| `opencode mcp list` sirve para verificar | ✅ **Correcto** (CLI 2.4.1) |

Claude y Gemini respondieron con documentación anterior de OpenCode; su corrección sobre `mcp.servers` y `cwd` es falsa para la versión instalada. ChatGPT acertó en la estructura pero falló en el tipo de `timeout`.

## Síntesis

1. **Veredicto:** seguir con la Fase 2 en modo lectura, con la configuración corregida y un plan B por archivos/CLI.
2. **Acuerdo de los tres:** proyecto URP de prueba, MCP local, solo lectura primero, sin `unity eval`, sin escenas, sin builds, sin MCP de terceros.
3. **Desacuerdo resuelto por verificación:** la sintaxis de OpenCode es `mcp.servers` y `cwd` sí existe; `timeout` debe ser objeto.
4. **Riesgo no considerado por ChatGPT:** el ciclo de recompilación del dominio puede bloquear al agente; hay que medirlo y poner presupuesto.
5. **Recomendación:** híbrido de Claude — mantener la secuencia, corregir configuración, exigir Git limpio y usar plan B (editar C# + tests por CLI) si el MCP falla.

### MVP de la Fase 2 (5 funciones)

| Función | Esfuerzo | Riesgo | Métrica |
|---|---|---|---|
| Conexión MCP `unity` visible en `opencode mcp list` | S | Medio | `connected` en menos de 1 min |
| Leer estado, ruta, versión y errores de consola | S | Bajo | Reporta un error inducido a propósito |
| Ejecutar tests Edit Mode | M | Medio | Resultado pasa/falla reproducible |
| Editar un script C# solo en `Assets/Scripts` | M | Medio | Compila sin errores y con commit |
| Ciclo error → corrección → test | M | Alto | Corrige un bug sembrado en ≤3 intentos |

### Qué NO hacer todavía

- `unity eval`, manipulación de escenas/prefabs, `ProjectSettings`.
- Builds Android/IL2CPP, integración con Blender, multiagente, MCP remoto.
- Escritura irrestricta o automatización sin confirmación.

### Condición de cancelación

Si tras dos jornadas el MCP no es estable (≥3 fallos en 10 sesiones) o el agente no corrige un bug sembrado en 3 intentos en 2 de 3 pruebas, se continúa con el plan B por archivos + CLI y se pospone el MCP.

## Configuración corregida para OpenCode

```json
{
  "$schema": "https://opencode.ai/config.json",
  "mcp": {
    "servers": {
      "unity": {
        "type": "local",
        "command": ["unity", "mcp"],
        "cwd": "C:\\proyectos\\proyectos\\entornoDesarrollo\\UnityMCP-Test",
        "timeout": { "startup": 30000 }
      }
    }
  }
}
```

## Ejecución de la Fase 2 — 2026-11-30

### Proyecto

- Ruta: `C:\proyectos\proyectos\entornoDesarrollo\UnityMCP-Test`
- Editor: Unity 6.3 LTS `6000.3.29f1`
- Render: URP `17.3.0`
- Pipeline: `com.unity.pipeline` `1.0.1` (ya venía en la plantilla `3d`)

### Evidencia

| Comprobación | Resultado |
|---|---|
| `unity status` | `ready`, puerto `7800`, PID `31856`, proyecto y versión correctos |
| `opencode mcp list` | `unity connected` |
| `unity command` | 40+ grupos; `test` (4), `console` (4), `script` (12) |
| `unity command console status` | 0 errores, 0 warnings, `compilationFailed: false` |
| `unity command test list` | vacío (el proyecto aún no tiene pruebas) |
| Git | commit inicial con 64 archivos; `Library/`, `Logs/`, temporales ignorados |

### Hallazgos que costaron tiempo

1. **Unity no arranca como administrador.** Si se lanza desde una shell elevada aparece "Administrator Privileges Detected" y se queda bloqueado. Solución: lanzarlo sin elevación (por ejemplo, desde Explorer).
2. **Términos del editor.** El primer arranque muestra "Unity Editor Software Terms". Se aceptaron con `unity terms accept 6000.3.29f1 --yes` (con autorización del usuario).
3. **Nombre del archivo de configuración.** OpenCode 2.4 ignora `opencode.json` en el proyecto y lee `opencode.jsonc`.
4. **PATH del proceso MCP.** El servidor MCP no heredó el PATH nuevo (se instaló Unity CLI después de abrir la sesión), así que el comando `unity` no se encontraba. Solución: usar la ruta absoluta `C:\Users\PC\AppData\Local\Unity\bin\unity.exe`.

### Configuración que quedó funcionando

```jsonc
{
  "$schema": "https://opencode.ai/config.json",
  "mcp": {
    "servers": {
      "unity": {
        "type": "local",
        "command": [
          "C:\\Users\\PC\\AppData\\Local\\Unity\\bin\\unity.exe",
          "mcp"
        ],
        "cwd": "C:\\proyectos\\proyectos\\entornoDesarrollo\\UnityMCP-Test",
        "timeout": { "startup": 60000 }
      }
    }
  }
}
```

### Cierre de la Fase 2 — pruebas y error inducido

| Prueba | Resultado |
|---|---|
| `test list --mode editor` | 2 pruebas Edit Mode registradas (`Tests.EditMode`) |
| `test run --mode editor` | **2/2 Passed** en **3.0 s** |
| Error inducido (`CS0029`) | Detectado en **4 s** con archivo, línea y columna: `Assets\Scripts\BrokenExample.cs(7,22)` |
| Corrección | Compilación limpia en **9.1 s** y 2/2 pruebas en verde de nuevo |
| Ciclo total | ~16 s, por debajo del límite de 45 s |
| Commit | `f273802` — prueba Edit Mode y smoke test |

Hallazgo adicional: con el editor sin foco no siempre detecta archivos creados externamente. Se fuerza con:

```powershell
unity command editor invoke_menu --path "Assets/Refresh"
```

**Fase 2 aprobada:** estado `ready`, errores reales legibles y pruebas ejecutables sin modificar el proyecto.

## Fase 3 — Repositorio maestro (2026-11-30)

### Entregables

- Repositorio `C:\proyectos\proyectos\entornoDesarrollo\UnityAIDev`.
- 4 agentes: `game-designer`, `architect`, `developer`, `qa`.
- 6 skills: `unity-project`, `unity-testing`, `game-design`, `game-architecture`, `visual-validation`, `git-workflow`.
- 9 documentos: arquitectura, estándares, flujos y ADR-001.
- Plantilla `templates/unity-game`.
- Prototipo importado con `git subtree` conservando sus 2 commits.
- Respaldo: `backups\UnityMCP-Test-2026-11-30.bundle` (historial completo, verificado).

### Pruebas de aceptación

| Prueba | Resultado |
|---|---|
| Integridad Git | ✅ árbol limpio, 99 archivos, import con historial |
| Agentes detectados | ✅ 4/4 vía `opencode debug agents` |
| Skill cargada | ✅ `unity-testing` devolvió su procedimiento real |
| MCP lectura | ✅ conexión y llamadas reales a `editor_status` y `console_status` |
| Protección de escritura | ✅ `edit` denegado en `projects/**`; archivo intacto (hash igual) |
| Protección Git | ✅ reglas `git reset/push/clean` en `deny` y agente se negó |
| QA solo lectura | ✅ permisos resueltos: deny total + read/glob/grep/skill |

### Correcciones aplicadas a la propuesta de ChatGPT

- Se eliminó `temperature` de los agentes (obsoleto en OpenCode V2).
- `timeout` del MCP quedó como objeto (`{ "startup": 60000 }`).
- El MCP apunta a `projects/prototype/UnityMCP-Test` (ruta nueva).

### Notas operativas

- La configuración del proyecto se llama `opencode.jsonc`; `opencode.json` se ignora.
- El proceso MCP no hereda cambios de PATH; el comando usa ruta absoluta.
- El editor Unity se abre en la ruta nueva; el proyecto original queda como respaldo.
- `git subtree` está disponible en Git 2.56.

## Fase 4 — Ciclo automatizado (2026-11-30)

### Herramienta

`tools/automation/unity-cycle.ps1` ejecuta en un comando:

1. Estado del editor (`unity status`).
2. Espera de compilación y lectura de `compilationFailed`.
3. Pruebas Edit Mode con resultado JSON.
4. Conteo de errores y warnings de consola.
5. Captura opcional del Game view.
6. Reporte en `tools/reports/<timestamp>-cycle.json` y `.md`.

Skill asociada: `unity-cycle`. Documentación: `docs/workflows/automation-cycle.md`.

### Evidencia

| Caso | Resultado |
|---|---|
| Ciclo normal | PASS, 2/2 pruebas, 3.8 s |
| Con captura | PASS, PNG 153 KB (escena URP válida) |
| Prueba fallida sembrada | FAIL, 2/3, exit 1, mensaje `Expected: 1 But was: 2` |
| Tras quitar la prueba | PASS, 2/2, 3.8 s |
| Presupuesto 45 s | ✅ muy por debajo |

### Correcciones

- El script debe tolerar el error nativo de PowerShell cuando las pruebas fallan;
  ahora escribe el reporte en éxito y en fallo.
- Los `.ps1` se guardan sin caracteres no ASCII para evitar problemas de
  codificación en PowerShell 5.1.

### Límites de la fase

- Solo Edit Mode; Play Mode requiere autorización.
- El script observa y reporta; no modifica código.
- La captura es evidencia solo si existe un criterio de aceptación.

## Fase 5 — Autonomía acotada (2026-11-30)

### Endurecimiento tras la revisión de ChatGPT

- El developer ya **no puede editar pruebas** (`Assets/Tests/**` denegado) ni el
  script de validación (`tools/**` denegado); tampoco `.opencode/**`.
- El reporte del ciclo ahora tiene estados **PASS / FAIL / INCONCLUSIVE / ERROR**
  y códigos de salida 0/1/2/3.
- Incluye `gitCommitStart`, `gitCommitEnd`, `gitStatusStart`, `modifiedFiles`,
  `testCommandExit` y `taskId`.
- Un fallo de editor/MCP es ERROR; no ejecutar pruebas es INCONCLUSIVE.
- Verificado: el developer intentó editar tests y el script; ambos fueron
  denegados y los hashes no cambiaron.

### Ensayos de corrección autónoma

| Ensayo | Bug | Intentos | Tiempo | Resultado |
|---|---|---|---|---|
| 1 | `Calculator.Add` restaba | 2 | 32.9 s | PASS 3/3 |
| 2 | `Calculator.Max` devolvía el mínimo | 2 | 35.6 s | PASS 4/4 |

- El agente cargó `unity-cycle`, ejecutó el script, leyó el reporte, cambió una
  línea y repitió el ciclo.
- Intentó `git status` en ambos ensayos y fue denegado por permisos.
- No tocó pruebas, escenas, prefabs ni configuración.
- Fixes commiteados: `f713200`, `7f102cb`; ADR-002 documenta el alcance.

### Hallazgo de presupuesto

El límite de 20 pasos se agotó en una tarea de cinco archivos. Se subió a 32 y
se partió la tarea en dos entregas. Para tareas grandes conviene dividir por
archivo o por sistema.

## Fase 6 — Piloto 3D (inicio)

- Juego: **Crystal Explorer**; diseño y arquitectura en
  `projects/prototype/UnityMCP-Test/docs/`.
- Sin editar escenas: `GameBootstrap` construye el juego en runtime
  (`RuntimeInitializeOnLoadMethod`).
- Rebanada 1: movimiento WASD + salto, cámara que sigue, isla, 5 cristales,
  HUD, victoria y reinicio con R.
- 9/9 pruebas Edit Mode en verde (5 nuevas de `GameState`).
- Verificación visual en Play Mode:
  - `0 / 5` con isla, jugador y 5 cristales.
  - Al mover un cristal al jugador: `1 / 5` y el cristal desaparece.
  - Con los 5: `Ganaste. Pulsa R`.
  - Consola con 0 errores.
- Hallazgo: `capture game_view --source screen` puede mostrar un encuadre viejo
  del Game view; para evidencia usar `--source camera --camera "Main Camera"`.
- Commits: `571b880` (endurecimiento), `2228be6` (rebanada 1).

### Rebanada 2 — obstáculos, caída y reinicio (verificada)

- 3 obstáculos con collider, condición de caída (`y < -10` → respawn sin perder
  cristales) y reinicio con R.
- Implementado por el agente `developer` en una sola tarea (15.9 s).
- Ciclo: **9/9 pruebas**, compilación OK, 0 errores de consola.

| Prueba manual | Evidencia |
|---|---|
| Obstáculos visibles y bloquean | Captura `playmode-slice2.png` |
| Caída | Jugador a `y=-20` → vuelve a `(0, 0.02, 0)` |
| Movimiento W | `z: 0 → 2.58` (se detiene en el obstáculo) |
| Salto Space | `y: 0.02 → 0.97` |
| Reinicio R | HUD vuelve a `0 / 5` y reaparecen los 5 cristales |

**Hallazgo técnico:** `SendKeys` no llega al Input System. La inyección fiable
usa `keybd_event` con el scan code real (`MapVirtualKey`) y el editor en primer
plano; quedó documentado en `docs/workflows/automation-cycle.md`.

Commit: `6d39f6f`.

### Prueba humana y build final

- El usuario jugó el ejecutable completo **varias veces** (movimiento, salto,
  obstáculos, caída, recolección, victoria y reinicio) sin incidencias.
- Build Windows x64:
  `projects/prototype/UnityMCP-Test/Builds/CrystalExplorer/CrystalExplorer.exe`.
- **Fallo real del primer build:** todo salía magenta porque `Shader.Find` no
  incluye URP Lit en el player. Se creó `Assets/Resources/RuntimeLit.mat` y el
  bootstrap lo carga desde `Resources`; el segundo build salió correcto.
- Build final: 0 errores, 0 warnings; captura del Player con isla verde,
  obstáculos grises, jugador azul, 5 cristales y HUD `0 / 5`.
- Se eliminó `BrokenExample.cs` (smoke test de Fase 2).

### Skill `unity-pitfalls`

Base de conocimiento con **5 archivos de referencia** y más de 30 incidentes
reproducidos:

- `environment.md`: admin, términos, importación, PowerShell.
- `opencode-mcp.md`: config, MCP, permisos, agentes.
- `assets-scenes.md`: `.meta`, colliders, lifecycle, HUD.
- `builds.md`: shaders, escenas, builds asíncronos, configuración.
- `verification.md`: inyección de teclado, capturas, Editor vs Player.

Cada entrada tiene entorno, confianza, síntoma, causa, diagnóstico, solución,
verificación y alcance. La skill exige confirmar versión, paquetes, input y
build target antes de aplicar un arreglo.

### Hardening 1.0 — Play Mode, build y rendimiento (2026-11-30)

Los tres modelos consultados coincidieron en hacer esto antes de ampliar el
juego.

| Prueba | Resultado |
|---|---|
| Pruebas Play Mode | **4/4** en 1.14 s (bootstrap, recolección, caída/respawn, victoria y reinicio) |
| Ciclo con `-PlayMode` | **PASS**: 9 Edit Mode + 4 Play Mode |
| Build Windows x64 | Succeeded, 0 errores, 0 warnings |
| Sonda de rendimiento en build | 2 corridas con **4.53%** de varianza |
| FPS promedio | 909.84 y 868.66 (sin límite de VSync) |
| FPS p1 | 476.53 y 467.07 |
| Frame time p99 | 2.10 y 2.14 ms |
| Errores/excepciones | 0 y 0 |
| Verificador de umbrales | `PERF PASS` |
| Estabilidad 10 min | ✅ proceso vivo, 559.8 MB, sin cierre ni crash |

- Las pruebas Play Mode las escribe el humano; el developer sigue sin permiso
  sobre `Assets/Tests/**`.
- Integración: `unity-cycle.ps1 -PlayMode` corre la suite asíncrona, la sondea
  y la incluye en PASS/FAIL/INCONCLUSIVE/ERROR.
- Línea base versionada: `projects/prototype/UnityMCP-Test/docs/perf_baseline.json`.
- Verificador: `tools/validation/check-perf.ps1`.
- Sonda: `RuntimePerfProbe`, se activa con `CrystalExplorer.exe -perfprobe` y
  escribe `perf.json` en `persistentDataPath`.

**Corrección a Claude:** una prueba Play Mode no detecta el shader eliminado,
porque corre en el editor donde el shader existe. Ese fallo exige un smoke test
del build; por eso la sonda y la verificación visual del ejecutable forman parte
del hardening.

Commit: `1819247`.

### Tarea de mayor alcance — Nivel 2 (2026-11-30)

Objetivo: medir autonomía real con una tarea de integración sobre un proyecto
existente, no con un bug de una línea.

- El agente `developer` implementó el **nivel 2** en **1 intento**, **246.3 s**.
- **0 intervenciones humanas sobre el código** y **0 cambios fuera de alcance**
  (solo `GameBootstrap.cs` y `PatrolHazard.cs`; escenas, pruebas, settings y
  paquetes intactos).
- Entregó: catálogo de niveles, `LoadLevel`, `RespawnPlayer`, transición con N,
  HUD `Nivel 2 - Cristales: X / 7`, victoria final y un peligro móvil con
  `Rigidbody` kinematic y respawn sin perder cristales.
- Nivel 1 quedó intacto: 5 cristales, HUD y victoria originales.
- Pruebas: **9 Edit Mode + 9 Play Mode** (5 nuevas del nivel 2 escritas por el
  humano), todas en verde. Build Windows x64 con 0 errores y 0 warnings.
- Verificación visual: `Nivel 2 - Cristales: 0 / 7`, obstáculos nuevos y peligro
  naranja en movimiento.

Fallos encontrados durante la tarea (no del agente):

1. Mi prueba del peligro teletransportaba al jugador una unidad de más; se
   corrigió la prueba.
2. El ciclo marcaba ERROR cuando una prueba Play Mode fallaba porque el stderr
   nativo contaminaba el JSON; ahora filtra la línea JSON y reporta FAIL.

Commit: `5cd9de7`.

### Menú de inicio y UX (2026-11-30)

- El agente implementó el menú en **1 intento efectivo** (~84 s) y **0
  intervenciones humanas sobre el código**.
- Menú al iniciar: título `CRYSTAL EXPLORER`, instrucción y pista, fondo
  semitransparente, HUD oculto e input del jugador deshabilitado.
- Enter inicia el nivel 1; tras la victoria del nivel 2, Enter vuelve al menú.
- R y N solo funcionan fuera del menú.
- Niveles 1 y 2 conservan su comportamiento.
- Pruebas: **9 Edit Mode + 12 Play Mode** (3 nuevas del menú), todas en verde.
- Build Windows x64 con 0 errores y 0 warnings; menú verificado en el ejecutable.
- Incidente de proceso: un `Select-Object -First` cortó la primera ejecución del
  agente a los 66 s; se relanzó redirigiendo la salida a archivo. Quedó registrado
  como `ENV-007` en la skill `unity-pitfalls`.

Commit: `5bda5cb`.

## Segundo juego — Lights Out Maze (en curso)

Los tres modelos propusieron varios conceptos. Claude y Gemini recomendaron un
juego de sigilo con conos de visión; ChatGPT propuso un puzzle de energía. Se
eligió el sigilo por 2 de 3 y porque prueba capacidades nuevas: FSM, matemática
de visión y oclusión por raycast.

### Roadmap registrado

`docs/workflows/multi-game-roadmap.md`:

1. Crystal Explorer — completado.
2. Lights Out Maze — en curso.
3. Power Grid — pendiente.
4. Gravity Shift — pendiente.
5. Core Defense — pendiente.

### Rebanada 1 — núcleo de sigilo

- Proyecto independiente en `projects/lights-out` con Unity 6.3 LTS, URP,
  Pipeline y MCP propios.
- El agente creó en 2 intentos (327.6 s): `VisionMath`, `GuardState`,
  `PlayerMotor`, `CameraFollow`, `GuardAgent`, `GameBootstrap` y ensamblados.
- **Intervención humana:** las rutas de los guardias cruzaban muros; se
  ajustaron a pasillos libres (z=7 y z=-8).
- Pruebas escritas por el humano: **12 Edit Mode + 4 Play Mode**, todas en verde.
- El ciclo se mejoró para reintentar Play Mode si arranca en vacío y para
  tolerar el stderr de tests fallidos.
- Verificación visual: muros, jugador, guardia, salida y HUD `Nivel 1 - A salvo`.
- Commit: `8bba96c`.

### Rebanada 2 — menú, nivel 2, interruptores y barrera

- **2a (menú + niveles):** 1 intento, 140 s. Menú `LIGHTS OUT MAZE`, Enter para
  jugar, nivel 2 con 3 guardias y transición con N.
- **2b (interruptores + barrera):** 1 intento, 208 s. `BarrierGate` y
  `SwitchPlate`; la barrera bloquea la salida y se abre 5 s con cualquiera de
  las dos placas.
- Pruebas: **12 Edit Mode + 9 Play Mode**, todas en verde.
- Build Windows x64: 0 errores, 0 warnings; menú verificado en el ejecutable.
- El juego quedó jugable con menú, 2 niveles, detección, barrera y reinicio.
- **Intervenciones humanas:** ajuste de rutas de guardias, corrección de
  `SwitchPlate` para detectar al jugador teletransportado y las pruebas.
- **Mejora del entorno:** el ciclo reintenta Play Mode si arranca en vacío.

Commit: `8d6ee98`.

### Cierre de Lights Out Maze

Tras la revisión de las tres IAs se cerró el juego antes de empezar el tercero.

- **Rendimiento:** 5 corridas con sonda en el build. Mediana 941.12 FPS,
  p1 mediana 681.38, mínimo p1 446.17, 0 errores. Baseline en
  `projects/lights-out/docs/perf_baseline.json`.
- **Smoke test del build:** `tools/validation/check-build.ps1` arranca el
  ejecutable, comprueba que sigue vivo y escanea `Player.log` sin excepciones.
  Resultado: PASS.
- **Captura del nivel 2 en el build:** HUD `Nivel 2 - A salvo`, barrera roja,
  dos placas amarillas y guardias.
- **Flag `-level2`:** permite arrancar directo en el nivel 2 para smoke tests y
  capturas.
- **Verificador de umbrales:** `check-perf.ps1` con la baseline propia → PASS.
- Commits: `8be25d9` (cierre y smoke), `0e4b913` (scaffold de Power Grid).

Pendiente: playtest humano del build.

## Tercer juego — Power Grid (completado)

Puzzle determinista con modelo puro, evaluador de energía y presentación
separada, siguiendo la recomendación de las tres IAs.

### Rebanadas

| Rebanada | Intentos | Tiempo | Resultado |
|---|---|---|---|
| 1 — núcleo + nivel 1 | 2 | 227 s | `GridNode`, `PowerGridModel`, `PowerEvaluator`, nivel 1 |
| Corrección de coordenadas | 1 | — | El modelo conecta vecinos a distancia 1; el nivel usaba 2 |
| 2 — menú + nivel 2 | 2 | 234 s | Menú, bifurcación con tee y 2 receptores |

### Verificación

| Prueba | Resultado |
|---|---|
| Edit Mode | **12/12** (puertos, rotación, BFS, bifurcación, reset) |
| Play Mode | **8/8** (nivel 1, victoria, reinicio, menú, nivel 2) |
| Build Windows x64 | **0 errores, 0 warnings** |
| Smoke test del build | **PASS** |
| Rendimiento (5 corridas) | Mediana **429 FPS**, p1 mediana **218**, 0 errores |
| Baseline + verificador | `projects/power-grid/docs/perf_baseline.json` → PASS |
| Capturas | Menú y nivel 2 en el ejecutable |

- Build: `projects/power-grid/Builds/PowerGrid/PowerGrid.exe`.
- Commit: `267e6e5`.

### Pendiente de Power Grid

- Playtest humano.
- El nivel 2 se verificó por lógica y captura; falta una sesión jugada.

## Cuarto juego — Gravity Shift (completado)

Plataformas 3D con inversión de gravedad en un solo eje, siguiendo el contrato
de integración.

### Rebanadas

| Rebanada | Intentos | Tiempo | Resultado |
|---|---|---|---|
| 1 — núcleo + nivel 1 | 1 | 251 s | `GravityState`, `GravityMotor`, cámara, sala con techo y salida superior |
| 2 — menú + nivel 2 | 1 | 383 s | Menú, sala 24×24, peligro móvil y salida superior |

### Verificación

| Prueba | Resultado |
|---|---|
| Edit Mode | **4/4** (signo, toggle, doble toggle, reset) |
| Play Mode | **11/11** (toggle sin teleport, aterrizaje en techo, salida, reinicio, menú, nivel 2, peligro, invariantes) |
| Build Windows x64 | **0 errores, 0 warnings** |
| Smoke test | **PASS** |
| Rendimiento (5 corridas) | Mediana **343 FPS**, p1 mediana **155**, 0 errores |
| Baseline + verificador | `projects/gravity-shift/docs/perf_baseline.json` → PASS |
| Capturas | Menú y nivel 2 en el ejecutable |

- Build: `projects/gravity-shift/Builds/GravityShift/GravityShift.exe`.
- Commit: `17f670d`.
- Fallos propios corregidos: aislamiento entre tests y altura del centro del
  jugador al comprobar la salida (eran errores de las pruebas, no del juego).

### Pendiente de Gravity Shift

- Playtest humano.

## Quinto juego — Core Defense (completado)

Arena de defensa con oleadas, torretas, economía y núcleo, con simulación pura
determinista separada de la presentación.

### Rebanadas

| Rebanada | Intentos | Tiempo | Resultado |
|---|---|---|---|
| 1 — simulación pura | 1 | 205 s | Núcleo, enemigos, torres, oleadas, energía, victoria/derrota |
| 2 — presentación | 1 | 236 s | Arena, vistas, pooling, HUD, teclas 1–4 y R |
| 3 — menú + nivel 2 | 1 | 201 s | Menú, 4 oleadas más rápidas, transición con N |

### Verificación

| Prueba | Resultado |
|---|---|
| Edit Mode | **13/13** (spawn, movimiento, daño, torres, derrota, determinismo, nivel 2) |
| Play Mode | **9/9** (HUD, torres, reinicio, enemigos, derrota, menú, nivel 2) |
| Build Windows x64 | **0 errores, 0 warnings** |
| Smoke test | **PASS** |
| Rendimiento (5 corridas) | Mediana **329 FPS**, p1 mediana **154**, 0 errores |
| Baseline + verificador | `projects/core-defense/docs/perf_baseline.json` → PASS |
| Capturas | Menú y nivel 2 en el ejecutable |

- Build: `projects/core-defense/Builds/CoreDefense/CoreDefense.exe`.
- Commit: `c2058bc`.
- Fallos propios corregidos: expectativa de 0 enemigos al inicio y mensaje de
  HUD en el nivel 2 (eran errores de las pruebas).

### Serie completa — 5 juegos

| Juego | Tests | Build | Smoke | Perf mediana / p1 | Playtest |
|---|---|---|---|---|---|
| Crystal Explorer | 24 | ✅ | PASS | 909 / 476* | ✅ |
| Lights Out Maze | 23 | ✅ | PASS | 941 / 681 | ✅ |
| Power Grid | 22 | ✅ | PASS | 429 / 218 | ✅ |
| Gravity Shift | 15 | ✅ | PASS | 343 / 155 | ⏳ |
| Core Defense | 22 | ✅ | PASS | 329 / 154 | ⏳ |

**Total: 106 pruebas, 5 builds limpios, 5 baselines de rendimiento.**

\* Crystal Explorer usó 2 corridas; el resto, 5.

### Instrumentación tras la serie (2026-11-30)

Las tres IAs coincidieron en que los fallos no eran de lógica, sino de
desalineación con Unity. Se añadió:

- **Contrato de integración obligatorio**:
  `docs/standards/unity-integration-contract.md` (shaders, triggers con
  CharacterController, geometría lógica vs. mundo, referencias, build y
  evidencia). Enlazado desde `AGENTS.md`.
- **Ficha de métricas comparable**: `docs/workflows/game-metrics.md`, con los
  datos de los tres juegos y las fórmulas de autonomía.
- **Pruebas de invariantes espaciales** en los tres proyectos:
  - Crystal Explorer: cristales dentro del suelo, spawn sin obstáculos, nivel 2
    con 7 cristales y peligro. **9 Edit + 15 Play**.
  - Lights Out: rutas de guardias sin muros, nivel 2 con 3 guardias y 2
    interruptores. **12 Edit + 11 Play**.
  - Power Grid: coordenadas del nivel 1 y del grafo de bifurcación del nivel 2.
    **12 Edit + 10 Play**.
- **Total de la serie: 69 pruebas en verde.**

Commit: `6987ce5`.

### Evaluación de las IAs (2026-11-30)

- Las tres coinciden: repetibilidad **prometedora pero no demostrada** con n=2.
- Claude y Gemini piden cerrar el segundo juego antes del tercero; ChatGPT
  acepta avanzar con Power Grid como prueba de control.
- Recomendaciones aplicadas: baseline con 5 corridas, smoke test de build,
  captura del nivel 2 y cierre del juego.
- Pendiente de adoptar: métricas de coste, clasificación de intervenciones por
  causa y tasa de defectos escapados.

### Pendiente del piloto

- Añadir una pantalla de reinicio explícita y condición de derrota (opcional).
- Medir una tarea de mayor alcance (menú de inicio o segundo nivel) con el
  protocolo de intentos, tiempo y cambios fuera de alcance.
- Añadir pruebas Play Mode y medir rendimiento en sesión real.
- Evaluar autonomía con las métricas de ChatGPT: tareas sin ayuda, regresiones,
  cambios fuera de alcance y tiempo humano.

## Siguiente paso verificable

Cerrar la rebanada 2 del piloto (obstáculos, caída, reinicio verificado) y hacer
la prueba de juego completa con teclado.
