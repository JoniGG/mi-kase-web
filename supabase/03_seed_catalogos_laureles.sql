-- =========================================================================
-- Mi Kase — Semilla Idempotente de Catálogos (Mercado Los Laureles)
-- Proyecto Supabase: mi-kase-core
-- Seguro de re-ejecutar: NO duplica productos si ya existen por nombre.
-- Columnas verificadas: comercio_id, nombre, unidad, precio, descripcion, disponible
-- =========================================================================

-- 1) ABARROTES (ej. Abarrotes María)
INSERT INTO public.productos (comercio_id, nombre, unidad, precio, descripcion, disponible)
SELECT c.id, v.nombre, v.unidad, v.precio, v.descripcion, true
FROM public.comercios c
CROSS JOIN (VALUES
  ('Arroz extra costeño', '1 kg', 4.80, 'Grano entero selecto'),
  ('Azúcar rubia nacional', '1 kg', 4.00, 'Empaque limpio'),
  ('Aceite vegetal Primor', '1 L', 8.50, 'Botella clásica'),
  ('Leche evaporada Gloria', '1 lata', 4.20, 'Lata azul grande'),
  ('Fideos tallarín / spaghetti', '500 g', 3.50, 'Paquete familiar'),
  ('Atún en filete', '1 lata', 6.00, 'Conserva en aceite'),
  ('Lentejas / frejol canario', '1 kg', 7.80, 'Menestra seleccionada'),
  ('Avena en hojuelas', '500 g', 4.50, 'Rendidora para desayuno'),
  ('Sal marina yodada', '1 kg', 2.00, 'Bolsa clásica')
) AS v(nombre, unidad, precio, descripcion)
WHERE (lower(coalesce(c.rubro, '')) LIKE '%abarrote%' OR lower(coalesce(c.rubro, '')) LIKE '%bodega%' OR lower(c.nombre) LIKE '%abarrote%')
  AND NOT EXISTS (
    SELECT 1 FROM public.productos p
    WHERE p.comercio_id = c.id AND lower(p.nombre) = lower(v.nombre)
  );

-- 2) CARNES Y POLLO (ej. Carnes Don Pepe)
INSERT INTO public.productos (comercio_id, nombre, unidad, precio, descripcion, disponible)
SELECT c.id, v.nombre, v.unidad, v.precio, v.descripcion, true
FROM public.comercios c
CROSS JOIN (VALUES
  ('Bistec de res suave', '1 kg', 26.00, 'Corte fresco del día'),
  ('Pechuga de pollo', '1 kg', 16.50, 'Sin menudencia, limpia'),
  ('Pollo entero eviscerado', '1 kg', 11.50, 'Fresco de granja'),
  ('Carne molida especial', '1/2 kg', 12.00, 'Molida al momento'),
  ('Chuleta de cerdo', '1 kg', 18.00, 'Fresca seleccionada'),
  ('Pierna con encuentro', '1 kg', 12.50, 'Ideal para guisos'),
  ('Alitas de pollo', '1 kg', 13.00, 'Limpias y frescas'),
  ('Hueso manzano / pecho', '1 kg', 8.00, 'Para caldo o sopa')
) AS v(nombre, unidad, precio, descripcion)
WHERE (lower(coalesce(c.rubro, '')) LIKE '%carne%' OR (lower(coalesce(c.rubro, '')) LIKE '%pollo%' AND c.tipo <> 'local_b2b'))
  AND NOT EXISTS (
    SELECT 1 FROM public.productos p
    WHERE p.comercio_id = c.id AND lower(p.nombre) = lower(v.nombre)
  );

-- 3) HUEVOS Y LÁCTEOS (ej. Huevos La Granja)
INSERT INTO public.productos (comercio_id, nombre, unidad, precio, descripcion, disponible)
SELECT c.id, v.nombre, v.unidad, v.precio, v.descripcion, true
FROM public.comercios c
CROSS JOIN (VALUES
  ('Huevos pardos grandes', '1 kg', 9.50, '16 unid. aprox.'),
  ('Java de huevos (30 unid.)', '1 java', 17.50, 'Bandeja completa'),
  ('Media java (15 unid.)', '15 unid', 9.00, 'Huevo fresco del día'),
  ('Huevos de codorniz', '24 unid', 6.50, 'Estuche fresco'),
  ('Huevos rosados de corral', '1 kg', 11.50, 'Yema intensa'),
  ('Mantequilla con sal', '200 g', 8.80, 'Barra clásica'),
  ('Queso fresco serrano', '1/2 kg', 16.00, 'Bajo en sal'),
  ('Leche evaporada Gloria', '1 lata', 4.20, 'Lata azul grande')
) AS v(nombre, unidad, precio, descripcion)
WHERE (lower(coalesce(c.rubro, '')) LIKE '%huevo%' OR lower(coalesce(c.rubro, '')) LIKE '%avicola%' OR lower(c.nombre) LIKE '%huevo%')
  AND NOT EXISTS (
    SELECT 1 FROM public.productos p
    WHERE p.comercio_id = c.id AND lower(p.nombre) = lower(v.nombre)
  );

-- 4) VERDURAS
INSERT INTO public.productos (comercio_id, nombre, unidad, precio, descripcion, disponible)
SELECT c.id, v.nombre, v.unidad, v.precio, v.descripcion, true
FROM public.comercios c
CROSS JOIN (VALUES
  ('Papa amarilla', '1 kg', 4.50, 'Harinada fresca'),
  ('Papa blanca Yungay', '1 kg', 3.00, 'Para freír o sancochar'),
  ('Cebolla roja', '1 kg', 3.80, 'Firme de primera'),
  ('Tomate italiano', '1 kg', 4.00, 'Maduro para ensalada'),
  ('Zanahoria fresca', '1 kg', 3.20, 'Dulce seleccionada'),
  ('Limón sutil', '1 kg', 6.00, 'Jugoso del norte'),
  ('Culantro + perejil', '1 atado', 1.50, 'Atado fresco'),
  ('Brócoli / coliflor', '1 unid', 4.50, 'Pieza fresca')
) AS v(nombre, unidad, precio, descripcion)
WHERE lower(coalesce(c.rubro, '')) LIKE '%verdura%'
  AND NOT EXISTS (
    SELECT 1 FROM public.productos p
    WHERE p.comercio_id = c.id AND lower(p.nombre) = lower(v.nombre)
  );

-- 5) FRUTAS
INSERT INTO public.productos (comercio_id, nombre, unidad, precio, descripcion, disponible)
SELECT c.id, v.nombre, v.unidad, v.precio, v.descripcion, true
FROM public.comercios c
CROSS JOIN (VALUES
  ('Plátano de seda', '1 mano', 4.50, 'Mano madura'),
  ('Manzana delicia / Israel', '1 kg', 6.00, 'Crujiente fresca'),
  ('Mandarina sin pepa', '1 kg', 5.50, 'Dulce de estación'),
  ('Papaya madura', '1 kg', 6.50, 'Ideal para jugo'),
  ('Palta fuerte', '1 kg', 11.00, 'Lista para mesa'),
  ('Naranja de jugo', '1 kg', 4.00, 'Dulce jugosa'),
  ('Fresa seleccionada', '1/2 kg', 7.50, 'Canastilla fresca'),
  ('Piña golden', '1 unid', 8.00, 'Dulce y jugosa')
) AS v(nombre, unidad, precio, descripcion)
WHERE lower(coalesce(c.rubro, '')) LIKE '%fruta%'
  AND NOT EXISTS (
    SELECT 1 FROM public.productos p
    WHERE p.comercio_id = c.id AND lower(p.nombre) = lower(v.nombre)
  );

-- 6) LOCALES B2B / POLLERÍAS
INSERT INTO public.productos (comercio_id, nombre, unidad, precio, descripcion, disponible)
SELECT c.id, v.nombre, v.unidad, v.precio, v.descripcion, true
FROM public.comercios c
CROSS JOIN (VALUES
  ('Pollo a la brasa + papas + ensalada + cremas', '1 pollo', 64.00, 'Familiar completo'),
  ('1/2 Pollo a la brasa + chaufa + cremas', '1 combo', 38.00, 'Para 2 personas'),
  ('1/4 Pollo a la brasa + papas + cremas', '1 combo', 22.00, 'Personal clásico'),
  ('Arroz chaufa de pollo', '1 plato', 18.00, 'Porción generosa'),
  ('Papas fritas nativas', '1 porción', 10.00, 'Papas crocantes'),
  ('Tequeños con guacamole', '6 unid', 14.00, 'Crocantes del momento'),
  ('Inca Kola / Coca-Cola', '1.5 L', 11.00, 'Botella helada familiar'),
  ('Alitas BBQ / broaster', '6 unid', 20.00, 'Con papas fritas')
) AS v(nombre, unidad, precio, descripcion)
WHERE (c.tipo = 'local_b2b' OR lower(coalesce(c.rubro, '')) LIKE '%poller%')
  AND NOT EXISTS (
    SELECT 1 FROM public.productos p
    WHERE p.comercio_id = c.id AND lower(p.nombre) = lower(v.nombre)
  );

-- 7) Verificar cuántos productos tiene cada comercio tras la carga
SELECT c.nombre AS comercio, c.rubro, COUNT(p.id) AS total_productos
FROM public.comercios c
LEFT JOIN public.productos p ON p.comercio_id = c.id
GROUP BY c.id, c.nombre, c.rubro
ORDER BY c.nombre;
