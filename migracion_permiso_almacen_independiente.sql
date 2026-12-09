-- Nuevo permiso de acceso independiente para Almacén.
-- No modifica inventario, pedidos, ventas ni registros de acceso.
ALTER TABLE public.usuarios
    ADD COLUMN IF NOT EXISTS permiso_almacen BOOLEAN NOT NULL DEFAULT FALSE;

-- Mantener el acceso de los administradores que ya podían utilizar Almacén.
UPDATE public.usuarios
SET permiso_almacen=TRUE
WHERE rol='administrador'
  AND permiso_administracion=TRUE
  AND permiso_almacen=FALSE;
