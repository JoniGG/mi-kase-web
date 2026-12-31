// Supabase Edge Function: gemini-proxy
// Despliegue:
//   1. supabase secrets set GEMINI_API_KEY=TU_CLAVE_DE_AI_STUDIO
//   2. npx supabase functions deploy gemini-proxy --no-verify-jwt --project-ref tgasyubbehmktyhekbpj
//
// Luego pega la URL resultante en el botón "IA Gemini" / "Config IA" de admin.html e index.html:
//   https://tgasyubbehmktyhekbpj.supabase.co/functions/v1/gemini-proxy

const GEMINI_API_KEY = Deno.env.get("GEMINI_API_KEY") ?? "";
const ALLOWED_ORIGINS = [
  "https://jonigg.github.io",
  "http://localhost:5500",
  "http://127.0.0.1:5500",
];

const ALLOWED_PATHS = new Set([
  "v1/interactions",
  "v1beta/decisions",
]);

function buildCorsHeaders(origin: string) {
  const allowOrigin = ALLOWED_ORIGINS.includes(origin) ? origin : ALLOWED_ORIGINS[0];
  return {
    "Access-Control-Allow-Origin": allowOrigin,
    "Access-Control-Allow-Headers": "content-type, authorization, apikey",
    "Access-Control-Allow-Methods": "POST, OPTIONS",
    "Vary": "Origin",
  };
}

Deno.serve(async (req) => {
  const origin = req.headers.get("origin") ?? "";
  const corsHeaders = buildCorsHeaders(origin);

  if (req.method === "OPTIONS") {
    return new Response(null, { status: 204, headers: corsHeaders });
  }

  if (req.method !== "POST") {
    return new Response(JSON.stringify({ error: "Solo se permite POST" }), {
      status: 405,
      headers: { ...corsHeaders, "Content-Type": "application/json" },
    });
  }

  if (!GEMINI_API_KEY) {
    return new Response(JSON.stringify({ error: "Falta configurar GEMINI_API_KEY en Supabase secrets" }), {
      status: 500,
      headers: { ...corsHeaders, "Content-Type": "application/json" },
    });
  }

  const url = new URL(req.url);
  const subPath = url.pathname.replace(/^.*\/gemini-proxy\/?/, "").replace(/^\/+/, "");
  if (!ALLOWED_PATHS.has(subPath)) {
    return new Response(JSON.stringify({ error: `Ruta no permitida: ${subPath}` }), {
      status: 403,
      headers: { ...corsHeaders, "Content-Type": "application/json" },
    });
  }

  const body = await req.text();
  let upstream: Response;
  try {
    upstream = await fetch(`https://generativelanguage.googleapis.com/${subPath}`, {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        "x-goog-api-key": GEMINI_API_KEY,
      },
      body,
    });
  } catch (err) {
    const detail = err instanceof Error ? err.message : String(err);
    return new Response(
      JSON.stringify({ error: "Error de red al conectar con Gemini API", detail }),
      {
        status: 502,
        headers: { ...corsHeaders, "Content-Type": "application/json" },
      },
    );
  }

  const respText = await upstream.text();
  return new Response(respText, {
    status: upstream.status,
    headers: { ...corsHeaders, "Content-Type": "application/json" },
  });
});
