-- Punto y Compra: historial de movimientos de stock (lo anota la base automáticamente)
create table if not exists public.stock_movimientos (
  id bigint generated always as identity primary key,
  prenda_id uuid,
  codigo text,
  nombre text,
  antes integer,
  despues integer,
  cambio integer,
  motivo text,
  creado_en timestamptz not null default now()
);
alter table public.stock_movimientos disable row level security;
alter table public.prendas add column if not exists stock_motivo text;

create or replace function public.pyc_log_stock() returns trigger language plpgsql as $$
begin
  if tg_op = 'INSERT' then
    if coalesce(new.stock,0) <> 0 then
      insert into public.stock_movimientos(prenda_id,codigo,nombre,antes,despues,cambio,motivo)
      values (new.id, new.codigo_interno, new.nombre, 0, new.stock, new.stock, coalesce(new.stock_motivo,'Producto nuevo'));
    end if;
  elsif new.stock is distinct from old.stock then
    insert into public.stock_movimientos(prenda_id,codigo,nombre,antes,despues,cambio,motivo)
    values (new.id, new.codigo_interno, new.nombre, old.stock, new.stock,
            coalesce(new.stock,0) - coalesce(old.stock,0), coalesce(new.stock_motivo,'Sin detalle'));
  end if;
  new.stock_motivo := null;
  return new;
end $$;

drop trigger if exists trg_pyc_log_stock on public.prendas;
create trigger trg_pyc_log_stock before insert or update on public.prendas
for each row execute function public.pyc_log_stock();
