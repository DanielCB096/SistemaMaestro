---
name: credenciales-de-prueba
description: "Úsala siempre que vayas a pedirle a una persona que pruebe, confirme, inicie sesión o valide algo en una app, servicio o despliegue. Entrega en el mismo mensaje URL, usuario, contraseña, MFA, vigencia, datos de prueba, pasos y limpieza; nunca pidas 'inicia sesión' sin credenciales."
---

# Credenciales de prueba

**Versión:** 1.0  
**Prioridad:** P1 (obligatoria para cualquier prueba manual)  
**Dueño:** DeepSeek  
**Revisión:** 2026-11-28  
**Origen:** preferencia explícita del usuario: «dame credenciales cada vez que me pidas hacer una prueba».

## Propósito

Que una persona nunca tenga que adivinar cómo entrar a probar algo. Si el agente pide una prueba manual, en ese mismo mensaje debe entregar credenciales completas y vigentes, el entorno exacto y qué hacer. Sin credenciales no hay petición de prueba.

## Cuándo se activa

- El agente pide iniciar sesión, probar una pantalla, validar un flujo, hacer un humo o confirmar un despliegue.
- El agente pide una captura, un mensaje de error o «dime si te funciona».
- El agente entrega una URL de staging, producción o local para que la persona la abra.
- El agente pide probar acceso, cobro, alta, renovación, cancelación, respaldo o restauración.

## Cuándo no se activa

- Pruebas automáticas que ejecuta el agente sin intervención humana.
- Consultas o revisiones de solo lectura que no requieren iniciar sesión.
- Preguntas de diseño o producto que no implican abrir la aplicación.

## Reglas inviolables

1. **Sin credenciales no se pide la prueba.** El mensaje que pide probar incluye el bloque completo de la sección «Plantilla».
2. **Credenciales en el mismo mensaje.** No se prometen «luego te paso», no se mandan a un archivo y no se dejan en un commit, documento, captura ni log.
3. **Si no existen, se crean antes de pedir la prueba.** En staging o local se crea un usuario desechable con contraseña conocida, rol mínimo y MFA desactivado. En producción solo con permiso explícito.
4. **Producción no se toca en silencio.** Nunca crear usuarios, cambiar contraseñas ni desactivar MFA en producción sin autorización. Si la prueba usa la cuenta real de la persona, se dice claro: «usa tu usuario X; la contraseña es la que ya tienes» y no se pide que la comparta.
5. **Nunca reutilizar contraseñas.** Cada usuario de prueba lleva una contraseña única, aleatoria y distinta de la de producción.
6. **Vigencia y limpieza.** Toda credencial temporal indica cuándo caduca y qué se borrará al terminar: usuario, sesiones, base de staging, servicio o datos de prueba.
7. **URL exacta.** Se entrega con esquema, host o IP y puerto. Si el certificado es autofirmado, se avisa y se indica cómo continuar.
8. **Resultado esperado por paso.** La persona debe saber qué debería ver; si falla, qué texto o captura devolver.
9. **Si falla el acceso, se resuelve.** No se pide «inténtalo otra vez» sin dar una credencial nueva, desbloquear el usuario o revisar el MFA.

## Plantilla obligatoria

Copiar y completar en el mismo mensaje que pide la prueba:

```text
Entorno: <local | staging | producción>
URL: <https://host:puerto/ruta>
Usuario: <usuario>
Contraseña: <contraseña>
Rol: <OWNER | ADMIN | STAFF | ...>
MFA: <desactivado | código TOTP en la app | código de respaldo>
Vigencia: <hasta fecha/hora o “mientras dure la prueba”>
Datos de prueba: <socio, plan, importe o “no aplica”>
Pasos:
1. ...
2. ...
Resultado esperado:
- ...
Si falla, envíame: <texto del error o captura>
Al terminar: <usuario se elimina | base se borra | servicio se detiene>
```

## Flujos por entorno

### Local o staging

1. Crear el usuario antes de escribir el mensaje: contraseña aleatoria de 16+ caracteres, rol mínimo, `MFA_ENABLED=0`, `IS_ACTIVE=1`, sin bloqueo.
2. Verificar el login con una llamada real antes de entregarlo (no entregar credenciales sin probarlas).
3. Entregar el bloque completo y decir qué base se usa (por ejemplo, `GymManager_Staging`).
4. Al terminar: borrar el usuario, cerrar sesiones y eliminar la base temporal si aplica.

### Producción

1. Preferir la cuenta real de la persona: dar usuario y URL, aclarar que la contraseña es la que ya usa y que no se comparte por chat.
2. Si hace falta una cuenta desechable, pedir permiso primero, crear el usuario con rol mínimo y vencimiento, y borrarlo al terminar.
3. No desactivar MFA del owner ni cambiar su contraseña para una prueba.
4. No crear socios, pagos ni datos de prueba sin autorización; si se crean, dejar dicho cómo se eliminarán.

### Aplicaciones sin login

Si la prueba no requiere credenciales, decirlo explícitamente: «esta prueba no pide usuario ni contraseña» y dar solo URL, pasos y resultado esperado. No inventar un bloque vacío.

## Checklist antes de enviar la petición

- [ ] ¿El mensaje pide una prueba manual? Si no, no aplica.
- [ ] ¿Incluye URL exacta, usuario, contraseña, rol y estado de MFA?
- [ ] ¿La contraseña fue probada y funciona?
- [ ] ¿Dice la vigencia y qué se limpia al terminar?
- [ ] ¿Los pasos y el resultado esperado son claros?
- [ ] ¿Está libre de secretos en archivos, documentos o commits?

## Anti-patrones

- «Abre la app e inicia sesión» sin usuario ni contraseña.
- «Usa las credenciales de siempre» cuando no se han entregado nunca.
- Mandar la contraseña en una nota, un `.txt` o un commit.
- Crear un usuario en producción sin avisar y dejarlo activo.
- Reutilizar la contraseña del owner para un usuario de prueba.
- Pedir captura sin decir qué pantalla ni qué resultado se espera.
- Cambiar la contraseña del owner para «simplificar» la prueba.

## Referencias

- [`seguridad-permisos`](../seguridad-permisos/SKILL.md)
- [`protocolo-de-cambio`](../protocolo-de-cambio/SKILL.md)
- [`AGENTS.md`](../../../../AGENTS.md)

## Historial

| Versión | Fecha | Cambio |
|---|---|---|
| 1.0 | 2026-11-28 | Creación por preferencia del usuario: credenciales en cada petición de prueba |
