-- Pa Picar: costo unitario opcional para artículos del almacén.
-- No asignamos precios imaginarios a artículos existentes; NULL significa pendiente.
ALTER TABLE public.almacen_articulos
  ADD COLUMN IF NOT EXISTS precio_unitario NUMERIC(12,2);
ALTER TABLE public.almacen_articulos
  ADD CONSTRAINT almacen_articulos_precio_unitario_valido
  CHECK (precio_unitario IS NULL OR
        (precio_unitario >= 0 AND precio_unitario <= 99999999.99));
