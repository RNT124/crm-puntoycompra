-- Punto y Compra: tabla de configuración compartida (metas del mes, mensajes editables, etc.)
create table if not exists public.config (
  clave text primary key,
  valor text,
  actualizado_en timestamptz not null default now()
);
