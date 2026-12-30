# MISIÓN: HOGAR

Una app de código abierto para que las tareas de la casa se vuelvan misiones de una liga familiar. Cada integrante tiene su perfil, suma experiencia, ahorra monedas y confirma sus tareas con la familia.

## Principios

- **Los datos de la familia son de la familia.** No hay publicidad, rastreo de terceros ni compras dentro de la app.
- **Los niños no se comunican con nadie fuera de su familia** dentro de la app. No hay chat, ni ubicación.
- **Nadie es castigado** por no hacer tareas. Nadie es vigilado por otro integrante.
- **Se guarda solo lo necesario.** Las fotos se borran a los 30 días.

## Reglas no negociables

Estas reglas no se pueden desactivar por configuración, ni por un cambio de interfaz, ni por decisión de un solo integrante del proyecto. Cambiarlas exige una decisión pública y fechada en `docs/decisiones/`.

1. Ningún integrante puede leer ni modificar datos de otra familia.
2. Un niño no puede leer ni modificar datos de un adulto ni cambiar permisos.
3. Ninguna foto sale de la familia ni se publica.
4. Ningún dato personal se envía a terceros.
5. Las fotos se borran a los 30 días de confirmada la tarea.
6. Un PIN nunca se guarda en texto plano y tiene límite de intentos en el servidor.

Estas reglas se aplican en la base de datos. Cada una tiene una prueba automática que bloquea el cambio si falla.

## Estado

En etapa temprana. Primero se construyen las reglas y la seguridad; después, las pantallas.

## Cómo colaborar

Lee [CONTRIBUTING.md](CONTRIBUTING.md). Para reportar una vulnerabilidad, usa el canal privado de [SECURITY.md](SECURITY.md), no un issue público.

## Licencia

[AGPL-3.0](LICENSE). Si usas una versión modificada para ofrecer el servicio a otras personas, debes publicar tus cambios.

## Instancia oficial

La garantía de privacidad descrita arriba aplica a la instancia oficial de este proyecto. Si alguien usa una copia modificada u otra instancia, las reglas de privacidad dependen de esa copia y este proyecto no las garantiza.
