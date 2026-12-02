---
name: antes-despues-diseno
description: "Úsala siempre que se hable de diseño o se cambie algo visual (UI, HUD, colores, modelos, arte, animaciones, menús, retratos, cámara). Exige capturar el antes, aplicar el cambio, capturar el después con el mismo encuadre y entregar una imagen comparativa etiquetada; nunca afirma que un cambio visual quedó bien sin enseñar los dos estados."
---

# Antes y después de diseño

**Versión:** 1.0
**Uso:** cualquier cambio visual en un juego o app: pantallas, HUD, paletas,
modelos, props, animaciones, cámara, retratos, efectos.
**No usar para:** cambios sin efecto visual (lógica, guardado, red, rendimiento)
salvo que el usuario pida una captura igualmente.

## Regla principal

Nunca decir "quedó mejor", "ya se ve" o "listo" sin enseñar **el antes y el
después**. Si no hay antes, se captura antes de tocar nada. Si el cambio no se
puede capturar (audio, sensación, tiempo de respuesta), se dice explícitamente
en vez de fingir una imagen.

## Flujo obligatorio

1. **Antes.** Con el build actual, captura con un encuadre fijo y anótalo:
   ventana, resolución, nivel, pose, cámara, estado del juego.
2. **Cambio.** Aplica una sola modificación visual y recompila.
3. **Después.** Repite exactamente el mismo encuadre y estado. Nada de mover la
   cámara, cambiar de nivel ni dejar notificaciones encima.
4. **Comparativa.** Compón las dos imágenes con etiquetas `ANTES` y `DESPUÉS`
   usando `compare.ps1` (incluido en esta skill).
5. **Lectura.** Describe qué cambió, qué no cambió y qué queda pendiente. Si el
   cambio es sutil, dilo: "el tono cambió poco a esta distancia".

## Reglas de captura

- Misma resolución y mismo tamaño de ventana en las dos tomas.
- Forzar la ventana al frente antes de capturar; el escritorio no cuenta.
- Cerrar o tapar notificaciones (Discord, NVIDIA) que caigan sobre el encuadre.
- Misma hora del día y mismo estado: si el antes tiene enemigos, el después
  también.
- Para UI: misma pantalla y misma opción seleccionada.
- Para modelos: mismo ángulo y misma distancia; si se puede, retrato aislado.
- Para un detalle pequeño, recortar **la misma región** en ambas imágenes.

## Composición

```powershell
powershell -File compare.ps1 `
  -Before "ruta\antes.png" -After "ruta\despues.png" `
  -Out "ruta\comparativa.png" `
  -CropX 700 -CropY 500 -CropW 520 -CropH 260
```

- `CropX/CropY/CropW/CropH` son opcionales; si se indican, se recorta la misma
  región en las dos imágenes.
- El script apila antes arriba y después abajo, con etiqueta y borde.
- Guardar las tres imágenes: `*-antes.png`, `*-despues.png`, `*-comparativa.png`.

## Dónde guardar

- Capturas de trabajo: `tools/reports/captures/`.
- Si la comparativa documenta una decisión, copiarla a `docs/capturas/` y
  enlazarla desde el ADR o el documento de diseño correspondiente.

## Entrega al usuario

El chat puede no renderizar enlaces a imágenes del disco. Después de generar la
comparativa, ábrela en el panel de archivos con `browser.tabs.open({ path })`
usando una ruta **dentro del workspace**, y pega también la ruta relativa en el
mensaje. Si el usuario dice que no la ve, vuelve a abrirla y ofrece las dos
imágenes por separado.

## Qué mirar al juzgar

1. ¿Se distingue el cambio a **tamaño real de juego**, no con zoom?
2. ¿Se rompió algo que antes se leía bien (contraste, silueta, jerarquía)?
3. ¿El cambio es coherente con la paleta y el estilo del resto?
4. ¿Hay artefactos: sombras sólidas, recortes, texturas magenta, texto cortado?

Si hay dudas de gusto, la comparativa se envía a la IA de dirección visual
(Muse o Gemini) con la pregunta concreta; no se decide por intuición.

## Errores que esta skill evita

- "Ya se ve" sin imagen.
- Comparar dos builds distintos sin decirlo.
- Enseñar solo el después y perder la referencia.
- Capturar con otra cámara o resolución y llamarlo comparación.
- Cambiar tres cosas a la vez y atribuir el resultado a una.
