# Mi Kase — Ecosistema Hiperlocal de Delivery

*"De tu kase de siempre, directo a tu puerta"*

Piloto en **Mercado "Los Laureles" (ACOMEL)** — Av. 27 de Diciembre N.° 511, Tablada de Lurín, Villa María del Triunfo (Lima Sur, Perú).

## Accesos rápidos (GitHub Pages)
- **[Web Cliente](https://jonigg.github.io/mi-kase-web/)** — Pedido multipuesto, franjas de entrega (9–11 a. m. y 11–1 p. m.), Punto de Acopio, Yape Único (`936-517-736`), Puntos Kase con canje real (`−S/ 3.00`), tarifa transparente por distancia, referidos anti-fraude, calificación 1–5 ★ y rastreo GPS (`?codigo=#MK-XXX`).
- **[Torre de Control (Admin)](https://jonigg.github.io/mi-kase-web/admin.html)** — Alertas SLA con audio opcional, liquidación diaria por puesto y por rider, reposición inteligente de pizarra, auditoría anti-fraude de referidos, plantillas WA (sábado / reseña), hoja de ruta imprimible, CSV e IA Gemini (`gemini-proxy` con reintento 503).
- **[Kit Puestos QR](https://jonigg.github.io/mi-kase-web/onboarding_puestos.html)** — Generador imprimible A4/A5/4-up de carteles QR y checklist de 20 puestos.
- **[Hub Documentos & Simulador](https://jonigg.github.io/mi-kase-web/hub_documentos.html)** — Plan de negocio, diagramas de arquitectura y simulador financiero.
- **[Política de Privacidad](https://jonigg.github.io/mi-kase-web/privacidad.html)** — Documento legal conforme a la Ley N.° 29733 (requerido para Google Play Console).

## Documentos clave
- `REPORTE_FINANCIERO_RENTABILIDAD_2027.md` — Simulación financiera v2.0 (4 escenarios con costos reales completos y break-even).
- `PLAN_DE_NEGOCIO_MI_KASE_2027.md` — Plan maestro 2027 + Addendum v2.0.
- `PLAYBOOK_PILOTO_VMT.md` — Guion operativo día 1.
- `PACK_LEGAL_MI_KASE.md` — Acuerdos ACOMEL, puestos y B2B.

## Aplicaciones Android nativas (Kotlin + Jetpack Compose — Iconos unificados v3)
- **Mi Kase** (`com.mikase.cliente`) — Terracota + bolsa con pin (catálogos reales, Yape Único, canje Puntos Kase, envío por distancia, gestos Atrás, calificación 1–5 ★, referidos anti-fraude).
- **Mi Kase Comercio** (`com.mikase.comercio`) — Obsidiana + toldo ámbar + bolsa (Modo Casero Mayor con voz ES, Stock 1-toque `Disponible/Agotado`, POS mostrador).
- **Mi Kase Rider** (`com.mikase.rider`) — Teal + flecha GPS + bolsa (cola GPS offline 20 pts, caché local de ruta, precinto B2B con foto).

## Scripts Supabase
- `supabase/functions/gemini-proxy/index.ts` — Edge Function proxy (`GEMINI_API_KEY` en Secrets, `Verify JWT` desactivado).
- `supabase/01_piloto_y_seguridad_prod.sql` — Diagnóstico, columnas SLA/precinto y plantilla RLS.
- `supabase/02_fidelidad_y_notificaciones.sql` — Opcional Día 2+: ledger fidelidad y logs WA.
- `supabase/03_seed_catalogos_laureles.sql` — Semilla idempotente de catálogos reales (34 productos).
- `supabase/04_stock_y_canjes_opcional.sql` — Opcional Día 2+: stock numérico y canjes multi-dispositivo.