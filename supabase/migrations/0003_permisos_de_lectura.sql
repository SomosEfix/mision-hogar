-- 0003_permisos_de_lectura.sql
-- Permite a los usuarios logueados leer y, donde corresponde, modificar las tablas.
-- Este archivo no da acceso a datos por sí mismo: las reglas de filas (RLS)
-- de las migraciones anteriores siguen decidiendo qué fila ve cada usuario.
-- Borrador sin probar.

-- Lectura: solo lo que las reglas permitan.
grant select on public.familias to authenticated;
grant select on public.miembros to authenticated;
grant select on public.movimientos to authenticated;
grant select on public.invitaciones to authenticated;

-- Miembros: los adultos pueden agregar, cambiar o quitar miembros.
-- La regla de filas limita esas acciones a los adultos de cada familia.
grant insert, update, delete on public.miembros to authenticated;

-- Familias: se crean solo con crear_familia(); no hay alta ni baja directa.
-- Movimientos e invitaciones: no hay escritura directa; se mantienen revocados.
