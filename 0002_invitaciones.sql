-- 0002_invitaciones.sql
-- Códigos de invitación para que un adulto se una a una familia.
-- Borrador sin probar. Debe pasar las pruebas de privacidad antes de aceptarse.
-- Los niños no se crean aquí: los crea un adulto desde una función del servidor.

-- ---------------------------------------------------------------
-- Tablas
-- ---------------------------------------------------------------

-- Solo se guarda el hash del código. El código se muestra una sola vez.
create table public.invitaciones (
  id uuid primary key default gen_random_uuid(),
  familia_id uuid not null references public.familias(id) on delete cascade,
  codigo_hash text not null unique,
  creada_por uuid not null references public.miembros(id) on delete cascade,
  vence_en timestamptz not null,
  usada_por uuid references auth.users(id) on delete set null,
  usada_en timestamptz,
  creada_en timestamptz not null default now()
);

-- Registro de intentos para limitar la adivinación de códigos.
create table public.intentos_codigo (
  id bigserial primary key,
  usuario_id uuid not null references auth.users(id) on delete cascade,
  creado_en timestamptz not null default now()
);

create index intentos_codigo_usuario_idx on public.intentos_codigo (usuario_id, creado_en);

-- ---------------------------------------------------------------
-- Seguridad a nivel de fila y permisos
-- ---------------------------------------------------------------

alter table public.invitaciones enable row level security;
alter table public.intentos_codigo enable row level security;

-- Los adultos ven las invitaciones de su familia. Nadie escribe directamente.
create policy invitaciones_ver_adultos
  on public.invitaciones for select to authenticated
  using (public.soy_adulto_de(familia_id));

revoke all on public.invitaciones from anon;
revoke insert, update, delete on public.invitaciones from authenticated;

-- Los intentos no se leen ni se escriben desde el navegador: solo desde funciones.
revoke all on public.intentos_codigo from public, anon, authenticated;

-- ---------------------------------------------------------------
-- Funciones
-- ---------------------------------------------------------------

-- Crea un código de invitación de 12 caracteres, válido 24 horas.
-- Solo lo puede pedir un adulto de la familia. Devuelve el código una sola vez.
create or replace function public.crear_invitacion(familia uuid)
returns text
language plpgsql security definer set search_path = public, extensions
as $$
declare
  codigo text;
  quien uuid;
begin
  if not public.soy_adulto_de(familia) then
    raise exception 'solo_adultos';
  end if;

  select id into quien from public.miembros
  where usuario_id = auth.uid() and familia_id = familia;

  codigo := upper(encode(gen_random_bytes(6), 'hex'));

  insert into public.invitaciones (familia_id, codigo_hash, creada_por, vence_en)
  values (
    familia,
    encode(digest(codigo, 'sha256'), 'hex'),
    quien,
    now() + interval '24 hours'
  );

  return codigo;
end;
$$;

-- Une al usuario actual a la familia de la invitación, como adulto.
-- Límite: 5 intentos cada 15 minutos por usuario.
-- Un código incorrecto devuelve nulo y NO lanza error. Eso es intencional:
-- si lanzara error, el intento se deshacería y no contaría para el límite.
create or replace function public.unirse_con_invitacion(codigo text, nombre_adulto text)
returns uuid
language plpgsql security definer set search_path = public, extensions
as $$
declare
  inv record;
  intentos int;
begin
  if auth.uid() is null then
    raise exception 'no_autenticado';
  end if;

  if exists (select 1 from public.miembros where usuario_id = auth.uid()) then
    raise exception 'ya_pertenece_a_una_familia';
  end if;

  select count(*) into intentos
  from public.intentos_codigo
  where usuario_id = auth.uid() and creado_en > now() - interval '15 minutes';

  if intentos >= 5 then
    raise exception 'demasiados_intentos';
  end if;

  insert into public.intentos_codigo (usuario_id) values (auth.uid());

  select * into inv
  from public.invitaciones
  where codigo_hash = encode(digest(upper(trim(codigo)), 'sha256'), 'hex')
  for update;

  if not found or inv.usada_en is not null or inv.vence_en < now() then
    return null;
  end if;

  insert into public.miembros (familia_id, usuario_id, tipo, nombre)
  values (inv.familia_id, auth.uid(), 'adulto', nombre_adulto);

  update public.invitaciones
  set usada_por = auth.uid(), usada_en = now()
  where id = inv.id;

  return inv.familia_id;
end;
$$;

-- Permisos: solo usuarios identificados.
revoke all on function public.crear_invitacion(uuid) from public, anon;
revoke all on function public.unirse_con_invitacion(text, text) from public, anon;
grant execute on function public.crear_invitacion(uuid) to authenticated;
grant execute on function public.unirse_con_invitacion(text, text) to authenticated;
