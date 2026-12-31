-- =========================================================================
-- Mi Kase — Extension Opcional Dia 2+: Stock numerico y registro de canjes
-- Proyecto Supabase: mi-kase-core
-- NOTA: No es obligatorio para el piloto (el piloto ya funciona con
-- "disponible = true/false" y canje automatico en checkout).
-- =========================================================================

ALTER TABLE public.productos
  ADD COLUMN IF NOT EXISTS stock_actual integer,
  ADD COLUMN IF NOT EXISTS stock_minimo integer DEFAULT 5;

-- Vista de productos bajo stock minimo (cuando cargues cantidades reales)
CREATE OR REPLACE VIEW public.v_productos_bajo_stock AS
SELECT p.id, c.nombre AS comercio, p.nombre AS producto, p.stock_actual, p.stock_minimo
FROM public.productos p
JOIN public.comercios c ON c.id = p.comercio_id
WHERE p.stock_actual IS NOT NULL
  AND p.stock_actual <= COALESCE(p.stock_minimo, 5)
ORDER BY p.stock_actual ASC;

-- Tabla de canjes confirmados de Puntos Kase (evita doble canje multi-dispositivo)
CREATE TABLE IF NOT EXISTS public.fidelidad_canjes (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  cliente_telefono text NOT NULL,
  pedido_id uuid REFERENCES public.pedidos(id) ON DELETE SET NULL,
  puntos_usados integer NOT NULL DEFAULT 100,
  descuento_soles numeric(6,2) NOT NULL DEFAULT 3.00,
  creado_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_fidelidad_canjes_tel
  ON public.fidelidad_canjes (cliente_telefono, creado_at DESC);

NOTIFY pgrst, 'reload schema';
