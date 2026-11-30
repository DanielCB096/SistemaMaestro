# Debate: siguiente iniciativa 2027

- **Fecha:** 2026-11-30
- **Modelos:** ChatGPT (producto), Claude (arquitectura y esfuerzo), Gemini (operación y campo)
- **Método:** dos rondas.
- **Pregunta:** con Estilo congelado y tres productos esperando piloto, ¿qué idear para 2027?
- **Estado:** en ejecución; ZIP de soporte listo (panel 0.3.0), POSale empaquetado, respaldo de Centro Fit pendiente en casa.

## Ronda 1

| Modelo | Propuesta principal | Quinto vertical | MSI |
|---|---|---|---|
| ChatGPT | Servicio de **Confianza Operativa y Continuidad** (respaldo + diagnóstico + Care) | No | No |
| Claude | **Kit de Confianza y Piloto**: respaldo Centro Fit + instalación POSale + guion de piloto | No | No |
| Gemini | **Blindaje y pilotos**: respaldo + ZIP de soporte + POSale + visitas | No | No |

## Ronda 2

| Tema | Convergencia |
|---|---|
| Quinto vertical | **No**: multiplica mantenimiento sin evidencia |
| Estilo / Taller | Congelados; no se tocan |
| MSI / actualizador | No; USB y despliegue manual |
| Primer entregable | Respaldo SQL Server de Centro Fit, con restauración probada |
| Segundo | ZIP de soporte en el panel |
| Tercero | Instalación limpia de POSale desde USB |
| Cuarto | Guion y hoja de piloto |
| Quinto | Pilotos en campo |

Diferencias: ChatGPT y Claude quieren **un piloto de tienda y uno de taller**; Gemini
prefiere **un solo piloto de POSale** y dejar Taller pausado. Se resuelve: el
objetivo es **un piloto de POSale primero**; Taller se retoma cuando el primero
esté operando o cuando aparezca un taller concreto.

## Decisión: "Blindaje y piloto"

No es un producto nuevo. Es una iniciativa de confiabilidad y validación:

1. **Respaldo SQL Server de Centro Fit**: diario, rotación 7 días, copia local y USB.
2. **Restauración probada** en otra máquina; estado en `health.json`.
3. **ZIP de soporte** desde el panel: `health.json`, logs, versiones y estado del respaldo.
4. **Instalación limpia de POSale desde USB** en Windows 10/11 sin herramientas de desarrollo.
5. **Hoja de piloto** de 30 días: criterios, precio posterior y fecha de decisión.

## Primeros 30 días

| Días | Trabajo | Evidencia |
|---|---|---|
| 1–7 | Respaldo de Centro Fit | Restauración real con datos que cuadran |
| 8–12 | ZIP de soporte | Paquete generado en una falla simulada |
| 13–17 | Instalación POSale en equipo limpio | Instalación sin pasos improvisados |
| 18–25 | Prospexión | 15 tiendas contactadas, bitácora por visita |
| 26–30 | Cierre | 1 piloto de POSale con fecha y responsable |

## Criterio para pasar a la siguiente iniciativa

- Centro Fit con respaldo verificado y **restauración probada**.
- POSale instalado y operando en un equipo independiente.
- **1 piloto de POSale comprometido** con fecha.
- Fricciones reales documentadas.

Si no hay piloto tras 25 contactos, el problema es de canal u oferta, no de
código. No se abre otro vertical.

## Qué no hacer

- Quinto vertical (HVAC, veterinaria) antes de un piloto.
- MSI, actualizador o panel con acciones.
- Importador masivo de catálogo antes de ver cómo captura el tendero.
- Funciones nuevas en Estilo, Taller o POSale sin evidencia del piloto.
- Cobrar "Care" a nuevos clientes antes de un segundo cliente.
- Confundir pruebas automatizadas o elogios con ventas.

## Bloqueo actual

El respaldo de SQL Server y su restauración **no se pueden probar en esta PC**:
no hay SQL Server configurado. La implementación y la prueba real van en la PC
de casa. Mientras tanto sí se puede preparar el ZIP de soporte, la instalación
de POSale y la hoja de piloto.
