# Playbook Operativo Día 1 — Mi Kase (Piloto VMT)

> **"De tu kase de siempre, directo a tu puerta"**  
> **Hub Piloto:** Mercado Los Laureles — Villa María del Triunfo, Lima Sur  
> **Horario Operativo:** Lunes a domingo, turno mañana (`8:30 a. m. – 1:30 p. m.`, hora `America/Lima`)  
> **Versión:** Piloto Día 1 (`mi-kase-web` + `MiKase`, `MiKaseComercio`, `MiKaseRider`)

---

## 0. Tabla rápida de reglas del piloto (fuente única de verdad)

| Concepto | Regla exacta |
|---|---|
| **Franja 1** | Entrega `9:00 – 11:00 a. m.` • **Corte `8:40 a. m.`** |
| **Franja 2** | Entrega `11:00 a. m. – 1:00 p. m.` • **Corte `10:40 a. m.`** |
| **Express (B2B / puntual)** | Inmediato (sujeto a rider libre) • **S/ 5.00** |
| **Acopio Mercado** | Cliente compra y deja bolsas (hasta 3) en el módulo de salida • **S/ 2.50** |
| **Envío multipuesto (1–2 puestos)** | **S/ 3.00** |
| **Envío multipuesto (3–4 puestos)** | **S/ 3.50** |
| **Envío multipuesto (5+ puestos)** | **+S/ 0.50** adicional sobre tarifa |
| **Pedido mínimo** | **S/ 20.00** (productos) |
| **Tope efectivo contraentrega** | **S/ 80.00** por pedido (montos mayores solo Split Yape) |
| **Split Yape** | Productos → directo al Yape del puesto (**0% comisión**). Envío → Yape Mi Kase (`999-000-111` — reemplazar por el número oficial antes del Día 1). |

---

## 1. Guion de reclutamiento de los 20 puestos (visita 9:30–11:30 a. m.)

### 1.1 ¿Por qué ir de 9:30 a 11:30 a. m.?
A esa hora ya pasó la hora punta de las 7:00–9:00 a. m. y la casera/casero todavía tiene mercadería fresca, pizarra armada y tiempo para conversar 3 minutos sin perder ventas.

### 1.2 Distribución exacta de los 20 puestos

| # | Rubro | Meta | Perfil ideal para reclutar primero |
|---|---|---:|---|
| 1 | **Pollerías / Carnicerías** | **4** | Balanza digital visible, rotación alta, venden por peso y presas, tienen Yape. |
| 2 | **Abarrotes** | **4** | Buena variedad (arroz, azúcar, aceite, fideos, menestras), precios estables en pizarra. |
| 3 | **Verduras** | **4** | Suelen vender atados y "yapa", clave para la canasta diaria del barrio. |
| 4 | **Frutas** | **3** | Producto vistoso, buena calidad y control de madurez (verde/pintón/maduro). |
| 5 | **Huevos** | **2** | Venta rápida por medio kilo, kilo o plancha; alta recompra semanal. |
| 6 | **Quesos / Lácteos** | **2** | Ticket alto (queso fresco, mantequilla, yogurt artesanal), requiere buena bolsa térmica. |
| 7 | **Pescadería** | **1** | Limpio, despacho rápido con hielo y empaque hermético (jaba/caja separada). |
| | **TOTAL PILOTO** | **20** | **Checklist y carteles QR en `onboarding_puestos.html`** |

### 1.3 Qué llevar en la mochila de reclutamiento
- Celular con batería al 100%, datos móviles y cámara limpia.
- 20 carteles QR impresos (generados en `onboarding_puestos.html`, formato A4 o media carta) + cinta embalaje/precintos.
- 1 fotocheck / chaleco Mi Kase y volantes QR (kit inicial: 500 volantes).
- Cuaderno/planilla de respaldo por si falla la señal dentro de un pasillo techado.

### 1.4 Qué fotografiar en cada puesto (en menos de 2 min)
1. **Pizarra o lista de precios del día** (foto frontal, sin contraluz, que se lean bien nombres, unidades y precios). Esto se sube directo al **Escáner IA de Pizarras (`gemini-helium`)** en `admin.html`.
2. **Fachada / letrero del puesto** y referencia de pasillo (ej. *"Pasillo B, puesto 14, frente a la columna verde"*).
3. **QR de Yape oficial o número verificado** (confirmar nombre y apellidos del titular que aparece al yapear).
4. **3 a 5 productos estrella** bien iluminados (pechuga entera, palta fuerte, papa amarilla, plancha de huevo, queso serrano, etc.).

### 1.5 Guion verbal de 45 segundos (tono Lima Sur)

> *"Buenos días, casera/casero, ¿cómo va la venta? Soy [Tu Nombre] de **Mi Kase**, un servicio de reparto del mismo **Mercado Los Laureles** para los vecinos de VMT que no alcanzan a venir temprano.*
>
> *Le traigo algo simple: **no le cobramos comisión por venta**. El cliente nos pide su lista, nosotros venimos con mototaxi, le **yapean directo a su cuenta** el precio exacto de su pizarra y nosotros cobramos aparte el envío (S/ 3.00 a S/ 3.50).*
>
> *Ahorita estamos haciendo **Marcha Blanca**: **S/ 0 el primer mes** para probar con 20 puestos del mercado. Solo necesito tomarle foto a su pizarra, anotar su número de Yape y dejarle este cartel QR. ¿Le entramos?"*

### 1.6 Cómo explicar planes y compromiso de precio (sin letra chica)

| Plan | Costo | Cómo explicarlo en una frase |
|---|---|---|
| **Marcha Blanca (Mes 1)** | **S/ 0** (30 días) | *"Pruebe un mes gratis, sin amarrarse. Si no le trae clientes nuevos, se sale sin deber nada."* |
| **Socio Activo** (Mes 2+) | **S/ 15 / semana** (**Gratis con 25+ pedidos propios**) | *"Cuesta S/ 15 a la semana — menos de un menú — y si sus clientes le hacen 25 pedidos o más en la semana, le sale gratis."* |
| **Sin Riesgo** (Mes 2+) | **S/ 1.00 por pedido > S/ 20** | *"Si prefiere no pagar fijo, solo paga S/ 1.00 cuando le cae un pedido de más de S/ 20. Si no cae nada, paga S/ 0."* |

- **Compromiso de precio de pizarra (obligatorio):**
  > *"El precio que publicamos es el mismo que usted vende aquí en el puesto. No subimos ni inflamos precios. Si el pollo o el limón sube mañana, nos manda foto por WhatsApp o lo actualiza en la app antes de las 8:00 a. m. y lo cambiamos al toque."*

### 1.7 Respuestas rápidas a objeciones frecuentes
- **"Ya tengo mis caseros por WhatsApp":** *"Excelente. Nosotros no se los quitamos: le damos el QR para que esos mismos caseros pidan ordenado y se lo llevamos por S/ 3.00. Además, llega a vecinos nuevos."*
- **"No sé manejar aplicaciones":** *"Tranquilo, usted no tiene que escribir nada. Al inicio solo nos manda foto de su pizarra o un audio corto; nosotros cargamos los precios. Y su app **Mi Kase Comercio** solo suena cuando hay pedido para despachar."*
- **"¿Y si no me pagan o se demora el Yape?":** *"Usted no suelta ni una bolsa hasta ver el Yape en su celular (o que nuestro rider le entregue el efectivo del pedido en mano). Cero fiado, cero retención."*
- **"No quiero pagar mensualidad todavía":** *"Por eso arranca con **Marcha Blanca S/ 0** todo el primer mes. Después elige **Sin Riesgo** (S/ 1 solo si vende más de S/ 20)."*

### 1.8 Cierre inmediato antes de irse al siguiente puesto
1. Marcar **Afiliado**, **Pizarra tomada** y **QR entregado** en `onboarding_puestos.html`.
2. Pegar el cartel QR en lugar visible (a la altura de los ojos, al costado de la balanza o del QR de Yape).
3. Pedirle que nos agregue en WhatsApp como **"Mi Kase Mercado"** y enviarle un *"Hola"* de prueba.
4. Dejar claro el compromiso horario: **tener stock listo para despacho en cortes de `8:40 a. m.` y `10:40 a. m.`**

---

## 2. SOP diario del Rider (Batch Picking y Jabas)

### 2.1 Checklist pre-turno (`8:20 – 8:35 a. m.`)
- [ ] Conductor mayor de 18 años con **DNI**, licencia **`B-IIc`** y **SOAT vigente** en mano.
- [ ] Revisión rápida de mototaxi (frenos, luces, llantas, combustible, lona/branding removible limpio).
- [ ] **Equipo físico:** 8 jabas numeradas (`60×40 cm`), 2 cajas térmicas con divisores (y gel/hielo para carnes/pescado/lácteos), plumón/etiquetas, precintos numerados, chaleco.
- [ ] **Sencillo de caja chica:** S/ 50.00 en monedas y billetes de S/ 10 y S/ 20 para dar vuelto en efectivo.
- [ ] **Celular Xiaomi POCO M5s:** batería > 90%, datos activos, GPS en **Alta precisión**, **ahorro de batería desactivado** para `Mi Kase Rider` (evita que MIUI/HyperOS mate `LocationTrackingService` con pantalla apagada).
- [ ] Abrir **Mi Kase Rider** (`com.mikase.rider`), iniciar sesión y validar 1 ping de GPS hacia `rider_ubicaciones` con Torre de Control (`admin.html`).

### 2.2 Cronograma operativo del turno mañana

| Hora (Lima) | Acción exacta |
|---|---|
| `8:30 a. m.` | Apertura de Punto de Acopio (salida Mercado Los Laureles), colocación de banner. |
| **`8:40 a. m.`** | **🔒 CORTE FRANJA 1 (`9:00 – 11:00 a. m.`).** Torre de Control cierra lote y asigna números de **Jaba #1..#8**. |
| `8:40 – 9:15 a. m.` | **Batch Picking Lote 1** (recorrido por pasillos, máx. **3 min por puesto**). |
| `9:15 – 10:40 a. m.` | Carga en mototaxi, verificación de precinto B2B (si aplica) y reparto domicilio **Franja 1**. |
| **`10:40 a. m.`** | **🔒 CORTE FRANJA 2 (`11:00 a. m. – 1:00 p. m.`).** Cierre de lote y asignación de jabas Lote 2. |
| `10:40 – 11:15 a. m.` | **Batch Picking Lote 2** (máx. **3 min por puesto**). |
| `11:15 a. m. – 1:00 p. m.` | Reparto domicilio **Franja 2** + atención de pedidos **Express B2B** (S/ 5.00). |
| `1:00 – 1:30 p. m.` | Retorno al Punto de Acopio, limpieza de jabas y **Conciliación de Caja**. |

### 2.3 Procedimiento de Batch Picking (máx. 3 min por puesto)
1. **Agrupar por puesto, no por cliente:** recoger en un solo paso todo lo pedido de *Abarrotes Don Lucho* para las jabas `#1`, `#3` y `#5`.
2. **Orden estricto de recorrido (protege cadena de frío):**
   1. Abarrotes / secos / pesados (arroz, azúcar, aceite, bebidas).
   2. Tubérculos y verduras resistentes (papa, cebolla, camote, zanahoria).
   3. Verduras de hoja y frutas delicadas (tomate, palta, plátano, fresas).
   4. Huevos (siempre arriba, en caja o separador firme).
   5. Quesos / lácteos → **caja térmica #1**.
   6. Pollo, carnes y pescado → **caja térmica #2** (separada, bolsa doble, cero goteo).
3. **Regla de los 3 minutos:**
   - Llegas, muestras código/lista del lote en `Mi Kase Rider`, confirmas peso/cantidad y verificas pago Split Yape (o abonas en efectivo si aplica).
   - **Si el puesto no tiene lista la bolsa en 3 minutos:** marca la alerta en coordinación con Torre de Control, **salta al siguiente puesto** y regresa al final del circuito (no frenes todo el lote).
4. **Si falta un producto:** llama/avisa al momento a Torre de Control para confirmar reemplazo con el cliente antes de salir del puesto.

### 2.4 Estiba en jabas numeradas (`60×40 cm`) y tope 85–90%
- **1 cliente = 1 jaba (o 1 bolsa claramente rotulada con el `#` del pedido y `#` de jaba).**
- **Tope de capacidad: 85–90%.** Nunca llenes al ras ni aplastes con la jaba superior. Si un pedido sobrepasa el 90%, coordina **jaba extra** con Torre de Control antes de cargar la mototaxi.
- **Cero contaminación cruzada:** jamás pongas pollo/pescado crudo sobre verduras, frutas, pan o huevos.
- **Acopio Mercado (S/ 2.50):** máximo **3 bolsas** por cliente; verificar que estén bien anudadas antes de asignar número de jaba.

### 2.5 Candado de foto de precinto B2B (obligatorio)
Para pedidos **Express B2B** o cualquier pedido que requiera sello de seguridad:
1. Cerrar la bolsa principal y colocar el **precinto** asegurando el nudo/asa.
2. En **Mi Kase Rider**, tomar foto **clara, de cerca y con buena luz** mostrando: (a) bolsa cerrada y (b) precinto visible e intacto.
3. Subir la foto (se guarda en el bucket `precintos` → columna `foto_precinto_url` en `pedidos`).
4. Torre de Control valida en `admin.html` con **✨ Verificar precinto (`gemini-decision-2`)** (`precinto_visible` + `bolsa_cerrada`).
5. **Regla dura:** sin foto nítida y aprobada, el pedido **no sale a ruta**.

### 2.6 Conciliación de Caja diaria (`1:00 – 1:30 p. m.`)
1. Abrir `admin.html` → revisar los KPIs **Split Yape vs. Efectivo (hoy)** y **Efectivo en Calle**.
2. Separar físicamente:
   - **Fondo inicial de sencillo** (ej. S/ 50.00) — se deja listo para el día siguiente.
   - **Efectivo cobrado contraentrega** (pedidos en efectivo ≤ S/ 80.00) — cuadrar pedido por pedido contra la lista de entregas cerradas.
3. Validar **Split Yape:**
   - Envío de cada pedido recibido en el Yape oficial de Mi Kase.
   - Ningún pago de productos queda "pendiente" con los caseros del mercado (reconciliar capturas si hubo alguna observación).
4. Registrar en 2 líneas de cierre por WhatsApp al administrador:
   > `CIERRE [FECHA] | L1: [X] ped | L2: [X] ped | Express: [X] | Yape: [X] ped | Efectivo cobrado: S/ [XXX.XX] | Sencillo caja: S/ [50.00] | Incidencias: [ninguna / detalle]`

---

## 3. Plantillas de WhatsApp listas para copiar

> Reemplaza los campos `[ENTRE CORCHETES]` antes de enviar. En `index.html`, recuerda que el cliente debe tocar **2. Rastrear GPS en Vivo** e ingresar su código `#MK-XXXX`.

### (a) Confirmación de pedido al cliente
```text
¡Gracias por pedir en Mi Kase! 🧺
De tu kase de siempre, directo a tu puerta.

📋 Pedido: #[CODIGO]
🕘 Franja de entrega: [9:00–11:00 a. m. / 11:00 a. m.–1:00 p. m.]
📍 Dirección: [DIRECCION Y REFERENCIA]
🏪 Puestos: [PUESTOS SEPARADOS POR COMA]

💰 Desglose:
• Productos: S/ [MONTO_PRODUCTOS] (Split Yape directo a cada puesto)
• Envío Mi Kase: S/ [3.00 / 3.50 / 2.50 / 5.00]
• Total: S/ [TOTAL]

💳 Pago:
[Si es Split Yape]: Envíame porfa las capturas de Yape al confirmar:
- [PUESTO 1]: Yape [NUMERO_YAPE_1] — S/ [MONTO_1]
- Envío Mi Kase: Yape [999-000-111] — S/ [ENVIO]
[Si es efectivo (máx. S/ 80.00)]: Pagas en puerta contraentrega (¿con cuánto pagas para llevarte vuelto exacto? 😊).

Apenas salga el rider te envío el link para seguirlo en vivo en el mapa.
```

### (b) Rider en camino con link de rastreo
```text
🛵 ¡Tu pedido #[CODIGO] ya está en camino!

Tu repartidor [NOMBRE_RIDER] salió de Mercado Los Laureles con tus compras en la Jaba #[NUM_JABA].
⏱️ Llegada estimada: [15–25 min].

Sigue su recorrido en vivo aquí:
👉 https://jonigg.github.io/mi-kase-web/index.html
(Toca la pestaña "2. Rastrear GPS en Vivo" e ingresa tu código: #[CODIGO])

Porfa estate atento al timbre/celular para entregar rápido y fresco. ¡Gracias por confiar en tu kase! 🙌
```

### (c) Recompra semanal (viernes / sábado)
```text
¡Hola [NOMBRE]! 👋 ¿Ya pensaste en el mercado del fin de semana?

En *Mi Kase* ya tenemos pizarras frescas de hoy en *Mercado Los Laureles* (pollo, carnes, verduras, fruta, huevos y queso al mismo precio de pizarra, sin recargos).

Mándanos tu lista escrita o un *audio de WhatsApp* y te la armamos para la franja:
🕘 *9:00–11:00 a. m.* (pide antes de las *8:40 a. m.*)
🕚 *11:00 a. m.–1:00 p. m.* (pide antes de las *10:40 a. m.*)

🛒 Pide también directo aquí: https://jonigg.github.io/mi-kase-web/index.html
¿Te repetimos tu canasta de la semana pasada? 😊
```

### (d) Aviso de cierre de franja
```text
¡Hola [NOMBRE]! Recibimos tu pedido 🙌

⚠️ Te cuento que el corte de la franja *[9:00–11:00 a. m. / 11:00 a. m.–1:00 p. m.]* cerró a las *[8:40 a. m. / 10:40 a. m.]* para que el rider pueda recoger todo fresco y entregar a tiempo.

Para no hacerte esperar, te proponemos:
✅ [Opción corte 8:40]: Programarlo para la siguiente franja de *hoy 11:00 a. m.–1:00 p. m.* (mismo envío).
✅ [Opción corte 10:40]: Dejarlo reservado como primero de *mañana 9:00–11:00 a. m.*

¿Me confirmas con un "SÍ" para agendarte de una vez? 😊
```

### (e) Pitch B2B Fase 2 — Pollerías / Chifas (SaaS S/ 89/mes)
```text
Buenas [NOMBRE / DUEÑO], te saluda [TU NOMBRE] de *Mi Kase* (operamos logística local aquí en *Villa María del Triunfo*).

Para pollerías y chifas que ya hacen delivery propio, estamos abriendo *Fase 2 B2B* con una plataforma lista por solo *S/ 89 al mes* (sin comisión por plato ni por pedido):
📍 *Rastreo GPS en vivo con tu marca* (el cliente ve tu motorizado en el mapa desde WhatsApp, sin descargar apps).
🖥️ *Torre de Control* para asignar pedidos y ver tiempos de entrega.
🔒 *Módulo de precinto de seguridad con foto obligatoria* antes de despachar (respaldo ante reclamos de faltantes o manipulación, alineado al deber de información e idoneidad de la *Ley N.° 29571 — Código de Protección y Defensa del Consumidor*).

¿Te muestro una demo de 3 minutos en tu local mañana entre 3:00 y 5:00 p. m. antes de la hora punta? 🍗🥢
```

---

## 4. Comandos exactos de despliegue técnico (Windows PowerShell)

> **Regla de oro antes de publicar:** nunca subas una `GEMINI_API_KEY` escrita dentro de `index.html`, `admin.html` u `onboarding_puestos.html`.

### 4.1 Publicar `mi-kase-web` a GitHub Pages (`JoniGG`)
```powershell
# 1. Entrar a la carpeta web
Set-Location "C:\Users\User\mi-kase-web"

# 2. Verificar que no exista ninguna clave de Gemini filtrada en los HTML
Select-String -Path ".\index.html",".\admin.html",".\onboarding_puestos.html" -Pattern "AIzaSy.*(gemini|GEMINI)|GEMINI_API_KEY\s*=\s*['""]AIza"

# 3. Inicializar repo (solo la primera vez; actualmente no tiene .git)
git init
git branch -M main
git add .
git status

# 4. Primer commit y conexión al repositorio de GitHub (JoniGG/mi-kase-web)
git commit -m "Piloto VMT: web cliente, torre control, onboarding QR y gemini-proxy"
git remote add origin https://github.com/JoniGG/mi-kase-web.git
git push -u origin main
```
*Activación en GitHub:* abre `https://github.com/JoniGG/mi-kase-web/settings/pages` → **Build and deployment** → Source: **Deploy from a branch** → Branch: `main`, carpeta `/ (root)` → **Save**.  
URL pública resultante (la que ya usan los carteles QR):
- Cliente: `https://jonigg.github.io/mi-kase-web/index.html`
- Admin: `https://jonigg.github.io/mi-kase-web/admin.html`
- Onboarding QR: `https://jonigg.github.io/mi-kase-web/onboarding_puestos.html`

Para actualizaciones posteriores:
```powershell
Set-Location "C:\Users\User\mi-kase-web"
git add .
git commit -m "Actualizacion operativa piloto VMT"
git push
```

### 4.2 Desplegar Edge Function `supabase/functions/gemini-proxy`
El proyecto Supabase configurado es **`tgasyubbehmktyhekbpj`** (`mi-kase-core`). La CLI `supabase` aún no está instalada globalmente en esta PC, así que se puede ejecutar con `npx supabase` (o instalarla vía `winget` / `scoop`).

```powershell
Set-Location "C:\Users\User\mi-kase-web"

# 1. Iniciar sesión en Supabase (abre el navegador)
npx supabase login

# 2. Vincular el proyecto mi-kase-core
npx supabase link --project-ref tgasyubbehmktyhekbpj

# 3. Guardar la clave secreta de Google AI Studio (reemplaza TU_CLAVE_GEMINI)
npx supabase secrets set GEMINI_API_KEY="TU_CLAVE_GEMINI"

# 4. Desplegar el proxy (usa --no-verify-jwt mientras el piloto llame sin sesion JWT)
npx supabase functions deploy gemini-proxy --no-verify-jwt

# 5. Confirmar secretos y estado de la función
npx supabase secrets list
npx supabase functions list
```

**Verificación rápida desde PowerShell (OPTIONS CORS):**
```powershell
Invoke-WebRequest -Method OPTIONS `
  -Uri "https://tgasyubbehmktyhekbpj.supabase.co/functions/v1/gemini-proxy/v1/interactions" `
  -Headers @{ "Origin" = "https://jonigg.github.io" } | Select-Object StatusCode, Headers
```
**Paso final en la web:** abre `admin.html` → botón **✨ IA Gemini** → deja vacía la API Key directa y pega en **URL Proxy Gemini**:
```text
https://tgasyubbehmktyhekbpj.supabase.co/functions/v1/gemini-proxy
```

> **Nota CORS:** `supabase/functions/gemini-proxy/index.ts` ya permite `https://jonigg.github.io`, `http://localhost:5500` y `http://127.0.0.1:5500`, y solo habilita las rutas `v1/interactions` (`gemini-helium`) y `v1beta/decisions` (`gemini-decision-2`).

### 4.3 Checklist de seguridad antes de abrir a producción
- [ ] **Diagnóstico SQL:** ejecutar el bloque 1 de `supabase/01_piloto_y_seguridad_prod.sql` para confirmar que existen las 7 tablas (`hubs`, `comercios`, `productos`, `riders`, `pedidos`, `pedido_items`, `rider_ubicaciones`), el bucket `precintos` y las columnas `foto_precinto_url`, `aceptado_at`, `listo_at`, `en_ruta_at`, `entregado_at`.
- [ ] **Reactivar RLS (obligatorio antes de escalar):** migrar login por PIN de `admin`, `comercio` y `rider` a **Supabase Auth** (o RPC `SECURITY DEFINER`), y luego ejecutar el bloque 2 de `supabase/01_piloto_y_seguridad_prod.sql` (`ALTER TABLE ... ENABLE ROW LEVEL SECURITY`) en las 7 tablas.
- [ ] **Quitar `--no-verify-jwt` en `gemini-proxy`** (o agregar rate-limit/token) una vez que `index.html` y `admin.html` usen sesión autenticada.
- [ ] **Restringir Google Maps API Key** (referenciada en `index.html` y `admin.html`) en **Google Cloud Console → APIs & Services → Credentials**:
  - **Restricción de sitios web (HTTP referrers):** `https://jonigg.github.io/*`, `http://localhost:5500/*`, `http://127.0.0.1:5500/*`.
  - **Restricción de apps Android (clave separada idealmente):** agregar `SHA-1` + nombres de paquete:
    - `com.mikase.cliente`
    - `com.mikase.comercio`
    - `com.mikase.rider`
  - **Restricción de APIs:** habilitar solo *Maps JavaScript API*, *Maps SDK for Android* y las estrictamente usadas.
  - **Alertas de presupuesto:** fijar alerta de gasto diario/mensual.
- [ ] **No exponer datos sensibles en Git:** verificar que `.env`, keystores (`.jks`) y contraseñas queden fuera de git (`.gitignore`).

### 4.4 Firmar los 3 `.aab` en Android Studio hacia Google Play Console

Proyectos y paquetes:
1. `C:\Users\User\StudioProjects\MiKase` → **`com.mikase.cliente`**
2. `C:\Users\User\StudioProjects\MiKaseComercio` → **`com.mikase.comercio`**
3. `C:\Users\User\StudioProjects\MiKaseRider` → **`com.mikase.rider`**

**Paso a paso en Android Studio (repetir para cada proyecto):**
1. Abrir el proyecto en Android Studio y confirmar `versionCode` / `versionName` en `app/build.gradle.kts` (actualmente `1` / `"1.0"`; incrementar `versionCode` en cada subida futura).
2. Menú superior: **Build → Generate Signed App Bundle or APK…**
3. Seleccionar **Android App Bundle** (`.aab`) → **Next**.
4. **Key store path:**
   - En la primera vez (`MiKase`): clic en **Create new…**, guardar el keystore **fuera del repo** (ej. `C:\Users\User\mikase-keys\mikase-release.jks`), anotar contraseñas y alias en un gestor de contraseñas y hacer **respaldo en la nube**.
   - En `MiKaseComercio` y `MiKaseRider`: puedes reutilizar el mismo `.jks` con alias distinto o un `.jks` por app.
5. Elegir variante **`release`** → **Create**. El `.aab` queda en `app\build\outputs\bundle\release\app-release.aab`.
6. **Subida en Google Play Console (`play.google.com/console`):**
   - Crear las 3 fichas de app usando los nombres de paquete exactos.
   - Activar **Play App Signing** (recomendado).
   - Subir el `.aab` primero en **Pruebas cerradas (Closed Testing)** y completar: clasificación de contenido, política de privacidad y formulario de **Seguridad de los datos** (en `MiKaseRider`, justificar explícitamente el **acceso a ubicación en segundo plano** para rastreo del pedido en ruta).
   - Copiar el **SHA-1 del certificado de firma de la app** desde Play Console (**Setup → App integrity**) y agregarlo a la restricción de la Google Maps API Key.

---

## 5. Resumen legal y financiero clave

### 5.1 Marco legal y operativo (Perú / Lima Sur)

| Área | Requisito clave |
|---|---|
| **Tributario** | **RUC 10 — Nuevo RUS Categoría 1 (S/ 20/mes).** Tope de ingresos brutos/compras propias: **S/ 5,000/mes**. Emitir boleta de venta física o electrónica por el servicio de reparto/suscripción. |
| **Split Yape (0% comisión)** | El monto de los productos va **directo al Yape del puesto** (sin pasar por la cuenta bancaria de Mi Kase). Así no inflas tu volumen tributario y mantienes 0% comisión de pasarela. |
| **Conductor y mototaxi** | Conductor **mayor de 18 años**, licencia de conducir **`B-IIc`** vigente y **SOAT vigente**. Turno piloto: mototaxi alquilada (`8:30 a. m. – 1:30 p. m.`). |
| **Publicidad / Branding vehicular** | **Branding removible** respetando **> 50% del color base original** del vehículo (**Resolución Directoral N.° 4848-2006-MTC/15**). Usar imanes/vinil removible o lona desmontable. |
| **Protección al consumidor y precinto** | **Ley N.° 29571** (Código de Protección y Defensa del Consumidor): transparencia de precio de pizarra y **cláusula de precinto inviolable** en entregas B2B (evidencia fotográfica en `foto_precinto_url`). |

### 5.2 Kit de inversión inicial (Día 1)
- **8 jabas numeradas** (`60×40 cm`)
- **2 cajas térmicas con divisores** (lácteos / carnes-pescado)
- **2 chalecos** identificativos Mi Kase
- **1 banner** para el Punto de Acopio (salida Mercado Los Laureles)
- **500 volantes QR** (apuntando a `https://jonigg.github.io/mi-kase-web/index.html`)

### 5.3 Punto de equilibrio (Break-even diario)

| Escenario | Pedidos/día necesarios | Contexto |
|---|---:|---|
| **Sin puestos pagando** (Mes 1 — Marcha Blanca S/ 0) | **13 pedidos/día** | Solo ingreso por envío (S/ 2.50–3.50/pedido). |
| **Con 15 puestos pagando** (Socio Activo S/ 15/sem) | **3 pedidos/día** | Los ingresos recurrentes de puestos cubren gran parte del costo fijo del turno. |

**Norte de las primeras 4 semanas:**
1. **Semana 1:** cerrar los **20 puestos** + cargar pizarras con IA + probar `arnold` en vivo (GPS + `precintos`).
2. **Semana 2:** llegar de forma sostenida a **13+ pedidos/día** en las franjas `9–11` y `11–1` (≤ 3 min por puesto).
3. **Semana 3–4:** convertir al menos **15 puestos** a **Socio Activo** (o **Sin Riesgo**) y abrir las primeras demos B2B Fase 2 (**S/ 89/mes**).
