# Blindaje y piloto

- **Iniciativa:** siguiente bloque de SistemaMaestro
- **Origen:** [Debate 2027](../03-producto/debate-iniciativa-2027.md)
- **Estado:** en ejecución; ZIP de soporte listo y paquete POSale preparado; respaldo de SQL Server pendiente en la PC de casa
- **Regla:** no se abre un quinto producto ni se toca Estilo/Taller

## Entregables

| # | Entregable | Evidencia |
|---|---|---|
| 1 | Respaldo diario de SQL Server en Centro Fit, retención 7 días, copia a USB | Restauración real con datos que cuadran |
| 2 | Estado del respaldo en `health.json` y panel | “Último respaldo OK” visible |
| 3 | ZIP de soporte desde el panel — **hecho 0.3.0** | ZIP saneado con salud, diagnóstico y equipo |
| 4 | Instalación limpia de POSale desde USB — **paquete en draft de GitHub**; prueba en casa | Windows 10/11 sin SDK, sin pasos improvisados |
| 5 | Hoja de piloto POSale de 30 días | Un piloto con fecha y responsable |

## Plan de 30 días

- **Días 1–7:** respaldo y restauración de Centro Fit.
- **Días 8–12:** ZIP de soporte.
- **Días 13–17:** instalación limpia de POSale.
- **Días 18–25:** 15 visitas a tiendas; bitácora por visita.
- **Días 26–30:** cierre de 1 piloto de POSale.

## Handoff

Sigue [handoff-casa.md](handoff-casa.md) para los pasos exactos en la PC de casa.

## Dónde se hace

- **Esta PC:** ZIP de soporte, guía de instalación y hoja de piloto.
- **PC de casa:** SQL Server, respaldo, restauración y prueba de Centro Fit.

## Criterio de avance

- Respaldo verificado y restauración probada.
- POSale instalado en un equipo independiente.
- 1 piloto de POSale comprometido con fecha.
- Fricciones documentadas.

## Qué no hacer

- Quinto vertical, MSI, actualizador o panel con acciones.
- Importador masivo antes del piloto.
- Funciones nuevas en Estilo o Taller.
- Cobrar Care antes de un segundo cliente.
