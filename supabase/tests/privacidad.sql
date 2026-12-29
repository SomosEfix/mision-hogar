-- PRUEBAS DE PRIVACIDAD
-- Se ejecutan en una base temporal dentro de GitHub (ver .github/workflows/privacidad.yml).
-- Crean sus propias cuentas de prueba con identificadores ficticios.
-- Si una sola prueba falla, el script termina con error y el cambio queda rechazado.

-- Cuentas de prueba (ficticias)
insert into auth.users (id, aud, role, email) values
  ('00000000-0000-0000-0000-00000000000a', 'authenticated', 'authenticated', 'prueba.adulto.a@ejemplo.com'),
  ('00000000-0000-0000-0000-00000000000b', 'authenticated', 'authenticated', 'prueba.adulto.b@ejemplo.com'),
  ('00000000-0000-0000-0000-00000000000c', 'authenticated', 'authenticated', 'prueba.nino.a@ejemplo.com')
on conflict (id) do nothing;

-- Funciones para cambiar de identidad durante la prueba
create or replace function pg_temp.como(usuario uuid) returns void language plpgsql as $$
begin
  perform set_config('request.jwt.claims', json_build_object('sub', usuario, 'role', 'authenticated')::text, true);
  perform set_config('request.jwt.claim.sub', usuario::text, true);
  set local role authenticated;
end $$;

create or replace function pg_temp.como_anonimo() returns void language plpgsql as $$
begin
  perform set_config('request.jwt.claims', '', true);
  perform set_config('request.jwt.claim.sub', '', true);
  set local role anon;
end $$;

create or replace function pg_temp.fin() returns void language plpgsql as $$
begin
  reset role;
  perform set_config('request.jwt.claims', '', true);
  perform set_config('request.jwt.claim.sub', '', true);
end $$;

drop table if exists resultados;
create temp table resultados (prueba text, cumple boolean);

do $$
declare
  adultoA uuid := '00000000-0000-0000-0000-00000000000a';
  adultoB uuid := '00000000-0000-0000-0000-00000000000b';
  ninoA   uuid := '00000000-0000-0000-0000-00000000000c';
  famA uuid; famB uuid; minAdA uuid; minNinoA uuid; minAdB uuid;
  n int;
  bloqueado boolean;
begin
  -- Datos de prueba, creados como administrador
  insert into familias (nombre) values ('PRUEBA A') returning id into famA;
  insert into familias (nombre) values ('PRUEBA B') returning id into famB;
  insert into miembros (familia_id, usuario_id, tipo, nombre) values (famA, adultoA, 'adulto', 'Adulto A') returning id into minAdA;
  insert into miembros (familia_id, usuario_id, tipo, nombre) values (famA, ninoA, 'nino', 'Nino A') returning id into minNinoA;
  insert into miembros (familia_id, usuario_id, tipo, nombre) values (famB, adultoB, 'adulto', 'Adulto B') returning id into minAdB;
  insert into movimientos (familia_id, miembro_id, tipo, monedas, motivo, autorizado_por) values (famA, minAdA, 'emision', 100, 'prueba adulto', null);
  insert into movimientos (familia_id, miembro_id, tipo, monedas, motivo) values (famA, minNinoA, 'ajuste', 5, 'prueba nino');
  insert into invitaciones (familia_id, codigo_hash, creada_por, vence_en) values (famA, 'hash-de-prueba', minAdA, now() + interval '1 day');

  -- 1. Adulto de otra familia no ve movimientos de la familia A
  perform pg_temp.como(adultoB);
  select count(*) into n from movimientos where familia_id = famA;
  perform pg_temp.fin();
  insert into resultados values ('Adulto de otra familia no ve movimientos', n = 0);

  -- 2. Adulto de otra familia no ve la familia A
  perform pg_temp.como(adultoB);
  select count(*) into n from familias where id = famA;
  perform pg_temp.fin();
  insert into resultados values ('Adulto de otra familia no ve la familia', n = 0);

  -- 3. Adulto de otra familia no ve miembros de la familia A
  perform pg_temp.como(adultoB);
  select count(*) into n from miembros where familia_id = famA;
  perform pg_temp.fin();
  insert into resultados values ('Adulto de otra familia no ve miembros', n = 0);

  -- 4. Adulto A no ve la familia B
  perform pg_temp.como(adultoA);
  select count(*) into n from familias where id = famB;
  perform pg_temp.fin();
  insert into resultados values ('Adulto A no ve la familia B', n = 0);

  -- 5. Nino A ve sus propios movimientos (control positivo)
  perform pg_temp.como(ninoA);
  select count(*) into n from movimientos where miembro_id = minNinoA;
  perform pg_temp.fin();
  insert into resultados values ('Nino A ve sus propios movimientos', n = 1);

  -- 6. Nino A no ve movimientos del adulto A
  perform pg_temp.como(ninoA);
  select count(*) into n from movimientos where miembro_id = minAdA;
  perform pg_temp.fin();
  insert into resultados values ('Nino A no ve movimientos del adulto', n = 0);

  -- 7. Nino A ve los miembros de su familia (control positivo)
  perform pg_temp.como(ninoA);
  select count(*) into n from miembros where familia_id = famA;
  perform pg_temp.fin();
  insert into resultados values ('Nino A ve los miembros de su familia', n = 2);

  -- 8. Nino A no puede cambiarse a adulto
  perform pg_temp.como(ninoA);
  update miembros set tipo = 'adulto' where usuario_id = ninoA;
  get diagnostics n = row_count;
  perform pg_temp.fin();
  insert into resultados values ('Nino A no puede cambiar su tipo a adulto', n = 0);

  -- 9. Nino A no ve invitaciones
  perform pg_temp.como(ninoA);
  select count(*) into n from invitaciones where familia_id = famA;
  perform pg_temp.fin();
  insert into resultados values ('Nino A no ve invitaciones', n = 0);

  -- 10. Adulto A ve las invitaciones de su familia (control positivo)
  perform pg_temp.como(adultoA);
  select count(*) into n from invitaciones where familia_id = famA;
  perform pg_temp.fin();
  insert into resultados values ('Adulto A ve las invitaciones de su familia', n = 1);

  -- 11. Nino A no puede registrar movimientos
  perform pg_temp.como(ninoA);
  bloqueado := false;
  begin
    insert into movimientos (familia_id, miembro_id, tipo, monedas, motivo) values (famA, minNinoA, 'ajuste', 999, 'intento del nino');
  exception when others then
    bloqueado := true;
  end;
  perform pg_temp.fin();
  insert into resultados values ('Nino A no puede registrar movimientos', bloqueado);

  -- 12. Adulto A no puede modificar movimientos
  perform pg_temp.como(adultoA);
  bloqueado := false;
  begin
    update movimientos set monedas = 0 where familia_id = famA;
  exception when others then
    bloqueado := true;
  end;
  perform pg_temp.fin();
  insert into resultados values ('Adulto A no puede modificar movimientos', bloqueado);

  -- 13. Adulto A no puede borrar movimientos
  perform pg_temp.como(adultoA);
  bloqueado := false;
  begin
    delete from movimientos where familia_id = famA;
  exception when others then
    bloqueado := true;
  end;
  perform pg_temp.fin();
  insert into resultados values ('Adulto A no puede borrar movimientos', bloqueado);

  -- 14. Adulto A no puede crear invitaciones directamente
  perform pg_temp.como(adultoA);
  bloqueado := false;
  begin
    insert into invitaciones (familia_id, codigo_hash, creada_por, vence_en) values (famA, 'intento', minAdA, now() + interval '1 day');
  exception when others then
    bloqueado := true;
  end;
  perform pg_temp.fin();
  insert into resultados values ('Adulto A no puede crear invitaciones directamente', bloqueado);

  -- 15. Usuario anónimo no ve familias
  bloqueado := false;
  begin
    perform pg_temp.como_anonimo();
    select count(*) into n from familias;
    bloqueado := (n = 0);
  exception when others then
    bloqueado := true;
  end;
  perform pg_temp.fin();
  insert into resultados values ('Usuario anonimo no ve familias', bloqueado);
end $$;

-- Resultado: la tabla muestra cada prueba. Si una falla, el script se detiene con error.
select prueba, cumple from resultados order by prueba;

do $$
begin
  if exists (select 1 from resultados where not cumple) then
    raise exception 'Alguna prueba de privacidad falló. El cambio no se acepta.';
  end if;
end $$;
