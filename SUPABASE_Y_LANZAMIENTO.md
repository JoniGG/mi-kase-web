# Mi Kase — Guía SQL Supabase, Proxy Gemini API y Checklist de Lanzamiento (2027)

## 1. Solución inmediata: Error HTTP 401 / RLS (`42501`) en `riders` (y verificación del piloto)

Si `admin.html` muestra *"Error HTTP 401 / 42501: new row violates row-level security policy for table 'riders'"* al crear al repartidor `arnold` (PIN `1234`), ejecuta esto en **Supabase → SQL Editor**:

```sql
-- Desbloqueo rápido para marcha blanca (SOLO PILOTO)
ALTER TABLE public.riders DISABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.riders TO anon, authenticated;

-- Asegura acceso también en tablas de catálogo y pedidos durante el piloto
ALTER TABLE public.productos DISABLE ROW LEVEL SECURITY;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.productos TO anon, authenticated;

NOTIFY pgrst, 'reload schema';
```

Después de ejecutarlo:
1. Recarga `admin.html` → pestaña **Usuarios**.
2. Crea la cuenta `arnold` / PIN `1234` (Mototaxi).
3. Inicia sesión en **Mi Kase Rider** (`com.mikase.rider`) en el Xiaomi POCO M5s.
4. Prueba 1 minuto con pantalla apagada (GPS en segundo plano hacia `rider_ubicaciones`) y sube una foto de prueba en el bucket `precintos`.

> **Importante antes de producción:** Reactiva RLS en todas las tablas (`hubs`, `comercios`, `productos`, `riders`, `pedidos`, `pedido_items`, `rider_ubicaciones`) y mueve el login por PIN a **Supabase Auth** o una función RPC `SECURITY DEFINER`.

---

## 2. Funciones Gemini API integradas en `mi-kase-web`

| Archivo | Función | Modelo / Endpoint | Uso |
|---|---|---|---|
| `admin.html` | **Escáner IA de Pizarras y Listas** | `gemini-helium` (`POST /v1/interactions`, JSON Schema) | Foto de pizarra o texto de WhatsApp del puesto → extracción y carga masiva a `productos` |
| `admin.html` | **Verificador IA de Precinto B2B** | `gemini-decision-2` (`POST /v1beta/decisions`) | Evalúa `foto_precinto_url` (`precinto_visible`, `bolsa_cerrada`) antes de despachar |
| `index.html` | **Lista rápida por voz o texto** | `gemini-helium` (`POST /v1/interactions`) + Web Speech `es-PE` | Cliente dicta/escribe su lista → arma carrito multipuesto automáticamente (con respaldo local sin API key) |

### Configuración segura para producción (GitHub Pages `JoniGG`)
Nunca dejes tu `GEMINI_API_KEY` escrita dentro de `index.html` ni `admin.html` antes de subirlos a GitHub Pages. En su lugar, despliega una **Supabase Edge Function** (`gemini-proxy`) y coloca su URL en el botón **Config IA**.

```ts
// supabase/functions/gemini-proxy/index.ts
// Secrets en Supabase: supabase secrets set GEMINI_API_KEY=tu_clave
const GEMINI_API_KEY = Deno.env.get("GEMINI_API_KEY") ?? "";
const ALLOWED_ORIGIN = "https://jonigg.github.io"; // Ajusta tu dominio de GitHub Pages

Deno.serve(async (req) => {
  const origin = req.headers.get("origin") ?? "";
  const cors = {
    "Access-Control-Allow-Origin": origin === ALLOWED_ORIGIN ? origin : ALLOWED_ORIGIN,
    "Access-Control-Allow-Headers": "content-type",
    "Access-Control-Allow-Methods": "POST, OPTIONS",
  };
  if (req.method === "OPTIONS") return new Response(null, { headers: cors });

  const url = new URL(req.url);
  // Soporta /gemini-proxy/v1/interactions y /gemini-proxy/v1beta/decisions
  const subPath = url.pathname.replace(/^.*\/gemini-proxy\//, "");
  if (!["v1/interactions", "v1beta/decisions"].includes(subPath)) {
    return new Response(JSON.stringify({ error: "Ruta no permitida" }), {
      status: 403,
      headers: { ...cors, "Content-Type": "application/json" },
    });
  }

  const body = await req.text();
  const upstream = await fetch(`https://generativelanguage.googleapis.com/${subPath}`, {
    method: "POST",
    headers: {
      "Content-Type": "application/json",
      "x-goog-api-key": GEMINI_API_KEY,
    },
    body,
  });

  return new Response(await upstream.text(), {
    status: upstream.status,
    headers: { ...cors, "Content-Type": "application/json" },
  });
});
```

---

## 3. Checklist hacia el piloto Q1 2027 (Mercado Los Laureles — VMT)

### Bloque Técnico
- [ ] Ejecutar SQL de `riders` y verificar login de `arnold` en **Mi Kase Rider**.
- [ ] Validar GPS en segundo plano (pantalla bloqueada 1 min) y foto en bucket `precintos`.
- [ ] Cargar productos reales de los 20 puestos usando el **Escáner IA de Pizarras** en `admin.html`.
- [ ] Desplegar `gemini-proxy` en Supabase Edge Functions y configurar la URL antes de publicar en GitHub Pages.
- [ ] Restringir la **Google Maps API Key** por dominio (`github.io`) y SHA-1/paquete Android.
- [ ] Reactivar RLS en Supabase + migrar verificación de PIN antes de abrir al público.
- [ ] Generar y firmar archivos `.aab` de `MiKase`, `MiKaseComercio` y `MiKaseRider` para Google Play Console.

### Bloque Operativo y Legal (Lima Sur)
- [ ] RUC 10 — Nuevo RUS Categoría 1 (S/ 20/mes, ingresos propios < S/ 5,000/mes; Split Yape mantiene el monto de productos fuera de la cuenta de Mi Kase).
- [ ] Alquiler mototaxi turno mañana (8:30 a.m.–1:30 p.m.) + SOAT vigente + conductor mayor de 18 años con licencia `B-IIc`.
- [ ] Branding removible (>50% color base original, Resolución Directoral N.° 4848-2006-MTC/15).
- [ ] Compra inicial: 8 jabas numeradas (60×40 cm), 2 cajas térmicas con divisores, 2 chalecos, 1 banner Acopio y 500 volantes QR.
- [ ] Onboarding de 20 puestos (9:30–11:30 a.m.): 30 días *marcha blanca* (S/ 0), luego **Socio Activo** (S/ 15/semana) o **Sin Riesgo** (S/ 1.00/pedido > S/ 20).
