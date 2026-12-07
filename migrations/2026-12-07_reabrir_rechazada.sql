-- El dueño puede reabrir su liquidación RECHAZADA (solo hacia borrador) para corregirla y reenviarla.
-- Al reabrir se limpian las aprobaciones anteriores; al reenviar se limpian los comentarios del rechazo.
do $$
declare src text;
begin
  select pg_get_functiondef('public.guard_report_write'::regproc) into src;
  src := replace(src,
    $a$    if old.status <> 'borrador' then raise exception 'la liquidación ya fue enviada y no se puede modificar'; end if;
    if new.status not in ('borrador','enviado') then raise exception 'estado no permitido'; end if;$a$,
    $b$    if old.status not in ('borrador','rechazado') then raise exception 'la liquidación ya fue enviada y no se puede modificar'; end if;
    if old.status = 'rechazado' and new.status <> 'borrador' then raise exception 'para corregir una liquidación rechazada, primero se reabre como borrador'; end if;
    if new.status not in ('borrador','enviado') then raise exception 'estado no permitido'; end if;$b$);
  src := replace(src,
    $a$    if new.status = 'enviado' then new.submitted_at := now(); end if;
    return new;
  end if;

  select role into owner_role$a$,
    $b$    if old.status = 'rechazado' then
      new.district_manager_id := null; new.district_approved_at := null;
      new.general_manager_id := null;  new.general_approved_at := null;
    end if;
    if new.status = 'enviado' then new.submitted_at := now(); new.district_comments := null; new.general_comments := null; end if;
    return new;
  end if;

  select role into owner_role$b$);
  if src not like '%old.status = ''rechazado'' and new.status <> ''borrador''%' or src not like '%new.district_comments := null; new.general_comments := null; end if;%' then
    raise exception 'no se pudo aplicar el cambio: la función no tiene el texto esperado';
  end if;
  execute src;
end $$;
