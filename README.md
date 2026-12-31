# Mi Kase — Ecosistema Hiperlocal de Delivery

*"De tu kase de siempre, directo a tu puerta"*

Piloto en **Mercado "Los Laureles" (ACOMEL)** — Av. 27 de Diciembre N.° 511, Tablada de Lurín, Villa María del Triunfo (Lima Sur, Perú).

## Accesos rápidos (GitHub Pages)
- **[Web Cliente](https://jonigg.github.io/mi-kase-web/)** — Pedido multipuesto, franjas de entrega (9–11 a. m. y 11–1 p. m.), Punto de Acopio, Yape Único (`936-517-736`), Puntos Kase y rastreo GPS en vivo (`?codigo=#MK-XXX`).
- **[Torre de Control (Admin)](https://jonigg.github.io/mi-kase-web/admin.html)** — Panel operativo grafito con SLA, liquidación diaria por puesto, hoja de ruta imprimible, CSV, alertas WhatsApp e IA Gemini.
- **[Kit Puestos QR](https://jonigg.github.io/mi-kase-web/onboarding_puestos.html)** — Generador imprimible A4/A5/4-up de carteles QR y checklist de 20 puestos.
- **[Hub Documentos & Simulador](https://jonigg.github.io/mi-kase-web/hub_documentos.html)** — Plan de negocio, diagramas de arquitectura y simulador financiero.
- **[Política de Privacidad](https://jonigg.github.io/mi-kase-web/privacidad.html)** — Documento legal conforme a la Ley N.° 29733 (requerido para Google Play Console).

## Aplicaciones Android nativas (Kotlin + Jetpack Compose)
- **Mi Kase** (`com.mikase.cliente`) — Terracota + bolsa con pin
- **Mi Kase Comercio** (`com.mikase.comercio`) — Obsidiana + toldo ámbar + bolsa
- **Mi Kase Rider** (`com.mikase.rider`) — Teal + flecha GPS + bolsa

## Seguridad y despliegue backend
- Edge Function proxy para Gemini API: `supabase/functions/gemini-proxy/index.ts` (desplegar con `--no-verify-jwt` y `GEMINI_API_KEY` en Supabase Secrets).
- Scripts SQL: `supabase/01_piloto_y_seguridad_prod.sql` y `supabase/02_fidelidad_y_notificaciones.sql`.
