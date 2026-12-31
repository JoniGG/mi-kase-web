-- =========================================================================
-- Mi Kase — Fidelidad ("Puntos Kase") y Log de Notificaciones WhatsApp
-- Proyecto Supabase: mi-kase-core
--
-- NOTA: Este script es OPCIONAL para persistencia futura (Día 2+).
-- En Día 1 (piloto), tanto index.html como admin.html y las apps Android
-- calculan Puntos Kase directamente desde public.pedidos (estado='entregado',
-- 10 puntos por pedido entregado, 100 puntos = 1 delivery gratis de S/ 3.00).
-- =========================================================================

-- 1) Ledger de movimientos de Puntos Kase (acumulación, canjes y ajustes)
CREATE TABLE IF NOT EXISTS public.fidelidad_movimientos (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  cliente_telefono text NOT NULL,              -- Normalizado en formato 519XXXXXXXX
  pedido_id uuid NULL REFERENCES public.pedidos(id) ON DELETE SET NULL,
  tipo text NOT NULL CHECK (tipo IN ('ganado', 'canjeado', 'bono', 'ajuste')),
  puntos integer NOT NULL,                     -- Positivo para ganar/bono, negativo para canje
  descripcion text NOT NULL DEFAULT '',        -- Ej. 'Pedido #MK-104 entregado (+10 pts)'
  creado_por text NOT NULL DEFAULT 'sistema',  -- 'sistema', 'admin', 'cliente'
  creado_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_fidelidad_tel_fecha
  ON public.fidelidad_movimientos (cliente_telefono, creado_at DESC);

CREATE INDEX IF NOT EXISTS idx_fidelidad_pedido
  ON public.fidelidad_movimientos (pedido_id)
  WHERE pedido_id IS NOT NULL;

COMMENT ON TABLE public.fidelidad_movimientos IS
  'Historial de puntos del programa Puntos Kase. Regla piloto: 10 pts por pedido entregado; 100 pts = 1 delivery gratis (S/ 3.00).';

-- 2) Historial de notificaciones WhatsApp enviadas desde Torre de Control / Apps
CREATE TABLE IF NOT EXISTS public.notificaciones_whatsapp (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  pedido_id uuid NULL REFERENCES public.pedidos(id) ON DELETE SET NULL,
  cliente_telefono text NOT NULL,              -- Normalizado en formato 519XXXXXXXX
  plantilla text NOT NULL CHECK (
    plantilla IN ('confirmado', 'en_camino', 'entregado_puntos', 'aviso_demora', 'puntos_recompra', 'otro')
  ),
  canal_origen text NOT NULL DEFAULT 'admin_web' CHECK (
    canal_origen IN ('admin_web', 'app_comercio', 'app_rider', 'edge_function')
  ),
  mensaje text NOT NULL,
  estado text NOT NULL DEFAULT 'abierto_wa' CHECK (
    estado IN ('abierto_wa', 'enviado', 'fallido')
  ),
  creado_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_notif_wa_pedido_fecha
  ON public.notificaciones_whatsapp (pedido_id, creado_at DESC);

CREATE INDEX IF NOT EXISTS idx_notif_wa_tel_fecha
  ON public.notificaciones_whatsapp (cliente_telefono, creado_at DESC);

COMMENT ON TABLE public.notificaciones_whatsapp IS
  'Registro de plantillas WhatsApp enviadas a vecinos desde Mi Kase (wa.me en piloto o WhatsApp Business API en producción).';

-- 3) Vista rápida de saldo (cuando se active el ledger en producción)
CREATE OR REPLACE VIEW public.v_puntos_kase_saldos AS
SELECT
  cliente_telefono,
  COALESCE(SUM(puntos), 0) AS saldo_puntos,
  COALESCE(SUM(CASE WHEN tipo = 'ganado' THEN puntos ELSE 0 END), 0) AS total_ganados,
  COALESCE(SUM(CASE WHEN tipo = 'canjeado' THEN ABS(puntos) ELSE 0 END), 0) AS total_canjeados,
  CASE
    WHEN COALESCE(SUM(puntos), 0) >= 100 THEN 'Oro Kase'
    WHEN COALESCE(SUM(puntos), 0) >= 50  THEN 'Plata'
    ELSE 'Bronce'
  END AS nivel,
  MAX(creado_at) AS ultimo_movimiento_at
FROM public.fidelidad_movimientos
GROUP BY cliente_telefono;

-- =========================================================================
-- 4) PLANTILLA DE SEGURIDAD RLS PARA PRODUCCIÓN (NO ejecutar hasta migrar
--    admin/apps a Supabase Auth o Edge Functions con service_role)
-- =========================================================================
/*
ALTER TABLE public.fidelidad_movimientos ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.notificaciones_whatsapp ENABLE ROW LEVEL SECURITY;

-- Solo usuarios autenticados / operador pueden consultar o registrar movimientos:
CREATE POLICY "auth_read_fidelidad" ON public.fidelidad_movimientos
  FOR SELECT TO authenticated USING (true);
CREATE POLICY "auth_write_fidelidad" ON public.fidelidad_movimientos
  FOR INSERT TO authenticated WITH CHECK (true);

CREATE POLICY "auth_manage_notif_wa" ON public.notificaciones_whatsapp
  FOR ALL TO authenticated USING (true) WITH CHECK (true);

NOTIFY pgrst, 'reload schema';
*/
