-- Punto y Compra: hora del aviso de la boleta Shalom (24 h después pasa a Entregado)
alter table public.pedidos
  add column if not exists shalom_avisado_en timestamptz;
