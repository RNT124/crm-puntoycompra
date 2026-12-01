-- Punto y Compra: documento DNI/CE y "¿Quién recibe el pedido?"
alter table public.clientes
  add column if not exists tipo_doc text default 'DNI',
  add column if not exists recibe_mismo boolean default true,
  add column if not exists recibe_nombre text,
  add column if not exists recibe_tipo_doc text,
  add column if not exists recibe_doc text,
  add column if not exists recibe_tel text;
alter table public.pedidos
  add column if not exists recibe_nombre text,
  add column if not exists recibe_tipo_doc text,
  add column if not exists recibe_doc text,
  add column if not exists recibe_tel text;
