# Debate: release público de Estilo Maestro

- **Fecha:** 2026-11-30
- **Modelos:** ChatGPT (producto y distribución), Claude (build y release), Gemini (operación y soporte)
- **Método:** dos rondas.
- **Pregunta:** ¿se publica el primer release con `.exe` y MSI, o qué sigue?
- **Estado:** no se publica release; se arma paquete de piloto y se valida en campo.

## Ronda 1

| Modelo | Veredicto | Argumento |
|---|---|---|
| ChatGPT | **NO** | Validar 15 visitas y 4 preventas antes de invertir en distribución |
| Claude | **SÍ, acotado** | Pre-release solo con `.exe`, zip + SHA-256, probado en limpio; sin MSI |
| Gemini | **NO** | Instalar acompañado en las primeras barberías; el binario sin firma genera tickets |

**MSI:** 0 de 3 lo aprueba. Todos prefieren `.exe` o, más adelante, Inno Setup.

## Ronda 2

| Modelo | Veredicto final |
|---|---|
| ChatGPT | **NO** release público; paquete de demostración controlada para visitas |
| Claude | **SÍ**, pero como **release draft privado** (no descargable), un solo zip + hash |
| Gemini | **NO**; paquete USB probado en limpio y salir a las 15 visitas |

## Acuerdos

1. **No se publica un release público** con binarios todavía.
2. **No se construye MSI** (WiX); si hace falta instalador, será Inno Setup después.
3. El entregable correcto es un **paquete de piloto por USB**: ejecutable,
   guía rápida, registro y SHA-256.
4. Antes de repartir: probar en una máquina Windows limpia y documentar
   SmartScreen.
5. La prioridad es la **validación comercial**: 15 visitas y 4 preventas de $500.
6. No se paga firma de código hasta que las ventas la justifiquen.

## Desacuerdo

Claude propone un release **draft privado** en GitHub para tener un artefacto
reproducible. ChatGPT y Gemini prefieren no subir binarios. Se resuelve: se
genera el paquete local y reproducible con hash; si en campo hace falta, se
puede subir como draft sin anunciarlo. No se publica.

## Decisión

- No hay release público ni MSI en 0.2.0.
- Se crea el paquete de piloto:
  `artifacts\piloto\EstiloMaestro-0.2.0-win-x64.zip`.
- Contenido: `EstiloMaestro.exe`, `wwwroot`, `licencia-publica.pem`,
  `INSTALAR.txt`, `GUIA-RAPIDA.html`, `REGISTRO-PILOTO.csv` y `SHA256.txt`.
- Se copia a USB y se instala acompañado en las primeras barberías.

## Criterio para el primer release público

1. 15 visitas documentadas y 4 preventas cobradas de $500.
2. Instalación verificada en **2 equipos Windows limpios** sin .NET ni SDK.
3. Venta, ticket, respaldo, restauración y `health.json` correctos.
4. SHA-256 publicado y pasos de SmartScreen documentados.
5. Si piden instalador: Inno Setup, no WiX.

## Qué no hacer ahora

- Publicar binarios en GitHub o anunciar el producto como terminado.
- MSI, WiX, firma de código o actualización automática.
- Retrasar las visitas por perfeccionar el empaquetado.
- Confundir una demo exitosa con una venta validada.
