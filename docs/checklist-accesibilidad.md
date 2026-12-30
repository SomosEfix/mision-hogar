# Checklist de accesibilidad: Misión Hogar

Base: WCAG 2.2 nivel AA. Para la banda de 3 a 6 años se suman las reglas de diseño infantil. Cada punto se revisa antes de cada versión publicada.

## Visual
- [ ] Texto con contraste mínimo 4,5:1 (3:1 si el texto es grande).
- [ ] Botones, íconos y bordes de foco con contraste mínimo 3:1.
- [ ] Ninguna información depende solo del color (siempre hay texto o ícono).
- [ ] El texto se puede agrandar hasta 200% sin perder contenido ni tapar botones.
- [ ] Foco visible en cada elemento que se puede usar con teclado.

## Motor
- [ ] Botones de al menos 44×44 px (AA exige 24×24 px; la banda de 3 a 6 usa 75 px).
- [ ] Ningún botón importante está pegado al borde inferior de la pantalla.
- [ ] Ninguna acción exige gestos complejos (arrastrar varias veces, mantener presionado) como única opción.
- [ ] Ningún temporizador apura al usuario. Si hay límite de tiempo, se puede extender o desactivar.

## Cognitivo y lectura
- [ ] Cada misión tiene texto, ícono y, en la banda de 3 a 6, lectura en voz alta.
- [ ] Textos cortos y con vocabulario simple según la banda de edad.
- [ ] Las mayúsculas se usan solo en la banda de 3 a 6. En las demás, mayúscula inicial y minúscula.
- [ ] Mensajes de error claros, sin culpar al usuario.
- [ ] Ningún contenido parpadea más de 3 veces por segundo.

## Lector de pantalla y teclado
- [ ] Todos los botones son `<button>` o enlaces reales, no `div` con clic.
- [ ] Los íconos sin texto tienen etiqueta (`aria-label`); los decorativos tienen `aria-hidden`.
- [ ] El orden de lectura coincide con el orden visual.
- [ ] La app se puede usar solo con teclado.

## Movimiento
- [ ] Las animaciones respetan la preferencia de "reducir movimiento" del sistema.
- [ ] Ninguna animación se activa sola sin que el usuario la pida.

## Idioma y registro
- [ ] `lang="es"` en cada página.
- [ ] Textos en español rioplatense, sin jerga técnica.

## Pruebas
- [ ] Revisión con herramientas automáticas (por ejemplo, axe) en cada versión.
- [ ] Prueba con personas que usan lector de pantalla o zoom antes de la primera versión pública.
- [ ] Prueba con chicos de cada banda de edad, siempre sin fotos ni grabaciones de caras.
