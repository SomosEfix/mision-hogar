# Cómo contribuir

Gracias por querer ayudar. Antes de empezar, lee los principios del README.

## Funciones que no se aceptan

Ningún cambio puede agregar, aunque sea de forma parcial:

- Chat o mensajería entre personas dentro de la app.
- Ubicación, cámara en vivo o micrófono.
- Publicidad, compras dentro de la app o rastreo de terceros.
- Castigos: pérdida de puntos, vidas, racha obligatoria, mensajes de vergüenza.
- Rankings que incluyan a niños frente a adultos.
- Acceso de un integrante a datos de otra familia.

## Reglas de privacidad

Un cambio que toque datos, permisos, fotos o la base de datos debe cumplir las seis reglas no negociables del README. Eso se verifica así:

- Las pruebas de privacidad corren en cada cambio. Si una falla, el cambio se bloquea.
- Ningún cambio puede desactivar, saltear o debilitar una prueba de privacidad para que pase.
- Ningún cambio puede agregar un modo de depuración o una cuenta que salte los permisos.
- Los cambios en archivos de privacidad necesitan una decisión registrada en `docs/decisiones/`, con fecha y motivo.
- Esto aplica también al responsable del proyecto.

## Cómo proponer un cambio

1. Abre un issue describiendo qué problema resuelve.
2. Si toca datos personales o acceso, explica qué datos y quién los ve.
3. Envía un pull request chico. Un cambio por pull request.
4. El cambio no se acepta sin pruebas que cubran las reglas de seguridad afectadas.

## Decisiones importantes

Las decisiones de seguridad y de privacidad se registran en la carpeta `docs/decisiones/`, con fecha y motivo.
