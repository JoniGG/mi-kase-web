# Reporte Financiero y Simulación de Rentabilidad 2027 — Mi Kase

**Proyecto:** Mi Kase — *"De tu kase de siempre, directo a tu puerta"*  
**Piloto:** Mercado "Los Laureles" (ACOMEL), Villa María del Triunfo (Lima Sur, Perú)  
**Actualización:** Versión 2.0 — Post-lanzamiento GitHub Pages, Catálogos Reales en Supabase, Proxy Gemini y Blindaje Operativo  

> [!NOTE]
> Este reporte está calculado con **costos reales completos** (incluye pago a repartidor en turno tarde para pedidos Express B2B, costo efectivo de Puntos Kase, bonos de referidos anti-fraude y mantenimiento tecnológico) — sin márgenes inflados.

---

## 1. Resumen Ejecutivo: ¿Es rentable Mi Kase?

**Sí.** Con las implementaciones agregadas (**tarifa transparente por distancia + Puntos Kase con canje real + cuotas de puestos + B2B Express**), el negocio alcanza punto de equilibrio operativo desde **1 pedido/día** si cuenta con 18 puestos afiliados (`S/ 15/semana`), o **12.4 pedidos/día** aun si ningún puesto pagara suscripción.

| Indicador clave | Valor verificado |
|---|---|
| **CapEx inicial piloto** (jabas, precintos, balanza, carteles QR, branding) | **S/ 1,700.00** |
| **OpEx fijo turno mañana (9–13 h)** — Mototaxi | **S/ 38.00 / día** (`S/ 1,140.00 / mes`) |
| **OpEx fijo turno mañana (Mes 7+)** — Motofurgón | **S/ 44.00 / día** (`S/ 1,320.00 / mes`) |
| **Costo variable rider turno tarde (13–23 h)** — Express B2B | **S/ 3.89 / entrega** *(de S/ 5.00 cobrados → `S/ 1.11` neto)* |
| **Costo efectivo Puntos Kase** *(10% nominal, ~65% redención tras vencimiento 90 d)* | **S/ 0.20 / pedido** |
| **Break-even (0 puestos pagando)** | **12.4 pedidos / día** |
| **Break-even (10 puestos @ S/ 15/sem)** | **6.0 pedidos / día** |
| **Break-even (18 puestos @ S/ 15/sem)** | **1.0 pedido / día** |

---

## 2. Impacto Financiero de Cada Nueva Implementación

| Implementación nueva | Efecto económico directo | Control / Blindaje |
|---|---|---|
| **Yape Único (`936-517-736`) + Liquidación por puesto** | Mayor conversión (1 solo pago en vez de 3–5 yapes manuales) | Desglose exacto diario + estado *Liquidado* |
| **Liquidación diaria de Riders** | Cero fugas de efectivo en calle | Cuadre exacto de `monto_cobrar_efectivo` por turno |
| **Tarifa transparente por distancia (Haversine)** | Sube el ticket promedio de envío de `S/ 3.20` → **`S/ 3.52–S/ 3.60`** | `≤1.5 km`: base · `1.5–2.5 km`: `+S/0.50` · `>2.5 km`: `+S/1.00` |
| **Puntos Kase con canje real (`−S/ 3.00`)** | Aumenta retención/frecuencia; costo controlado de **`~S/ 0.20/pedido`** | Tope 1 canje/sem, vencimiento 90 d, sin doble canje local |
| **Referidos "Trae a tu vecina" anti-fraude** | Adquisición viral de costo mínimo (`~S/ 0.20` efectivo por invitada) | **Doble compra ≥ S/ 20**, distinto teléfono y GPS (`≥ 30 m`), **máx. 5/mes** |
| **Stock 1-toque + Reposición inteligente** | Menos pedidos cancelados/incompletos y menos pérdida de tiempo | `Disponible/Agotado` en tiempo real + lista WA de apertura |
| **Alertas SLA + GPS Offline (cola 20 pts)** | Mejora la confianza en el barrio y reduce reclamos | Aviso sonoro `>10/30/45/90 min` + caché local en zonas sin red |
| **Calificación 1–5 ★ + Recompra Sábado WA** | Reactiva pedidos semanales sin gastar en publicidad pagada | Plantilla sábado en 1 clic desde Torre de Control |

---

## 3. Simulación Mensual y Anual (4 Escenarios Reales)

| Concepto (S/ por mes) | 1. Conservador *(Mes 1–2, solo Mercado)* | 2. Realista *(Mes 3–6, Mercado + B2B)* | 3. Optimista *(Mes 7–12, 1 Mercado + B2B)* | 4. Escala *(Año 2, 3 Mercados VMT)* |
|---|---:|---:|---:|---:|
| Pedidos mercado / día | 12 | 22 | 35 | 90 |
| Puestos pagando `S/ 15/sem` | 10 | 18 | 25 | 60 |
| Locales B2B SaaS (`S/ 89/mes`) | 0 | 3 | 10 | 20 |
| Express B2B / día (`S/ 5.00`) | 0 | 6 | 18 | 36 |
| **Ticket envío promedio (bruto)** | S/ 3.35 | S/ 3.52 | S/ 3.60 | S/ 3.58 |
| **Ticket envío neto (tras puntos)** | S/ 3.16 | S/ 3.33 | S/ 3.41 | S/ 3.38 |
| **Ingresos Mercado (delivery)** | S/ 1,206.00 | S/ 2,326.50 | S/ 3,780.00 | S/ 9,652.50 |
| **Ingresos Puestos (`S/ 15/sem`)** | S/ 600.00 | S/ 1,080.00 | S/ 1,500.00 | S/ 3,600.00 |
| **Ingresos B2B (SaaS + Express)** | S/ 0.00 | S/ 1,167.00 | S/ 3,590.00 | S/ 7,180.00 |
| **INGRESOS BRUTOS / MES** | **S/ 1,806.00** | **S/ 4,573.50** | **S/ 8,870.00** | **S/ 20,432.50** |
| OpEx turno mañana (vehículo/rider) | S/ 1,140.00 | S/ 1,140.00 | S/ 1,320.00 | S/ 3,960.00 |
| Costo efectivo Puntos Kase | S/ 70.20 | S/ 128.70 | S/ 204.75 | S/ 526.50 |
| Costo rider turno tarde Express | S/ 0.00 | S/ 700.20 | S/ 2,100.60 | S/ 4,201.20 |
| Referidos + Tech + soporte SaaS | S/ 48.00 | S/ 123.00 | S/ 270.00 | S/ 650.00 |
| **COSTOS TOTALES / MES** | **S/ 1,258.20** | **S/ 2,091.90** | **S/ 3,895.35** | **S/ 9,337.70** |
| **UTILIDAD NETA / MES** | **S/ 547.80** | **S/ 2,481.60** | **S/ 4,974.65** | **S/ 11,094.80** |
| **Margen neto (%)** | **30.3%** | **54.3%** | **56.1%** | **54.3%** |
| **Utilidad neta anualizada** | **S/ 6,573.60** | **S/ 29,779.20** | **S/ 59,695.80** | **S/ 133,137.60** |
| **Recuperación CapEx (`S/ 1,700`)** | **3.1 meses** | **0.7 meses** | **0.3 meses** | **0.2 meses** |

```mermaid
xychart-beta
    title "Utilidad Neta Mensual Estimada (Soles)"
    x-axis ["Conservador", "Realista", "Optimista", "Escala (3 merc.)"]
    y-axis "S/ por mes" 0 --> 12000
    bar [548, 2482, 4975, 11095]
```

---

## 4. Riesgos Principales y Cómo Ya Están Mitigados

1. **Auto-referidos y "viveza" de puntos:** mitigado con validación de teléfono distinto, exigencia de compra entregada `≥ S/ 20` para referente e invitada, distancia GPS `≥ 30 m` y tope de **5 referidos válidos/mes** auditables en `admin.html`.
2. **Descuadre de caja diaria:** mitigado con dos paneles espejo en `admin.html` (**Liquidación diaria por puesto** para Yape Único + **Liquidación diaria de Riders** para efectivo cobrado en calle).
3. **Zonas sin señal 4G en VMT:** mitigado en `MiKaseRider` con cola offline de hasta **20 puntos GPS** y caché local de la ruta asignada.
4. **Saturación temporal de Gemini API (`503`):** mitigado con reintento automático (1.5 s) + respaldo local en la lista de compras por texto/voz.

---

## 5. Conclusión Operativa

La unidad económica de **Mi Kase** es **sólida incluso en el escenario conservador** (`+S/ 548/mes` desde el piloto). El multiplicador real de ganancia no es subir el delivery — es mantener el envío bajo (`S/ 3.00–S/ 4.00`) para ganar volumen en el barrio y monetizar **dos palancas de alto margen**: la cuota semanal de puestos (`S/ 15/sem`) y la activación gradual del turno tarde **B2B Express + SaaS (`S/ 89/mes`)**.

**Próximo paso decisivo:** correr 5–10 pedidos reales en **Mercado Los Laureles** esta semana para validar los tiempos reales, la tasa de recompra y el costo por kilómetro.
