# Decisión 0003: puntos de experiencia, monedas y catálogo de 3 a 6 años

Fecha: 2026-12-30

## Decisiones

1. **Puntos de experiencia (XP) y monedas son cosas distintas.**
   - Los XP suben de nivel al chico (por ejemplo, "Super ordenador" o "Super barredor"). No se gastan.
   - Las monedas se gastan en elementos virtuales del avatar. Devolver un elemento recupera las monedas (ver decisión 5 de la 0002).

2. **Valores por misión:**
   - Misión de 1 paso: 5 XP y 3 monedas.
   - Misión de 2 pasos: 10 XP y 5 monedas.
   - Misión de 2 pasos con tarea chica (por ejemplo, guardar cubiertos o regar plantas): 5 XP y 3 monedas.

3. **Cambiar monedas por algo real** (por ejemplo, un juguete) lo hacen los padres fuera de la app. La app no maneja dinero ni muestra botones de compra.

4. **Catálogo de misiones de 3 a 6 años:** se usa la tabla de `docs/catalogo-misiones-3-6.md`. Se quitan las misiones que usan cuchillo o cocina, porque no cumplen las reglas de seguridad del catálogo.

## Pendiente

- Revisar en pruebas con la familia si 3 monedas por misión de 1 paso alcanza para el avatar más barato.

## Registro del proceso

- El 2026-12-30 el catálogo se subió directo a main, sin pull request. La regla de protección de main no lo bloqueó porque faltaba la opción "Restrict updates". Esa opción ya está activada.
