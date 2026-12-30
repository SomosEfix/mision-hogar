# 0002 - Web app primero, bandas de edad y guía del juego

Fecha: 2026-12-29
Decide: Eve (único responsable de cambios de privacidad)

## Decisiones

1. **Primera versión: web app instalable** (PWA) en celular y computadora. La app nativa queda para más adelante, sobre la misma base de datos.

2. **Bandas de edad** (se elige en el perfil del chico, lo configura un adulto):
   - 3 a 6 años: mayúsculas, audio que lee en voz alta, pocas opciones por pantalla, botones grandes con íconos y texto, héroes y personajes.
   - 7 a 9 años: mayúscula inicial con minúscula, frases cortas, misiones tipo checklist, insignias, historia que avanza.
   - 10 a 13 años: texto completo, avatar personalizable, metas de equipo o de ahorro.
   - 14 a 17 años: diseño sobrio, elige sus propias misiones, economía más real, puede desactivar temas infantiles.

3. **Solo se guarda la banda de edad**, nunca la fecha de nacimiento.

4. **Guía del juego.** Por defecto, un personaje de superhéroe original que da las misiones. Si la familia lo elige, el guía puede ser el avatar de papá o mamá. Ese avatar es una ilustración elegida por el adulto, nunca una foto.

5. **Cosméticos con monedas.** Las monedas compran elementos para el avatar. Las compras no se devuelven: no hay reembolso de monedas (ver decisión 0003).

6. **Sin compras dentro del juego** y **sin ranking entre chicos y adultos** (regla ya vigente en el documento maestro).

7. **Sin fotos de personas** en avatares, guía ni pantallas: solo ilustraciones.

8. **Accesibilidad:** WCAG 2.2 nivel AA como mínimo.

9. **Referencia externa:** Matific sirve como ejemplo de mecánica. No se copian su arte, personajes, nombre ni su modelo de datos.

## Pendiente

- Preguntar a la familia si el guía es el personaje por defecto o el avatar de papá o mamá (decisión por hogar, no por la app).

## Gobernanza (decidido 2026-12-29)

10. **Sin auditoría paga por ahora.** La revisión es pública: cualquiera puede leer el código y abrir un reporte. Las fallas de seguridad se reportan por el canal privado de SECURITY.md.

11. **Financiamiento futuro:** solo donaciones voluntarias (por ejemplo, GitHub Sponsors). Nunca publicidad ni venta de datos.

12. **Protección de la privacidad en GitHub** (a configurar por Eve):
    - Rama `main` protegida: ningún cambio entra sin pull request aprobado por Eve.
    - Archivo CODEOWNERS: cualquier cambio en migraciones, pruebas, reglas de privacidad o SECURITY.md requiere la aprobación de Eve.
    - Pruebas de privacidad obligatorias: el cambio no se puede unir si fallan.
    - Límite honesto: cualquiera puede copiar el código y correr su propia versión. La garantía aplica a la instancia oficial del proyecto, y eso se debe decir con claridad en el README.

13. **Nombre:** pendiente. Candidatos iniciales: Misión Hogar, Héroes del Hogar, Escuadrón Familiar, Equipo Hogar, Liga Familiar. Antes de elegir, revisar que no exista una app con el mismo nombre.

## Nombre, identidad y referencias (decidido 2026-12-29)

14. **Nombre de trabajo:** Misión Hogar. Se puede cambiar antes del lanzamiento.

15. **Referencias de otras apps:** se estudian patrones de uso públicos (qué funciones existen, cómo se organiza la pantalla) para inspirarnos. No se copian textos, imágenes, íconos, personajes, nombres ni código de apps comerciales. Código de otros proyectos solo si la licencia lo permite (MIT u otra abierta) y con atribución.

16. **Personajes:** originales. No se usan personajes de Marvel ni de DC, ni versiones parecidas en rasgos o diseño. Ningún personaje imita a una persona real.

17. **Paleta de color** (contraste verificado):
    - Fondo crema #FFF8E7
    - Texto principal #1B1B1B (16,27:1)
    - Títulos azul marino #1D3557 (11,67:1)
    - Acción principal rojo #C1121F, con texto blanco (6,22:1)
    - Recompensas amarillo #FFB703, con texto azul marino (7,08:1)
    - Éxito verde #2A9D8F, con texto oscuro (5,18:1). El texto blanco sobre verde no alcanza (3,32:1).

18. **Criterio de contraste:** WCAG 2.2 nivel AA, mínimo 4,5:1 para texto y 3:1 para componentes como botones e íconos.

19. **Paleta de otros proyectos no se reutiliza.** La del manual de marca de PAS Capacitaciones pertenece a otro negocio.

## Personajes de fauna y misiones públicas (ideas, sin decidir)

20. **Personajes de fauna nativa** (por ejemplo: yaguareté, carpincho, hornero, yacaré, ranita, sapo). Se diseñan originales, inspirados en la fauna, sin copiar ilustraciones existentes. Para la banda más chica, personajes simples y redondeados con un rasgo fuerte cada uno. Hay que revisar que la especie no esté en riesgo grave antes de usarla como héroe: el yaguareté, por ejemplo, es una especie amenazada y puede servir como mensaje de conservación.

21. **Misiones públicas (idea, no decidida):**
    - Hoy: misiones creadas dentro de cada familia, como ya está en el documento.
    - Después: un catálogo de misiones generales (caminar 20 minutos, ordenar un cajón, leer un cuento), sin GPS ni seguimiento, con confirmación de un adulto.
    - Más adelante, y solo con condiciones: misiones de la ciudad publicadas por organizaciones verificadas (municipio, escuela, ONG), sin fotos de chicos ni ubicaciones que identifiquen a una familia.

22. **Regla de seguridad para misiones al aire libre:** ninguna misión puede pedirle a un chico que salga solo ni que se encuentre con personas desconocidas. Toda misión fuera de casa requiere un adulto.

23. **Fotos de misiones públicas:** no se publican fotos de chicos. Una foto de una bolsa de basura en una plaza puede mostrar caras, patentes o lugares, así que la verificación se hace con confirmación de un adulto, no con foto pública.

## Chicos sin teléfono, sugerencias y misiones con tiempo (decidido 2026-12-29)

24. **Chicos sin teléfono propio.** La edad en la que cada familia les da teléfono es decisión de la familia. Los chicos no cargan misiones directamente en el tablero.

25. **Participación del chico:**
    - **Sugerir:** el chico propone una misión y un adulto la carga, la cambia o la rechaza.
    - **Registrar lo ya hecho:** el chico avisa que hizo algo y un adulto lo confirma para acreditar los puntos.

26. **Misiones con tiempo** (por ejemplo, juntar 5 juguetes antes de que termine una canción):
    - El temporizador es propio de la app. El adulto configura el tiempo, que es orientativo y nunca obligatorio.
    - En la banda de 3 a 6 años, las misiones con tiempo son opcionales.
    - Ninguna misión con tiempo castiga. Si no alcanza, el mensaje es "¡La próxima vez!" y no se resta nada.
    - Sin conexión con Spotify: no hay forma confiable de saber en qué parte de una canción está y pediría datos de cada familia.
    - El sonido lo elige el adulto entre dos opciones: una musiquita propia, sin licencias de por medio, o una pista de licencia libre (Creative Commons o dominio público) con su crédito. El sonido es opcional.
