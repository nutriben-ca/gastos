-- Foto del tablero (odómetro) por carga de combustible.
-- Ejecutar en Supabase antes de publicar el index.html con este cambio.
alter table public.expense_items add column if not exists odometer_image_url text;

-- Lectura obtenida por OCR de la foto del tablero (para comparar con lo digitado).
alter table public.expense_items add column if not exists odometer_ocr numeric;
