# Misión Hogar: app web (base)

Esta carpeta es la base de la app (Next.js). Todavía no tiene conexión con la base de datos
ni el panel del adulto. Ver `docs/estado-proyecto.md` para lo pendiente.

## Probar en la compu
1. Instalar Node.js (versión 20 o superior).
2. En la carpeta `web`: `npm install`
3. `npm run dev` y abrir http://localhost:3000

## Subir a Vercel (pasos para Eve)
1. Entrar a https://vercel.com con la cuenta de GitHub SomosEfix.
2. "Add New" → "Project" → elegir el repo `mision-hogar`.
3. En "Root Directory" elegir `web`.
4. En "Environment Variables" cargar:
   - `NEXT_PUBLIC_SUPABASE_URL` (la URL del proyecto de Supabase)
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY` (la clave "anon public")
   NUNCA cargar la clave "service_role".
5. "Deploy".

Cada cambio que entre a `main` se publica solo. Por eso los cambios van por pull request.
