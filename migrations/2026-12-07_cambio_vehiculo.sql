-- Cambio de vehículo en cargas de combustible (los carros son de cada VM)
alter table public.expense_items add column if not exists vehicle_change text check (vehicle_change in ('temporal','definitivo','regreso')), add column if not exists vehicle_note text;
