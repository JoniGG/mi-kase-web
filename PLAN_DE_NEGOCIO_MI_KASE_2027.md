# Plan de Negocio 2027 — Mi Kase
**Ecosistema Hiperlocal de Mercados Tradicionales, Acopio y Flota B2B**  
*"De tu kase de siempre, directo a tu puerta"*

> **Mercado piloto:** Mercado "Los Laureles" (Asociación de Comerciantes ACOMEL), Av. 27 de Diciembre N.° 511, Tablada de Lurín, Villa María del Triunfo (VMT), Lima Sur, Perú.  
> **Estado del producto al 30/12/2026:** MVP rediseñado (*Mercado Nocturno & Terracota*), con **Puntos Kase** y **Notificaciones WhatsApp** integrados, compilado sin advertencias y desplegado en POCO M5s piloto (3 apps Android + Web Cliente + Torre de Control con Gemini API + Kit QR).

---

## 1. Resumen Ejecutivo

**Mi Kase** es una plataforma hiperlocal de última milla diseñada específicamente para la dinámica real de los mercados tradicionales peruanos y comercios barriales. A diferencia de apps masivas como Rappi o PedidosYa (que encarecen el producto 15%–30% y cobran envíos de S/ 8.00–S/ 12.00), Mi Kase preserva la **relación de confianza con el casero**, mantiene el **precio de pizarra** y cobra tarifas ultrabajas (**S/ 2.50–S/ 3.50** por entrega consolidada, hasta **S/ 5.00** máx. en Express B2B).

### Claves del modelo
- **Dos franjas consolidadas** (`9:00–11:00 a. m.` y `11:00 a. m.–1:00 p. m.`) con *Batch Picking* por puesto y jabas numeradas que permiten mover 8–10 pedidos por bloque en mototaxi (y 14–18 en motofurgón).
- **Split Yape/Plin (0% comisión):** el vecino paga los productos directo al Yape de cada casero y solo el servicio de delivery a Mi Kase — evitando ~S/ 2.74 en comisiones de pasarela de tarjeta por orden.
- **Inversión inicial (CapEx):** **S/ 1,700.00**.
- **Punto de equilibrio Fase 1:** **13 pedidos/día** sin puestos pagando, o **3 pedidos/día** con 15 puestos en Plan Socio Activo (`S/ 15/semana`).
- **Proyección anual 2027 (Fase 1):** **S/ 36,301.50** en ingresos brutos, **S/ 21,541.50** de utilidad operativa (**S/ 19,841.50 netos** tras recuperar CapEx), con potencial adicional en Fase 2 B2B de **S/ 3,590.00/mes bruto** (**S/ 1,400.00/mes neto**).

---

## 2. Identidad de Marca y Propuesta de Valor

| Elemento | Definición |
|---|---|
| **Nombre oficial** | **Mi Kase** (con `K` y espacio) |
| **Eslogan** | *"De tu kase de siempre, directo a tu puerta"* |
| **Misión** | Acercar la frescura, el precio real y la confianza del mercado tradicional a los hogares de Lima Sur, ayudando a los comerciantes de barrio a vender más sin regalar margen a las grandes apps. |
| **Visión (2027–2029)** | Ser la infraestructura operativa y tecnológica de referencia para mercados zonales y comercios locales en Lima Sur (VMT, SJM, VES) y réplica en otras ciudades del Perú. |
| **Valores** | Confianza vecinal • Precio de pizarra real • Simplicidad para el casero • Ahorro concreto para la familia |

### Los 4 pilares diferenciadores
1. **Eliges a tu casero exacto:** no un algoritmo aleatorio, sino el puesto donde ya compras.
2. **Precio de pizarra:** cero sobreprecios ocultos sobre los productos del mercado.
3. **Opción "Acopio" (S/ 2.50):** si prefieres escoger tu fruta o carne en persona, compras tranquilo y nosotros cargamos hasta 3 bolsas (15 kg) hasta tu casa.
4. **Delivery realmente barato:** S/ 2.50–S/ 3.50 gracias a rutas circulares consolidadas en radio de 1–3 km.

---

## 3. Análisis de Mercado (VMT — Mercado Los Laureles)

### Hub piloto verificado (información pública)
- **Ubicación:** Mercado "Los Laureles" (**ACOMEL**), Av. 27 de Diciembre N.° 511, Tablada de Lurín, VMT (cerca de Av. Pachacútec y Estación Villa María, Línea 1 del Metro).
- **Horario general del mercado:** Lunes a domingo, `6:00 a. m. – 7:00 p. m.`
- **Oficina de Administración (ACOMEL):** Lunes a viernes, `9:00 a. m. – 5:00 p. m.` *(aliado institucional clave para validar permisos de módulo de acopio y reclutamiento de socios)*.
- **Sectores disponibles:** hidrobiológicos (pescados y mariscos), carnes/aves/embutidos, frutas y verduras, abarrotes y comida preparada.

> [!NOTE]
> Los datos privados de cada puesto (nombre del titular, WhatsApp y número Yape) **no son públicos** y deben levantarse en campo usando [onboarding_puestos.html](file:///C:/Users/User/mi-kase-web/onboarding_puestos.html) y el **Escáner IA de Pizarras** en [admin.html](file:///C:/Users/User/mi-kase-web/admin.html).

### Por qué fallan las apps tradicionales en mercados zonales
| Problema actual | Rappi / PedidosYa | Solución **Mi Kase** |
|---|---|---|
| Comisión al comercio | 20% – 30% por venta | S/ 0 (mes 1) → **S/ 15/semana fijo** o S/ 1.00/orden > S/ 20 |
| Costo de envío | S/ 8.00 – S/ 12.00 | **S/ 2.50 – S/ 3.50** (máx. S/ 5.00 Express B2B) |
| Compras multipuesto | 1 tienda por pedido | **Un solo carrito** con enrutamiento automático por puesto |
| Comisión por tarjeta | ~3.29%–3.79% + IGV + fijo | **Split Yape/Plin (0% comisión)** |
| Desconfianza en selección | No conoces quién elige | Tu casero habitual + opción presencial **Acopio** |
| Barrera digital del vendedor | Tablet compleja | **Modo Casero Mayor** (botones gigantes + voz en español) |

### Segmentos objetivo
1. **B2C Hogar (1–3 km):** familias, adultos mayores y personas que trabajan desde casa en Tablada de Lurín / cercanías de Av. Pachacútec y Av. 27 de Diciembre que compran diario.
2. **B2C Comprador Presencial:** vecinos que van al mercado pero regresan con 10–20 kg en pendientes/cerros o quieren evitar el recargo de mototaxis por bulto.
3. **B2B Locales Cercanos (Fase 2):** pollerías, chifas, sangucherías y minimarkets de VMT que hoy envían sin rastreo o dependen de comisiones altas.

---

## 4. Modelos de Negocio, Tarifas y Monetización

### Arquitectura en dos fases (horarios no solapados)

| Modelo | Fase y horario | Tarifa al cliente / local | Reglas operativas |
|---|---|---|---|
| **1. Catálogo multipuesto por bloques** | **Fase 1 (Q1 2027)** • Lun–Dom `9:00–13:00`<br>Franjas: `9:00–11:00` (corte **`8:40`**) y `11:00–13:00` (corte **`10:40`**) | **S/ 3.00** (1–2 puestos)<br>**S/ 3.50** (3–4 puestos)<br>**+S/ 0.50** por puesto extra (5.°+) | Pedido mínimo **S/ 20.00**. Tope efectivo contraentrega **S/ 80.00**. Split Yape 0%. |
| **2. Punto de Acopio ("Solo Bolsas")** | **Fase 1 (Q1 2027)** • Lun–Dom `9:00–13:00` | **S/ 2.50** (0–1.5 km)<br>**S/ 3.00** (1.5–3 km) | Hasta **3 bolsas o 15 kg**. `+S/ 1.00` por bolsa/bulto extra. |
| **3. B2B SaaS + GPS marca blanca** | **Fase 2 (H2 2027)** • `13:00–23:00` | **S/ 89.00/mes** tarifa plana | Locales con motorizado propio. Incluye apps Comercio + Rider + link GPS con logo del local. |
| **4. B2B Flota On-Demand** | **Fase 2 (H2 2027)** • `13:00–23:00` | **S/ 5.00** por entrega exprés (1–3 km) | Locales sin moto propia. Flota Mi Kase + precinto obligatorio + link GPS. |

### Escalera de monetización de los 20 puestos piloto
1. **Mes 1 — Marcha Blanca (`S/ 0.00`):** 30 días gratis para demostrar S/ 150–S/ 300/semana en ventas incrementales.
2. **Mes 2+ — Plan Dual:**
   - **Plan Socio Activo:** **S/ 15.00/semana** (pedidos ilimitados, cartel QR, posicionamiento destacado; <2% de la utilidad semanal de un puesto ancla).
   - **Plan Sin Riesgo:** **S/ 0.00 fijo + S/ 1.00** por cada pedido entregado `> S/ 20.00` (pensado para puestos de verduras/frutas de ticket menor).
3. **Incentivo "Cuota Cero":** cualquier puesto cuyos propios clientes generen **25+ pedidos/semana** en la app queda exonerado de los S/ 15.00/semana.

### 4.4 Economía Ecosistémica estilo McDonald's (Rentabilidad Protegida)

Inspirado en la maquinaria económica de **McDonald's** (*MyMcDonald's Rewards + Value Menu + Combos + Dayparting + Canon de Plataforma*), Mi Kase maximiza frecuencia e ingreso recurrente **sin subsidiar entregas a pérdida ni regalar efectivo**:

| Pilar McDonald's | Aplicación en **Mi Kase** | Cómo protege la rentabilidad |
|---|---|---|
| **1. Rewards de alta frecuencia (`MyMcDonald's`)** | **Puntos Kase:** **10 pts por pedido entregado ≥ S/ 20** → **100 pts = 1 delivery gratis base (`S/ 3.00`)** | Costo nominal máx. **S/ 0.30/pedido** (10% del delivery, **0%** de la mercadería). En una mototaxi que ya sale a ruta con espacio libre (8/10 jabas), el costo marginal real se acerca a **S/ 0**. |
| **2. Value Menu (gancho de entrada)** | **Acopio `"Solo Bolsas"` (`S/ 2.50`)** | Atrae tráfico sin gasto de publicidad y convierte al comprador presencial en usuario recurrente del catálogo multipuesto (`S/ 3.00–S/ 3.50`). |
| **3. Combos / Upsell** | **Canastas armadas** (*Canasta Ceviche*, *Canasta Desayuno*, *Canasta Semanal*) | Sube ticket promedio y agrupa varios puestos en la misma ruta; desde mes 2 el puesto aporta una pequeña *yapa* o descuento (co-op), **no** Mi Kase. |
| **4. Dayparting (activo trabajando todo el día)** | **09:00–13:00** Mercados → **13:00–23:00** B2B Pollerías / Chifas | Misma marca, app y sistema operando 14 h/día sin tiempos muertos ni costo fijo duplicado. |
| **5. Canon de Plataforma (Asset-Light)** | **Plan Socio Activo (`S/ 15/sem`)** + **B2B SaaS (`S/ 89/mes`)** | Al igual que McDonald's cobra canon/alquiler en vez de asumir toda la operación, Mi Kase genera flujo fijo predecible sin comprar motos ni asumir merma de alimentos. |

#### Candados anti-pérdida de Puntos Kase (Reglas de Oro)
- **Tope de redención:** máximo **1 delivery gratis por cliente por semana**, únicamente sobre tarifa base `S/ 3.00` (el cliente paga excedentes de 3+ puestos o Express `S/ 5.00`).
- **No acumulable:** no aplica con otros cupones ni con pedidos menores a `S/ 20.00`.
- **Vencimiento saludable (*breakage*):** los puntos caducan a los **90 días** sin compra (similar a programas de comida rápida), reduciendo el costo efectivo real a **~6%–7%** del ingreso por delivery.
- **Anti-fraude:** los puntos solo se acreditan cuando el pedido pasa a **`entregado`** y se validan por número telefónico normalizado (`51` + 9 dígitos).
- **Cero pasivo en mercadería:** jamás se canjean puntos por dinero en efectivo ni por productos del puesto.

### Impacto financiero estimado de Puntos Kase (Fase 1, escenario base 16 ped/día)
| Indicador mensual | Sin fidelización | Con Puntos Kase (conservador, 7% costo efectivo) | Con Puntos Kase (+25% frecuencia: 20 ped/día) |
|---|---:|---:|---:|
| Pedidos / mes | 480 | 480 | **600** |
| Ingreso delivery (`S/ 3.00` prom.) | S/ 1,440 | S/ 1,440 | **S/ 1,800** |
| Ingreso puestos (15 Socios Activos) | S/ 900 | S/ 900 | **S/ 900** |
| Costo efectivo canjes Puntos Kase | S/ 0 | −S/ 101 | −S/ 126 |
| OpEx mensual (mototaxi) | −S/ 1,140 | −S/ 1,140 | −S/ 1,140 |
| **Utilidad neta mensual** | **S/ 1,200** | **S/ 1,099** | **S/ 1,434 (+19.5%)** |

> [!IMPORTANT]
> Con solo **+1 pedido adicional al día** generado por retención (16 → 17/día), el programa **Puntos Kase** se autofinancia al 100%; al pasar a 20 pedidos/día genera **+S/ 234/mes de utilidad neta extra** además de proteger la renovación de los puestos pagantes.

---

## 5. Plan Operativo y Logístico

### Flujo diario (Batch Picking — Fase 1)

```mermaid
flowchart LR
    A["Pedidos hasta 8:40 / 10:40"] --> B["Comandas automáticas por puesto (Mi Kase Comercio)"]
    B --> C["Alistado y embolsado etiquetado con #MK"]
    C --> D["Recojo circular (20-30 min, máx. 3 min/puesto)"]
    D --> E["Carga en jabas numeradas 60x40 cm (tope 85-90%)"]
    E --> F["Ruta circular 1-3 km + GPS en vivo cada 5 s"]
    F --> G["Entrega + Conciliación Caja (Split Yape / Efectivo)"]
```

### Estándares de campo
- **Distribución objetivo de los 20 puestos piloto:** 4 pollerías/carnicerías • 4 abarrotes • 4 verduras/tubérculos • 3 frutas • 2 huevos • 2 quesos/lácteos • 1 pescadería.
- **Orden de recojo (cadena de frío):** abarrotes/huevos → verduras/frutas → carnes/pollo/quesos → pescado al final en caja térmica.
- **Control de capacidad:** cierre automático del bloque al **85%–90%** (ej. 9 de 10 jabas en mototaxi) para evitar retrasos.
- **Evolución de flota:**
  - *Arranque (Q1–Q2 2027):* **Mototaxi** (Bajaj Torito / TVS King), 8–10 pedidos/bloque (~75–90 kg). Alquiler turno mañana (`8:30–13:30`): S/ 18–S/ 22/día.
  - *Escala (Q3 2027, >10 pedidos/bloque):* **Motofurgón 150cc**, 14–18 pedidos/bloque (300–350 kg). Alquiler media jornada: S/ 25–S/ 30/día.
  - *Refuerzo fin de semana:* rider de apoyo pagado S/ 12–S/ 15 por corrida de mediodía.
- **Candado de seguridad B2B:** foto obligatoria del precinto antes de desbloquear *"Iniciar Ruta"* en `Mi Kase Rider`, auditada opcionalmente por `gemini-decision-2` desde la Torre de Control.

---

## 6. Plan de Marketing, Adquisición y Retención

| Canal | Acción concreta | Costo / Inversión | Meta KPI |
|---|---|---|---|
| **Alianza ACOMEL** | Carta de presentación a la administración (L–V 9–5) para autorizar módulo de acopio y carteles | S/ 0 | Permiso formal en semana 1 |
| **Carteles QR en los 20 puestos** | Imprimir pósters A4/A5 desde [onboarding_puestos.html](file:///C:/Users/User/mi-kase-web/onboarding_puestos.html) | Incluido en S/ 280 kit | 3–5 escaneos/día por puesto |
| **Módulo Acopio fin de semana** | Presencia en salida del mercado Sáb–Dom (`10:00–13:00`) con chalecos, banner y QR Yape | S/ 280 (reutilizable) | 8–15 servicios/fin de semana |
| **Recompra semanal WhatsApp** | Mensaje automático viernes/sábado mañana + botón *"Repetir última canasta (1 clic)"* | S/ 0 | ≥35% tasa de recompra mes 2 |
| **Gancho B2B (Fase 2)** | Demo presencial del link GPS marca blanca a 15 pollerías/chifas | Tiempo fundador | 10 locales SaaS (S/ 890/mes) |

**Meta de adopción Fase 1 (90 días):** 20 puestos activos → 15 puestos pagando → 16–22 pedidos/día → calificación ≥4.7★ en Google Play y tiempo promedio puerta a puerta <35 min (desde salida de bloque).

---

## 7. Arquitectura Tecnológica e Inteligencia Artificial

```mermaid
flowchart TB
    subgraph Clientes
        A1["Mi Kase Android (com.mikase.cliente)"]
        A2["Web Cliente (index.html)"]
    end
    subgraph Operacion
        B1["Mi Kase Comercio (Voz ES-PE + Modo Casero Mayor)"]
        B2["Mi Kase Rider (Batch Picking + GPS FGS + Precinto)"]
        B3["Torre de Control (admin.html + Hoja Ruta + CSV)"]
    end
    subgraph Backend
        S1["Supabase (mi-kase-core: PostgreSQL + Realtime + Bucket precintos)"]
        S2["Edge Function (gemini-proxy)"]
        G1["Google Maps Platform (Mi-Kase-Maps)"]
    end
    subgraph IA["Gemini API"]
        M1["gemini-helium (v1/interactions): Escáner pizarras y listas"]
        M2["gemini-decision-2 (v1beta/decisions): Verificador precinto B2B"]
    end

    A1 & A2 & B1 & B2 & B3 --> S1
    A1 & A2 & B3 --> G1
    A2 & B3 --> S2
    S2 --> M1 & M2
```

### Estado real ya construido y verificado
- **3 APKs compiladas (0 warnings), rediseñadas (*Mercado Nocturno & Terracota*), con Puntos Kase y plantillas WhatsApp:**
  - [MiKase-Cliente.apk](file:///C:/Users/User/mi-kase-apks/MiKase-Cliente.apk) — 2 franjas, Acopio S/ 2.50, copiar Yape 1 toque, lista rápida voz/texto `es-PE`, tarifas exactas (incluyendo 5+ puestos y B2B S/ 5.00), tope efectivo S/ 80.00, **tarjeta Puntos Kase** (`Bronce`/`Plata`/`Oro Kase`) y **Soporte WhatsApp**.
  - [MiKase-Comercio.apk](file:///C:/Users/User/mi-kase-apks/MiKase-Comercio.apk) — *Modo Casero Mayor* con confirmación y lectura en voz alta en español (offline), indicador *"Última actualización"*, **3 plantillas WhatsApp en 1 toque**, POS de mostrador validado e historial *"Enviados hoy"*.
  - [MiKase-Rider.apk](file:///C:/Users/User/mi-kase-apks/MiKase-Rider.apk) — *Batch Picking*, foto de precinto B2B, conciliación de *Caja*, guía de batería Xiaomi/POCO, **3 plantillas WhatsApp en 1 toque** y GPS en segundo plano.
- **Suite Web (`node --check` exit 0):** [admin.html](file:///C:/Users/User/mi-kase-web/admin.html) (blindada con 110 `escapeHtml`, consola grafito estilo Jelp/Linear, Hoja de Ruta, CSV, Punto de Equilibrio, **Puntos Kase en CRM**, **4 avisos WhatsApp** e IA Gemini), [index.html](file:///C:/Users/User/mi-kase-web/index.html) (con **Puntos Kase**) y [onboarding_puestos.html](file:///C:/Users/User/mi-kase-web/onboarding_puestos.html).
- **SQL y Proxy seguro preparados:** [gemini-proxy/index.ts](file:///C:/Users/User/mi-kase-web/supabase/functions/gemini-proxy/index.ts), [01_piloto_y_seguridad_prod.sql](file:///C:/Users/User/mi-kase-web/supabase/01_piloto_y_seguridad_prod.sql) y [02_fidelidad_y_notificaciones.sql](file:///C:/Users/User/mi-kase-web/supabase/02_fidelidad_y_notificaciones.sql).

---

## 8. Marco Legal, Tributario y Matriz de Riesgos

### Cumplimiento regulatorio (Perú)
- **Tributación (SUNAT):** **RUC 10 — Nuevo RUS Categoría 1** (**S/ 20.00/mes** hasta S/ 5,000/mes de ingresos brutos; Cat 2: S/ 50.00/mes hasta S/ 8,000/mes). Gracias al **Split Yape**, el valor de la mercadería nunca entra a la cuenta de Mi Kase, manteniendo los ingresos computables dentro de Nuevo RUS.
- **Tránsito (MTC):** conductores **estrictamente mayores de 18 años**, licencia vigente **`B-IIc`** (mototaxi/motofurgón) o `B-IIb` (moto lineal), **SOAT vigente** y permiso municipal. Evita infracción M03 (>50% UIT) y responsabilidad civil/penal.
- **Identificación vehicular (SUNARP):** branding **removible** (vinilos magnéticos, letrero de techo, lona desmontable) preservando **>50% del color base original** (Resolución Directoral N.° 4848-2006-MTC/15).
- **Exoneración B2B (Ley N.° 29571):** contrato B2B + precinto de seguridad inviolable + foto previa + aviso permanente en el link de rastreo indicando que el restaurante/comercio es el único emisor del comprobante y responsable por la idoneidad/temperatura del producto.

### Matriz de riesgos y mitigación
| Riesgo | Impacto | Prob. | Mitigación |
|---|---|---|---|
| Puesto sube precios sobre pizarra | Alto | Media | Compromiso escrito de *precio de pizarra* + auditoría semanal en campo + retiro de sello destacado |
| Demora de un puesto frena el *Batch Picking* | Alto | Media | Regla de **máx. 3 min de espera por puesto**; avisos automáticos al corte `8:40`/`10:40` |
| Xiaomi/Android mata GPS en segundo plano | Medio | Alta | Guía integrada en `Mi Kase Rider` (*Sin restricciones* + *Inicio automático* + candado en recientes) |
| Claves expuestas en GitHub Pages | Alto | Baja | Usar [gemini-proxy](file:///C:/Users/User/mi-kase-web/supabase/functions/gemini-proxy/index.ts), reactivar RLS con Supabase Auth y restringir Google Maps Key antes de lanzar al público |
| Morosidad en plan semanal S/ 15 | Medio | Media | Opción **Plan Sin Riesgo** (S/ 1.00/orden) y beneficio **Cuota Cero** (25+ pedidos propios) |
| Rechazo tecnológico de caseros mayores | Medio | Alta | **Modo Casero Mayor** (botones grandes + lectura por voz) y respaldo por mensaje WhatsApp |

---

## 9. Plan Financiero Detallado (2027)

### A. Inversión inicial (CapEx): **S/ 1,700.00**
| Rubro | Monto (S/) | Detalle |
|---|---|---|
| Vehículo (depósito + 1.er mes/acond.) | 650.00 | Mototaxi en alquiler VMT/SJM + branding removible |
| Jabas y térmica | 220.00 | 8 jabas apilables 60×40 cm + 2 cajas térmicas con divisores |
| Visibilidad y punto Acopio | 280.00 | 2 chalecos, 1 banner Acopio, 500 volantes QR y etiquetas |
| MVP digital y soporte | 200.00 | Dominio opcional, soporte celular impermeable, WhatsApp Business |
| Caja chica operativa | 350.00 | Sencillo para vueltos y contingencias |
| **TOTAL CapEx** | **1,700.00** | |

### B. Costos operativos mensuales Fase 1 (OpEx, 4 h/día, 30 días/mes)
- **Mototaxi (Q1–Q2 2027):** Conductor 4 h (`S/ 25.00/día`) + combustible (`S/ 4.50/día`) + mant./SOAT (`S/ 4.50/día`) + consumibles/fijos (`S/ 4.00/día`) = **S/ 38.00/día → S/ 1,140.00/mes** (`S/ 3,420.00/trimestre`).
- **Motofurgón (Q3–Q4 2027):** **S/ 44.00/día → S/ 1,320.00/mes** (`S/ 3,960.00/trimestre`).

### C. Unit economics y punto de equilibrio
- **Ingreso promedio por entrega:** `S/ 3.00` (mezcla Acopio S/ 2.50 + multipuesto S/ 3.00–S/ 3.50+).
- **Comisión pasarela de pago:** **S/ 0.00** (Split Yape; ahorro de ~S/ 2.74 por orden de S/ 48 frente a tarjeta).
- **Punto de equilibrio (0 puestos pagando):** `38 / 3.00` → **13 pedidos/día** (`16/día` si fuera solo Acopio).
- **Punto de equilibrio (15 puestos en Plan Socio Activo = ~S/ 30/día):** `(38 − 30) / 3.00` → **3 pedidos/día**.

### D. Proyección financiera 2027 — Fase 1 (Mercado Los Laureles)
| Trimestre | Vehículo | Ingresos Brutos (S/) | OpEx (S/) | Utilidad Operativa (S/) |
|---|---|---:|---:|---:|
| **Q1 2027** | Mototaxi | 5,161.50 | 3,420.00 | **1,741.50** |
| **Q2 2027** | Mototaxi | 8,100.00 | 3,420.00 | **4,680.00** |
| **Q3 2027** | Motofurgón | 10,620.00 | 3,960.00 | **6,660.00** |
| **Q4 2027** | Motofurgón | 12,420.00 | 3,960.00 | **8,460.00** |
| **TOTAL 2027** | — | **36,301.50** | **14,760.00** | **21,541.50** |
| **Neto tras recuperar CapEx (S/ 1,700)** | — | — | — | **S/ 19,841.50** |

> [!TIP]
> **Recuperación estimada de CapEx:** al cierre de **Q1 2027** (utilidad operativa de S/ 1,741.50 frente a S/ 1,700.00 de inversión inicial).

### E. Potencial adicional Fase 2 — B2B (H2 2027, `13:00–23:00`)
| Línea B2B | Supuesto base | Ingreso Bruto / mes | Utilidad Neta est. / mes |
|---|---|---:|---:|
| **Modelo 3: SaaS + GPS marca blanca** | 10 locales × S/ 89.00/mes | S/ 890.00 | **S/ 800.00** |
| **Modelo 4: Flota On-Demand Express** | 18 envíos/día × 30 × S/ 5.00 | S/ 2,700.00 | **S/ 600.00** |
| **TOTAL Fase 2 B2B adicional** | — | **S/ 3,590.00/mes** | **S/ 1,400.00/mes** |

### F. Escenarios de sensibilidad mensual (Fase 1, mototaxi)
| Escenario | Pedidos/día | Puestos pagando | Ingreso mensual est. | Utilidad mensual neta |
|---|---:|---:|---:|---:|
| **Conservador** | 12 | 5 (S/ 300/mes) | S/ 1,380 | **S/ 240** |
| **Base** | 16 | 15 (S/ 900/mes) | S/ 2,340 | **S/ 1,200** |
| **Optimista (Batch 6/h)** | 24 | 18 (S/ 1,080/mes) | S/ 3,240 | **S/ 2,100** |

---

## 10. Hoja de Ruta Ejecutable (Próximos 12 Meses)

```mermaid
flowchart LR
    D1["Días 1-14: Legal + Puestos\nRUC 10, Yape real, ACOMEL,\n20 puestos + fotos pizarras"] --> D2["Días 15-45: Marcha Blanca\nMes 1 S/ 0, carteles QR,\nAcopio sáb-dom"]
    D2 --> D3["Meses 2-3: Monetización\nConversión a S/ 15/sem o S/ 1/orden,\npublicar .aab en Play Store"]
    D3 --> D4["Meses 4-6: Escala\nMotofurgón 150cc (>10 ped/bloque),\nRLS producción + auth JWT"]
    D4 --> D5["H2 2027: Fase 2 B2B\n10 pollerías/chifas SaaS S/ 89,\n18 exprés/día S/ 5.00"]
```

### Checklist inmediato del fundador (esta semana)
- [ ] Reemplazar el Yape de ejemplo **`999-000-111`** por el número Yape oficial de Mi Kase.
- [ ] Tramitar **RUC 10 Nuevo RUS** (Categoría 1) y validar alquiler/SOAT/licencia `B-IIc`.
- [ ] Visitar la oficina de **ACOMEL** y usar el guion de [PLAYBOOK_PILOTO_VMT.md](file:///C:/Users/User/mi-kase-web/PLAYBOOK_PILOTO_VMT.md) para reclutar los 20 puestos.
- [ ] Cargar productos y pizarras reales con el **Escáner IA** de [admin.html](file:///C:/Users/User/mi-kase-web/admin.html) e imprimir carteles desde [onboarding_puestos.html](file:///C:/Users/User/mi-kase-web/onboarding_puestos.html).
- [ ] Ejecutar [01_piloto_y_seguridad_prod.sql](file:///C:/Users/User/mi-kase-web/supabase/01_piloto_y_seguridad_prod.sql), desplegar `gemini-proxy`, publicar `mi-kase-web` en GitHub Pages (`JoniGG`) y restringir la clave de Google Maps.
- [ ] Hacer la primera corrida de prueba real en el POCO M5s (Cliente → Comercio → Rider → Torre de Control).

---
*Documentos complementarios del repositorio:* [PLAYBOOK_PILOTO_VMT.md](file:///C:/Users/User/mi-kase-web/PLAYBOOK_PILOTO_VMT.md) • [SUPABASE_Y_LANZAMIENTO.md](file:///C:/Users/User/mi-kase-web/SUPABASE_Y_LANZAMIENTO.md) • [BUILD_INFO.txt](file:///C:/Users/User/mi-kase-apks/BUILD_INFO.txt)

---

## Actualización Operativa y Financiera v2.0 (Implementado)
- **Infraestructura en vivo:** Web publicada en GitHub Pages (`https://jonigg.github.io/mi-kase-web/`), PWA manifests + iconos unificados v3 en las 3 apps Android y la web, 34 productos reales sembrados en Supabase (`Abarrotes María: 9`, `Carnes Don Pepe: 8`, `Huevos La Granja: 9`, `Pollería El Sabroso: 8`), y Edge Function `gemini-proxy` desplegada en Supabase.
- **Cobro y Cierre de Caja:** **Yape Único (`936-517-736`)**, **Liquidación diaria por puesto** y **Liquidación diaria de Riders** en `admin.html` (con cierres por WhatsApp).
- **Motor Económico y Fidelidad:** canje real de **Puntos Kase (`−S/ 3.00`)** en checkout, tarifas transparentes por distancia real (**Haversine**: `≤1.5 km` base, `1.5–2.5 km` `+S/0.50`, `>2.5 km` `+S/1.00`), **Stock 1-toque** + **Reposición inteligente**, **Alertas SLA con audio opcional**, y **GPS offline (cola de 20 pts)** en `MiKaseRider`.
- **Crecimiento Orgánico Anti-Fraude:** calificación post-entrega **1–5 ★**, plantillas **WA Sábado / Reseña**, y referidos **"Trae a tu vecina"** blindados contra auto-referidos (teléfono distinto, doble compra entregada `≥ S/ 20`, GPS `≥ 30 m`, tope `5 referidos/mes`).
- **Simulación de rentabilidad completa (costos de turno tarde B2B incluidos):** ver `REPORTE_FINANCIERO_RENTABILIDAD_2027.md` — Conservador **+S/ 547.80/mes** (30.3%), Realista **+S/ 2,481.60/mes** (54.3%), Optimista **+S/ 4,974.65/mes** (56.1%), Escala 3 mercados **+S/ 11,094.80/mes** (54.3%). Break-even: **12.4 ped/día** (0 puestos pagando) o **1.0 ped/día** (18 puestos @ `S/ 15/sem`).