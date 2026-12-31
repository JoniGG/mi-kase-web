-- =========================================================================
-- Mi Kase — Diagnóstico Piloto y Plantilla de Seguridad RLS para Producción
-- Proyecto Supabase: mi-kase-core
-- =========================================================================

-- 1) DIAGNÓSTICO RÁPIDO (ejecutar para verificar estado de tablas y columnas)
SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
  AND table_name IN ('hubs', 'comercios', 'productos', 'riders', 'pedidos', 'pedido_items', 'rider_ubicaciones')
ORDER BY table_name;

SELECT id, nombre, usuario_login, vehiculo, placa, activo FROM public.riders ORDER BY nombre;
SELECT id, name, public FROM storage.buckets WHERE id = 'precintos';

-- Verificar si pedidos tiene la columna foto_precinto_url (para verificación B2B con gemini-decision-2)
SELECT column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'public'
  AND table_name = 'pedidos'
  AND column_name IN ('foto_precinto_url', 'aceptado_at', 'listo_at', 'en_ruta_at', 'entregado_at');

-- Si faltara foto_precinto_url o marcas SLA, agrega de forma segura:
ALTER TABLE public.pedidos ADD COLUMN IF NOT EXISTS foto_precinto_url text;
ALTER TABLE public.pedidos ADD COLUMN IF NOT EXISTS aceptado_at timestamptz;
ALTER TABLE public.pedidos ADD COLUMN IF NOT EXISTS listo_at timestamptz;
ALTER TABLE public.pedidos ADD COLUMN IF NOT EXISTS en_ruta_at timestamptz;
ALTER TABLE public.pedidos ADD COLUMN IF NOT EXISTS entregado_at timestamptz;
NOTIFY pgrst, 'reload schema';

-- =========================================================================
-- 2) PLANTILLA DE SEGURIDAD PARA PRODUCCIÓN (NO ejecutar hasta migrar apps
--    a Supabase Auth / Edge Function o RPC login seguro)
-- =========================================================================
/*
-- Ejemplo de reactivación de RLS una vez que admin, comercio y rider usen JWT:
ALTER TABLE public.hubs ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.comercios ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.productos ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.riders ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.pedidos ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.pedido_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.rider_ubicaciones ENABLE ROW LEVEL SECURITY;

-- Lectura pública solo del catálogo activo (para clientes):
CREATE POLICY "public_read_hubs" ON public.hubs FOR SELECT USING (activo = true);
CREATE POLICY "public_read_comercios" ON public.comercios FOR SELECT USING (activo = true);
CREATE POLICY "public_read_productos" ON public.productos FOR SELECT USING (disponible = true);

-- Creación de pedidos permitida para clientes (restringir campos sensibles via RPC en prod):
CREATE POLICY "public_insert_pedidos" ON public.pedidos FOR INSERT WITH CHECK (true);
CREATE POLICY "public_insert_pedido_items" ON public.pedido_items FOR INSERT WITH CHECK (true);

-- Restringir lectura/edición de riders y ubicaciones solo a usuarios autenticados:
CREATE POLICY "auth_manage_riders" ON public.riders FOR ALL TO authenticated USING (true) WITH CHECK (true);
CREATE POLICY "auth_manage_gps" ON public.rider_ubicaciones FOR ALL TO authenticated USING (true) WITH CHECK (true);
*/
