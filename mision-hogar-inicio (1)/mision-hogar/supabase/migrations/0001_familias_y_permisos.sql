-- 0001_familias_y_permisos.sql
-- Estructura inicial y reglas de acceso de MISIÓN: HOGAR.
-- Las reglas se aplican en la base de datos, no en la pantalla.
-- Estado: borrador sin probar. Debe pasar las pruebas de privacidad antes de aceptarse.

create extension if not exists pgcrypto;

-- ---------------------------------------------------------------
-- Tablas
-- ---------------------------------------------------------------

create table public.familias (
  id uuid primary key default gen_random_uuid(),
  nombre text not null check (char_length(nombre) between 1 and 60),
  creada_en timestamptz not null default now()
);

-- Un miembro es un adulto o un niño de una familia.
-- No guarda email ni datos de contacto: esos viven solo en auth.users.
create table public.miembros (
  id uuid primary key default gen_random_uuid(),
  familia_id uuid not null references public.familias(id) on delete cascade,
  usuario_id uuid not null unique references auth.users(id) on delete cascade,
  tipo text not null check (tipo in ('adulto', 'nino')),
  nombre text not null check (char_length(nombre) between 1 and 40),
  creado_en timestamptz not null default now()
);

create index miembros_familia_idx on public.miembros (familia_id);

-- Libro mayor: solo se agregan filas. Un error se corrige con un movimiento de ajuste.
create table public.movimientos (
  id uuid primary key default gen_random_uuid(),
  familia_id uuid not null references public.familias(id) on delete cascade,
  miembro_id uuid not null references public.miembros(id) on delete cascade,
  tipo text not null check (tipo in ('recompensa', 'ajuste', 'emision', 'canje')),
  monedas int not null,
  xp int not null default 0 check (xp >= 0),
  asignacion_id uuid,
  motivo text not null check (char_length(motivo) between 1 and 200),
  autorizado_por uuid references public.miembros(id),
  creado_en timestamptz not null default now()
);

-- Una sola recompensa por asignación: evita pagar dos veces.
create unique index una_recompensa_por_asignacion
  on public.movimientos (asignacion_id)
  where tipo = 'recompensa';

create index movimientos_miembro_idx on public.movimientos (miembro_id);

-- ---------------------------------------------------------------
-- Funciones auxiliares
-- ---------------------------------------------------------------

-- Familias del usuario que hace la consulta.
create or replace function public.mis_familias()
returns setof uuid
language sql stable security definer set search_path = public
as $$
  select familia_id from public.miembros where usuario_id = auth.uid();
$$;

-- Verdadero si el usuario es adulto de esa familia.
create or replace function public.soy_adulto_de(fam uuid)
returns boolean
language sql stable security definer set search_path = public
as $$
  select exists (
    select 1 from public.miembros
    where usuario_id = auth.uid() and familia_id = fam and tipo = 'adulto'
  );
$$;

-- Id del miembro que es el usuario actual en esa familia (o nulo).
create or replace function public.mi_miembro_en(fam uuid)
returns uuid
language sql stable security definer set search_path = public
as $$
  select id from public.miembros where usuario_id = auth.uid() and familia_id = fam;
$$;

-- Crea una familia y deja al usuario actual como primer adulto.
create or replace function public.crear_familia(nombre_familia text, nombre_adulto text)
returns uuid
language plpgsql security definer set search_path = public
as $$
declare
  nueva uuid;
begin
  if auth.uid() is null then
    raise exception 'no_autenticado';
  end if;
  if exists (select 1 from public.miembros where usuario_id = auth.uid()) then
    raise exception 'ya_pertenece_a_una_familia';
  end if;

  insert into public.familias (nombre) values (nombre_familia) returning id into nueva;
  insert into public.miembros (familia_id, usuario_id, tipo, nombre)
    values (nueva, auth.uid(), 'adulto', nombre_adulto);
  return nueva;
end;
$$;

-- Ninguna función auxiliar es llamable por usuarios anónimos.
revoke all on function public.mis_familias() from public, anon;
revoke all on function public.soy_adulto_de(uuid) from public, anon;
revoke all on function public.mi_miembro_en(uuid) from public, anon;
revoke all on function public.crear_familia(text, text) from public, anon;
grant execute on function public.mis_familias() to authenticated;
grant execute on function public.soy_adulto_de(uuid) to authenticated;
grant execute on function public.mi_miembro_en(uuid) to authenticated;
grant execute on function public.crear_familia(text, text) to authenticated;

-- ---------------------------------------------------------------
-- Seguridad a nivel de fila
-- ---------------------------------------------------------------

alter table public.familias enable row level security;
alter table public.miembros enable row level security;
alter table public.movimientos enable row level security;

-- Familias: cada integrante ve solo su familia. No hay alta ni baja directa;
-- se crean con crear_familia().
create policy familias_ver_la_propia
  on public.familias for select to authenticated
  using (id in (select public.mis_familias()));

-- Miembros: cada integrante ve a los de su familia.
-- Solo los adultos pueden agregar, cambiar o quitar miembros.
create policy miembros_ver_de_mi_familia
  on public.miembros for select to authenticated
  using (familia_id in (select public.mis_familias()));

create policy miembros_gestion_solo_adultos
  on public.miembros for all to authenticated
  using (public.soy_adulto_de(familia_id))
  with check (public.soy_adulto_de(familia_id));

-- Movimientos: los adultos ven todos los de su familia.
-- Un niño ve solo los suyos. Nunca los de un adulto.
create policy movimientos_ver_segun_rol
  on public.movimientos for select to authenticated
  using (
    public.soy_adulto_de(familia_id)
    or miembro_id = public.mi_miembro_en(familia_id)
  );

-- Movimientos: no hay políticas de escritura para usuarios.
-- Solo se escriben con funciones de base de datos que validan la operación.

-- ---------------------------------------------------------------
-- Libro mayor de solo escritura
-- ---------------------------------------------------------------

revoke insert, update, delete, truncate on public.movimientos from public, anon, authenticated;

-- Ninguna escritura directa sobre familias o miembros desde el navegador,
-- salvo las que permiten las políticas de arriba.
revoke update, delete on public.familias from anon, authenticated;
