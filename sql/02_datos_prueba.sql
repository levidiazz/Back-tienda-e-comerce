-- =====================================================================
-- DATOS DE PRUEBA AMPLIADOS (ejecutar después de 01_esquema.sql)
-- =====================================================================

UPDATE productos SET descripcion = 'Lona resistente, suela de hule' WHERE sku = 'CALZ-001';
UPDATE variantes_producto SET color = 'Verde' WHERE sku = 'CALZ-001' AND color = 'Blanco';

INSERT INTO categorias (nombre, descripcion) VALUES
('Deportes', 'Artículos para hacer ejercicio y practicar deporte'),
('Belleza y cuidado personal', 'Cuidado de la piel y del cabello'),
('Artesanías', 'Piezas hechas a mano por artesanos de Oaxaca');

INSERT INTO subcategorias (id_categoria, nombre, descripcion) VALUES
(1, 'Accesorios', 'Cargadores, teclados y más'),
(2, 'Sudaderas y chamarras', 'Prendas para el frío'),
(2, 'Pantalones', 'Jeans y pantalones'),
(2, 'Huipiles y blusas', 'Prendas bordadas a mano'),
(3, 'Decoración', 'Macetas y adornos'),
(3, 'Blancos', 'Toallas y cobijas'),
(4, 'Sandalias y huaraches', 'Calzado abierto'),
(4, 'Botas', 'Botas de piel'),
(5, 'Chocolate y dulces', 'Chocolate de mesa y dulces típicos'),
(5, 'Despensa oaxaqueña', 'Mole, chapulines y miel'),
(7, 'Fitness', 'Entrenamiento en casa'),
(7, 'Deportes de equipo', 'Balones y accesorios'),
(8, 'Cuidado de la piel', 'Jabones, cremas y protector solar'),
(8, 'Cuidado del cabello', 'Shampoo y tratamientos'),
(9, 'Alebrijes', 'Figuras talladas y pintadas a mano'),
(9, 'Barro negro', 'Piezas de San Bartolo Coyotepec'),
(9, 'Textiles', 'Tapetes de lana de Teotitlán del Valle');

INSERT INTO proveedores (razon_social, rfc, contacto, telefono, email) VALUES
('Accesorios Digitales MX SA de CV', 'ADM070707MN7', 'Iván Castro', '5550000060', 'ventas@accdigitales.mx'),
('Deportes Antequera SA de CV', 'DAN080808OP8', 'Rocío Pineda', '9510000070', 'contacto@depantequera.mx'),
('Belleza Natural del Sur SA de CV', 'BNS090909QR9', 'Fernanda Ríos', '9510000080', 'pedidos@bellezasur.mx'),
('Artesanos Unidos de Oaxaca SC', 'AUO100101ST1', 'Isidro Mendoza', '9510000090', 'artesanos@unidosoax.mx'),
('Dulces Tradicionales de Oaxaca SA de CV', 'DTO110202UV2', 'Guadalupe Matus', '9510000100', 'ventas@dulcesoax.mx');

INSERT INTO productos (sku, id_proveedor, nombre, descripcion, precio, precio_oferta, tipo_opciones, stock, requiere_envio, solo_mayores) VALUES
('ELEC-006', 7, 'Teclado mecánico inalámbrico', 'Switches rojos, retroiluminado, Bluetooth y USB-C', 1199.00, 949.00, 'ninguna', 30, TRUE, FALSE),
('ELEC-007', 7, 'Smartwatch deportivo', 'Monitor de ritmo cardiaco, GPS y 7 días de batería', 1899.00, NULL, 'capacidad', 0, TRUE, FALSE),
('ELEC-008', 7, 'Power bank 20,000 mAh', 'Carga rápida de 22.5 W, dos puertos USB', 549.00, NULL, 'ninguna', 60, TRUE, FALSE),
('ELEC-009', 1, 'Monitor 24 pulgadas Full HD', 'Panel IPS, 75 Hz, entradas HDMI y VGA', 2799.00, 2399.00, 'ninguna', 12, TRUE, FALSE),
('ELEC-010', 1, 'Tablet 10 pulgadas', 'Pantalla HD, 4 GB RAM, ideal para clases en línea', 3499.00, NULL, 'capacidad', 0, TRUE, FALSE),
('ELEC-011', 7, 'Cargador rápido USB-C 30 W', 'Compatible con celulares y tablets', 299.00, NULL, 'ninguna', 3, TRUE, FALSE),
('ELEC-012', 1, 'Cámara web Full HD', 'Micrófono integrado, clip para monitor', 699.00, NULL, 'ninguna', 2, TRUE, FALSE),
('ROPA-003', 2, 'Sudadera con capucha gris', 'Algodón afelpado, bolsa canguro', 549.00, NULL, 'talla', 0, TRUE, FALSE),
('ROPA-004', 2, 'Huipil bordado de Oaxaca', 'Bordado a mano con flores de colores, manta de algodón', 1250.00, 1090.00, 'talla', 0, TRUE, FALSE),
('ROPA-005', 2, 'Jeans corte recto', 'Mezclilla azul de 12 oz', 699.00, NULL, 'talla', 0, TRUE, FALSE),
('ROPA-006', 2, 'Chamarra de mezclilla', 'Mezclilla clásica con botones metálicos', 899.00, 749.00, 'talla', 0, TRUE, FALSE),
('ROPA-007', 2, 'Blusa de manta bordada', 'Manta fresca con bordado en punto de cruz', 480.00, NULL, 'talla', 0, TRUE, FALSE),
('CALZ-002', 4, 'Huaraches de piel artesanales', 'Piel curtida y tejida a mano, suela de hule', 520.00, NULL, 'numero', 0, TRUE, FALSE),
('CALZ-003', 4, 'Botas de piel café', 'Piel genuina, suela antiderrapante', 1599.00, 1299.00, 'numero', 0, TRUE, FALSE),
('CALZ-004', 4, 'Tenis para correr', 'Malla transpirable y amortiguación ligera', 1199.00, NULL, 'numero', 0, TRUE, FALSE),
('CALZ-005', 4, 'Sandalias de playa', 'Hule suave, secado rápido', 199.00, NULL, 'numero', 0, TRUE, FALSE),
('HOG-003', 3, 'Juego de toallas de algodón', '3 piezas: baño, manos y cara', 459.00, NULL, 'ninguna', 40, TRUE, FALSE),
('HOG-004', 3, 'Cobija tejida', 'Tejido grueso de punto, 150 x 200 cm', 699.00, NULL, 'ninguna', 18, TRUE, FALSE),
('HOG-005', 3, 'Taza de cerámica artesanal', '350 ml, apta para microondas', 149.00, NULL, 'ninguna', 80, TRUE, FALSE),
('HOG-006', 3, 'Set de cuchillos de cocina', '5 cuchillos de acero inoxidable con base de madera', 899.00, 749.00, 'ninguna', 15, TRUE, FALSE),
('HOG-007', 3, 'Maceta de barro', 'Barro rojo de 20 cm con plato', 189.00, NULL, 'ninguna', 35, TRUE, FALSE),
('HOG-008', 3, 'Foco LED inteligente', 'Wi-Fi, 16 millones de colores, control por app', 249.00, NULL, 'ninguna', 50, TRUE, FALSE),
('HOG-009', 3, 'Cafetera de prensa francesa', 'Vidrio templado de 600 ml', 389.00, NULL, 'ninguna', 22, TRUE, FALSE),
('ALIM-002', 11, 'Chocolate de mesa de Oaxaca', 'Cacao, azúcar, almendra y canela; molido en piedra', 95.00, NULL, 'presentacion', 0, TRUE, FALSE),
('ALIM-003', 11, 'Mole negro en pasta', 'Receta tradicional oaxaqueña, rinde 8 porciones', 210.00, NULL, 'presentacion', 0, TRUE, FALSE),
('ALIM-004', 5, 'Chapulines tostados 100 g', 'Con limón y sal de gusano', 120.00, NULL, 'ninguna', 25, TRUE, FALSE),
('ALIM-005', 5, 'Miel de abeja orgánica 500 g', 'Miel multiflora de la Sierra Norte', 160.00, NULL, 'ninguna', 30, TRUE, FALSE),
('BEB-002', 5, 'Mezcal tobalá 750 ml', 'Maguey silvestre, joven, 45% Alc. Vol.', 1250.00, NULL, 'ninguna', 10, TRUE, TRUE),
('DEP-001', 8, 'Tapete de yoga', 'Antiderrapante, 6 mm de grosor', 399.00, NULL, 'ninguna', 40, TRUE, FALSE),
('DEP-002', 8, 'Mancuernas ajustables 10 kg', 'Par de mancuernas con discos intercambiables', 1299.00, 1099.00, 'ninguna', 10, TRUE, FALSE),
('DEP-003', 8, 'Balón de fútbol', 'Tamaño 5, cosido a máquina', 349.00, NULL, 'ninguna', 45, TRUE, FALSE),
('DEP-004', 8, 'Botella térmica 1 L', 'Acero inoxidable, mantiene frío 24 h', 279.00, NULL, 'ninguna', 60, TRUE, FALSE),
('DEP-005', 8, 'Cuerda para saltar', 'Cable de acero con rodamientos', 149.00, NULL, 'ninguna', 70, TRUE, FALSE),
('BEL-001', 9, 'Jabón artesanal de avena', 'Hecho a mano, 120 g', 85.00, NULL, 'ninguna', 100, TRUE, FALSE),
('BEL-002', 9, 'Crema hidratante facial 50 ml', 'Con aloe vera y vitamina E', 289.00, 239.00, 'ninguna', 35, TRUE, FALSE),
('BEL-003', 9, 'Shampoo de romero 500 ml', 'Fortalece el cabello, sin sulfatos', 179.00, NULL, 'ninguna', 40, TRUE, FALSE),
('BEL-004', 9, 'Protector solar FPS 50', 'Resistente al agua, 120 ml', 329.00, NULL, 'ninguna', 4, TRUE, FALSE),
('ART-001', 10, 'Alebrije de jaguar', 'Tallado en copal y pintado a mano, 30 cm', 1450.00, NULL, 'ninguna', 6, TRUE, FALSE),
('ART-002', 10, 'Alebrije de colibrí', 'Pieza pequeña de 12 cm', 480.00, NULL, 'ninguna', 15, TRUE, FALSE),
('ART-003', 10, 'Jarrón de barro negro', 'Barro negro bruñido de San Bartolo Coyotepec', 890.00, NULL, 'ninguna', 9, TRUE, FALSE),
('ART-004', 10, 'Tapete de lana de Teotitlán', 'Lana teñida con tintes naturales, 120 x 180 cm', 2350.00, 1990.00, 'ninguna', 5, TRUE, FALSE),
('DIG-200', 6, 'Tarjeta de regalo $200', 'Código que se envía por correo', 200.00, NULL, 'ninguna', 999, FALSE, FALSE);

INSERT INTO variantes_producto (sku, talla, color, capacidad, presentacion, precio_extra, stock) VALUES
('ELEC-007', NULL, 'Negro', '41 mm', NULL, 0.00, 12),
('ELEC-007', NULL, 'Rosa', '41 mm', NULL, 0.00, 8),
('ELEC-007', NULL, 'Negro', '45 mm', NULL, 300.00, 6),
('ELEC-010', NULL, NULL, '64 GB', NULL, 0.00, 10),
('ELEC-010', NULL, NULL, '128 GB', NULL, 800.00, 6),
('ROPA-003', 'CH', NULL, NULL, NULL, 0.00, 15),
('ROPA-003', 'M', NULL, NULL, NULL, 0.00, 25),
('ROPA-003', 'G', NULL, NULL, NULL, 0.00, 20),
('ROPA-003', 'XG', NULL, NULL, NULL, 0.00, 6),
('ROPA-004', 'CH', NULL, NULL, NULL, 0.00, 6),
('ROPA-004', 'M', NULL, NULL, NULL, 0.00, 9),
('ROPA-004', 'G', NULL, NULL, NULL, 0.00, 4),
('ROPA-005', '28', NULL, NULL, NULL, 0.00, 10),
('ROPA-005', '30', NULL, NULL, NULL, 0.00, 18),
('ROPA-005', '32', NULL, NULL, NULL, 0.00, 15),
('ROPA-005', '34', NULL, NULL, NULL, 0.00, 7),
('ROPA-006', 'CH', NULL, NULL, NULL, 0.00, 5),
('ROPA-006', 'M', NULL, NULL, NULL, 0.00, 10),
('ROPA-006', 'G', NULL, NULL, NULL, 0.00, 8),
('ROPA-007', 'CH', NULL, NULL, NULL, 0.00, 12),
('ROPA-007', 'M', NULL, NULL, NULL, 0.00, 14),
('ROPA-007', 'G', NULL, NULL, NULL, 0.00, 0),
('CALZ-002', '23', 'Café', NULL, NULL, 0.00, 6),
('CALZ-002', '24', 'Café', NULL, NULL, 0.00, 8),
('CALZ-002', '25', 'Café', NULL, NULL, 0.00, 10),
('CALZ-002', '26', 'Café', NULL, NULL, 0.00, 7),
('CALZ-002', '27', 'Café', NULL, NULL, 0.00, 4),
('CALZ-003', '25', 'Café', NULL, NULL, 0.00, 4),
('CALZ-003', '26', 'Café', NULL, NULL, 0.00, 6),
('CALZ-003', '27', 'Café', NULL, NULL, 0.00, 5),
('CALZ-003', '28', 'Café', NULL, NULL, 0.00, 3),
('CALZ-004', '25', 'Gris', NULL, NULL, 0.00, 8),
('CALZ-004', '26', 'Gris', NULL, NULL, 0.00, 10),
('CALZ-004', '27', 'Gris', NULL, NULL, 0.00, 9),
('CALZ-004', '28', 'Gris', NULL, NULL, 0.00, 5),
('CALZ-005', '24', 'Azul', NULL, NULL, 0.00, 15),
('CALZ-005', '25', 'Azul', NULL, NULL, 0.00, 20),
('CALZ-005', '26', 'Azul', NULL, NULL, 0.00, 18),
('CALZ-005', '27', 'Azul', NULL, NULL, 0.00, 12),
('ALIM-002', NULL, NULL, NULL, '250 g', 0.00, 40),
('ALIM-002', NULL, NULL, NULL, '500 g', 85.00, 25),
('ALIM-002', NULL, NULL, NULL, '1 kg', 160.00, 10),
('ALIM-003', NULL, NULL, NULL, '250 g', 0.00, 30),
('ALIM-003', NULL, NULL, NULL, '500 g', 170.00, 18);

INSERT INTO producto_subcategoria (sku, id_subcategoria) VALUES
('ELEC-006', 11),
('ELEC-006', 1),
('ELEC-007', 11),
('ELEC-008', 11),
('ELEC-009', 1),
('ELEC-010', 1),
('ELEC-011', 11),
('ELEC-011', 7),
('ELEC-012', 1),
('ROPA-003', 12),
('ROPA-004', 14),
('ROPA-005', 13),
('ROPA-006', 12),
('ROPA-007', 14),
('CALZ-002', 17),
('CALZ-003', 18),
('CALZ-004', 6),
('CALZ-005', 17),
('HOG-003', 16),
('HOG-004', 16),
('HOG-005', 4),
('HOG-006', 4),
('HOG-007', 15),
('HOG-008', 5),
('HOG-009', 4),
('ALIM-002', 19),
('ALIM-003', 20),
('ALIM-004', 20),
('ALIM-005', 20),
('BEB-002', 9),
('DEP-001', 21),
('DEP-002', 21),
('DEP-003', 22),
('DEP-004', 21),
('DEP-005', 21),
('BEL-001', 23),
('BEL-002', 23),
('BEL-003', 24),
('BEL-004', 23),
('ART-001', 25),
('ART-002', 25),
('ART-003', 26),
('ART-003', 15),
('ART-004', 27),
('ART-004', 15),
('DIG-200', 10);

INSERT INTO usuarios (id_rol, nombre, apellidos, email, password_hash, telefono, fecha_nacimiento, fecha_registro, activo) VALUES
(3, 'Fernanda', 'Cruz Matías', 'fernanda@correo.com', 'pendiente', '9512200101', '1996-04-12', NOW() - INTERVAL '300 days', TRUE),
(3, 'Ricardo', 'Morales Vásquez', 'ricardo@correo.com', 'pendiente', '9512200102', '1989-09-03', NOW() - INTERVAL '280 days', TRUE),
(3, 'Valeria', 'Luna Sosa', 'valeria@correo.com', 'pendiente', '5512200103', '2000-12-21', NOW() - INTERVAL '250 days', TRUE),
(3, 'Miguel', 'Ángeles Torres', 'miguel@correo.com', 'pendiente', '3312200104', '1993-06-08', NOW() - INTERVAL '230 days', TRUE),
(3, 'Daniela', 'Reyes Guzmán', 'daniela@correo.com', 'pendiente', '9512200105', '1999-02-17', NOW() - INTERVAL '200 days', TRUE),
(3, 'Jorge', 'Martínez Olivera', 'jorge@correo.com', 'pendiente', '2222200106', '1985-11-25', NOW() - INTERVAL '190 days', TRUE),
(3, 'Sofía', 'Jiménez Bautista', 'sofia@correo.com', 'pendiente', '9512200107', '2002-08-30', NOW() - INTERVAL '160 days', TRUE),
(3, 'Alejandro', 'Vargas Ruiz', 'alejandro@correo.com', 'pendiente', '8112200108', '1991-03-05', NOW() - INTERVAL '140 days', TRUE),
(3, 'Paola', 'Hernández Cortés', 'paola@correo.com', 'pendiente', '9512200109', '1997-07-14', NOW() - INTERVAL '120 days', TRUE),
(3, 'Emilio', 'Salazar Pacheco', 'emilio@correo.com', 'pendiente', '9512200110', '1994-01-29', NOW() - INTERVAL '95 days', TRUE),
(3, 'Camila', 'Ortiz Mendoza', 'camila@correo.com', 'pendiente', '5512200111', '2003-05-11', NOW() - INTERVAL '70 days', TRUE),
(3, 'Diego', 'López Aquino', 'diego@correo.com', 'pendiente', '9512200112', '2010-10-10', NOW() - INTERVAL '40 days', TRUE),
(3, 'Roberto', 'Castillo Ramos', 'roberto@correo.com', 'pendiente', '9512200113', '1982-12-01', NOW() - INTERVAL '20 days', FALSE),
(3, 'Andrea', 'Santos Velasco', 'andrea@correo.com', 'pendiente', '9512200114', '1998-09-19', NOW() - INTERVAL '6 days', TRUE);

INSERT INTO direcciones (id_usuario, calle, numero, colonia, ciudad, estado, codigo_postal, referencias, es_principal) VALUES
((SELECT id_usuario FROM usuarios WHERE email = 'fernanda@correo.com'), 'Calle de Abasolo', '210', 'Centro', 'Oaxaca de Juárez', 'Oaxaca', '68000', 'Portón verde', TRUE),
((SELECT id_usuario FROM usuarios WHERE email = 'ricardo@correo.com'), 'Av. Ferrocarril', '415', 'Ex Marquesado', 'Oaxaca de Juárez', 'Oaxaca', '68030', NULL, TRUE),
((SELECT id_usuario FROM usuarios WHERE email = 'ricardo@correo.com'), 'Calle 5 de Mayo', '12', 'Centro', 'Santa Cruz Xoxocotlán', 'Oaxaca', '71230', 'Negocio de abarrotes', FALSE),
((SELECT id_usuario FROM usuarios WHERE email = 'valeria@correo.com'), 'Av. Insurgentes Sur', '1450', 'Del Valle', 'Ciudad de México', 'Ciudad de México', '03100', 'Depto 302', TRUE),
((SELECT id_usuario FROM usuarios WHERE email = 'miguel@correo.com'), 'Av. Chapultepec', '88', 'Americana', 'Guadalajara', 'Jalisco', '44160', NULL, TRUE),
((SELECT id_usuario FROM usuarios WHERE email = 'daniela@correo.com'), 'Calle Morelos', '503', 'Jalatlaco', 'Oaxaca de Juárez', 'Oaxaca', '68080', 'Casa amarilla', TRUE),
((SELECT id_usuario FROM usuarios WHERE email = 'jorge@correo.com'), 'Blvd. 5 de Mayo', '2104', 'Ladrillera', 'Puebla', 'Puebla', '72530', NULL, TRUE),
((SELECT id_usuario FROM usuarios WHERE email = 'sofia@correo.com'), 'Calle Crespo', '77', 'Centro', 'Oaxaca de Juárez', 'Oaxaca', '68000', NULL, TRUE),
((SELECT id_usuario FROM usuarios WHERE email = 'alejandro@correo.com'), 'Av. Constitución', '900', 'Centro', 'Monterrey', 'Nuevo León', '64000', 'Edificio azul', TRUE),
((SELECT id_usuario FROM usuarios WHERE email = 'paola@correo.com'), 'Av. Símbolos Patrios', '610', 'Trinidad de las Huertas', 'Oaxaca de Juárez', 'Oaxaca', '68120', NULL, TRUE),
((SELECT id_usuario FROM usuarios WHERE email = 'emilio@correo.com'), 'Calle Hidalgo', '35', 'Centro', 'Tlacolula de Matamoros', 'Oaxaca', '70400', 'Junto al mercado', TRUE),
((SELECT id_usuario FROM usuarios WHERE email = 'camila@correo.com'), 'Av. Tulum', '220', 'Centro', 'Cancún', 'Quintana Roo', '77500', NULL, TRUE),
((SELECT id_usuario FROM usuarios WHERE email = 'diego@correo.com'), 'Calle Allende', '18', 'Centro', 'Oaxaca de Juárez', 'Oaxaca', '68000', NULL, TRUE),
((SELECT id_usuario FROM usuarios WHERE email = 'roberto@correo.com'), 'Av. Universidad', '120', 'Volcanes', 'Oaxaca de Juárez', 'Oaxaca', '68020', NULL, TRUE),
((SELECT id_usuario FROM usuarios WHERE email = 'andrea@correo.com'), 'Calle Armenta y López', '401', 'Centro', 'Oaxaca de Juárez', 'Oaxaca', '68000', 'Tocar el timbre 2', TRUE),
((SELECT id_usuario FROM usuarios WHERE email = 'maria@correo.com'), 'Av. Juárez', '602', 'Centro', 'Oaxaca de Juárez', 'Oaxaca', '68000', 'Oficina 4', FALSE);

-- Pedidos repartidos en los últimos dos meses
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'fernanda@correo.com'), NOW() - INTERVAL '58 days 8 hours', 'entregado', 99.00, 'Estafeta', 'EST4400000000');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'ROPA-004', (SELECT id_variante FROM variantes_producto WHERE sku = 'ROPA-004' AND talla = 'M'), 1, 1090.00), ((SELECT MAX(id_pedido) FROM pedidos), 'HOG-005', NULL, 2, 149.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 1, 1487.00, NOW() - INTERVAL '58 days 8 hours' + INTERVAL '6 minutes', 'TXN-1000 ****4242', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'ricardo@correo.com'), NOW() - INTERVAL '55 days 13 hours', 'entregado', 99.00, 'DHL', 'DHL4400007919');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'ELEC-009', NULL, 1, 2399.00), ((SELECT MAX(id_pedido) FROM pedidos), 'ELEC-006', NULL, 1, 949.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 1, 3447.00, NOW() - INTERVAL '55 days 13 hours' + INTERVAL '6 minutes', 'TXN-1001 ****1918', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'valeria@correo.com'), NOW() - INTERVAL '53 days 18 hours', 'entregado', 99.00, 'FedEx', 'FDX4400015838');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'BEL-002', NULL, 2, 239.00), ((SELECT MAX(id_pedido) FROM pedidos), 'BEL-001', NULL, 3, 85.00), ((SELECT MAX(id_pedido) FROM pedidos), 'BEL-003', NULL, 1, 179.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 2, 1011.00, NOW() - INTERVAL '53 days 18 hours' + INTERVAL '6 minutes', 'PAYID-7326OAX', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'miguel@correo.com'), NOW() - INTERVAL '50 days 11 hours', 'entregado', 99.00, 'Estafeta', 'EST4400023757');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'CALZ-004', (SELECT id_variante FROM variantes_producto WHERE sku = 'CALZ-004' AND talla = '27'), 1, 1199.00), ((SELECT MAX(id_pedido) FROM pedidos), 'DEP-004', NULL, 1, 279.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 1, 1577.00, NOW() - INTERVAL '50 days 11 hours' + INTERVAL '6 minutes', 'TXN-1003 ****4242', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'daniela@correo.com'), NOW() - INTERVAL '47 days 16 hours', 'entregado', 99.00, 'Estafeta', 'EST4400031676');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'ALIM-002', (SELECT id_variante FROM variantes_producto WHERE sku = 'ALIM-002' AND presentacion = '500 g'), 2, 180.00), ((SELECT MAX(id_pedido) FROM pedidos), 'ALIM-003', (SELECT id_variante FROM variantes_producto WHERE sku = 'ALIM-003' AND presentacion = '250 g'), 1, 210.00), ((SELECT MAX(id_pedido) FROM pedidos), 'ALIM-001', (SELECT id_variante FROM variantes_producto WHERE sku = 'ALIM-001' AND presentacion = '500 g'), 1, 330.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 2, 999.00, NOW() - INTERVAL '47 days 16 hours' + INTERVAL '6 minutes', 'PAYID-7352OAX', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'jorge@correo.com'), NOW() - INTERVAL '45 days 9 hours', 'entregado', 99.00, 'DHL', 'DHL4400039595');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'BEB-002', NULL, 1, 1250.00), ((SELECT MAX(id_pedido) FROM pedidos), 'BEB-001', NULL, 2, 650.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 1, 2649.00, NOW() - INTERVAL '45 days 9 hours' + INTERVAL '6 minutes', 'TXN-1005 ****2066', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'sofia@correo.com'), NOW() - INTERVAL '43 days 14 hours', 'entregado', 99.00, 'Estafeta', 'EST4400047514');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'ROPA-007', (SELECT id_variante FROM variantes_producto WHERE sku = 'ROPA-007' AND talla = 'CH'), 1, 480.00), ((SELECT MAX(id_pedido) FROM pedidos), 'CALZ-002', (SELECT id_variante FROM variantes_producto WHERE sku = 'CALZ-002' AND talla = '24'), 1, 520.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 1, 1099.00, NOW() - INTERVAL '43 days 14 hours' + INTERVAL '6 minutes', 'TXN-1006 ****4242', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'alejandro@correo.com'), NOW() - INTERVAL '40 days 19 hours', 'entregado', 99.00, 'FedEx', 'FDX4400055433');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'ART-001', NULL, 1, 1450.00), ((SELECT MAX(id_pedido) FROM pedidos), 'ART-003', NULL, 1, 890.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 1, 2439.00, NOW() - INTERVAL '40 days 19 hours' + INTERVAL '6 minutes', 'TXN-1007 ****2140', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'paola@correo.com'), NOW() - INTERVAL '38 days 12 hours', 'entregado', 99.00, 'Estafeta', 'EST4400063352');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'HOG-003', NULL, 1, 459.00), ((SELECT MAX(id_pedido) FROM pedidos), 'HOG-004', NULL, 1, 699.00), ((SELECT MAX(id_pedido) FROM pedidos), 'HOG-007', NULL, 2, 189.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 2, 1635.00, NOW() - INTERVAL '38 days 12 hours' + INTERVAL '6 minutes', 'PAYID-7404OAX', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'emilio@correo.com'), NOW() - INTERVAL '36 days 17 hours', 'entregado', 99.00, 'DHL', 'DHL4400071271');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'DEP-002', NULL, 1, 1099.00), ((SELECT MAX(id_pedido) FROM pedidos), 'DEP-001', NULL, 1, 399.00), ((SELECT MAX(id_pedido) FROM pedidos), 'DEP-005', NULL, 1, 149.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 1, 1746.00, NOW() - INTERVAL '36 days 17 hours' + INTERVAL '6 minutes', 'TXN-1009 ****4242', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'maria@correo.com'), NOW() - INTERVAL '34 days 10 hours', 'entregado', 99.00, 'Estafeta', 'EST4400079190');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'ROPA-003', (SELECT id_variante FROM variantes_producto WHERE sku = 'ROPA-003' AND talla = 'M'), 1, 549.00), ((SELECT MAX(id_pedido) FROM pedidos), 'ROPA-005', (SELECT id_variante FROM variantes_producto WHERE sku = 'ROPA-005' AND talla = '30'), 1, 699.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 2, 1347.00, NOW() - INTERVAL '34 days 10 hours' + INTERVAL '6 minutes', 'PAYID-7430OAX', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'carlos@correo.com'), NOW() - INTERVAL '32 days 15 hours', 'entregado', 99.00, 'Estafeta', 'EST4400087109');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'ELEC-008', NULL, 1, 549.00), ((SELECT MAX(id_pedido) FROM pedidos), 'HOG-009', NULL, 1, 389.00), ((SELECT MAX(id_pedido) FROM pedidos), 'ALIM-001', (SELECT id_variante FROM variantes_producto WHERE sku = 'ALIM-001' AND presentacion = '250 g'), 2, 180.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 1, 1397.00, NOW() - INTERVAL '32 days 15 hours' + INTERVAL '6 minutes', 'TXN-1011 ****2288', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'ana@correo.com'), NOW() - INTERVAL '30 days 8 hours', 'entregado', 99.00, 'FedEx', 'FDX4400095028');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'ART-004', NULL, 1, 1990.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 1, 2089.00, NOW() - INTERVAL '30 days 8 hours' + INTERVAL '6 minutes', 'TXN-1012 ****4242', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'camila@correo.com'), NOW() - INTERVAL '28 days 13 hours', 'entregado', 99.00, 'DHL', 'DHL4400102947');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'BEL-004', NULL, 1, 329.00), ((SELECT MAX(id_pedido) FROM pedidos), 'CALZ-005', (SELECT id_variante FROM variantes_producto WHERE sku = 'CALZ-005' AND talla = '25'), 1, 199.00), ((SELECT MAX(id_pedido) FROM pedidos), 'DEP-004', NULL, 1, 279.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 2, 906.00, NOW() - INTERVAL '28 days 13 hours' + INTERVAL '6 minutes', 'PAYID-7469OAX', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'fernanda@correo.com'), NOW() - INTERVAL '26 days 18 hours', 'entregado', 99.00, 'Estafeta', 'EST4400110866');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'ART-002', NULL, 2, 480.00), ((SELECT MAX(id_pedido) FROM pedidos), 'ALIM-005', NULL, 1, 160.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 1, 1219.00, NOW() - INTERVAL '26 days 18 hours' + INTERVAL '6 minutes', 'TXN-1014 ****2399', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'ricardo@correo.com'), NOW() - INTERVAL '24 days 11 hours', 'entregado', 99.00, 'DHL', 'DHL4400118785');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'ELEC-007', (SELECT id_variante FROM variantes_producto WHERE sku = 'ELEC-007' AND color = 'Negro' AND capacidad = '45 mm'), 1, 2199.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 1, 2298.00, NOW() - INTERVAL '24 days 11 hours' + INTERVAL '6 minutes', 'TXN-1015 ****4242', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'valeria@correo.com'), NOW() - INTERVAL '22 days 16 hours', 'entregado', 99.00, 'FedEx', 'FDX4400126704');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'ROPA-006', (SELECT id_variante FROM variantes_producto WHERE sku = 'ROPA-006' AND talla = 'M'), 1, 749.00), ((SELECT MAX(id_pedido) FROM pedidos), 'CALZ-003', (SELECT id_variante FROM variantes_producto WHERE sku = 'CALZ-003' AND talla = '25'), 1, 1299.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 1, 2147.00, NOW() - INTERVAL '22 days 16 hours' + INTERVAL '6 minutes', 'TXN-1016 ****2473', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'miguel@correo.com'), NOW() - INTERVAL '20 days 9 hours', 'entregado', 99.00, 'Estafeta', 'EST4400134623');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'ELEC-003', NULL, 1, 999.00), ((SELECT MAX(id_pedido) FROM pedidos), 'ELEC-004', NULL, 1, 899.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 2, 1997.00, NOW() - INTERVAL '20 days 9 hours' + INTERVAL '6 minutes', 'PAYID-7521OAX', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'daniela@correo.com'), NOW() - INTERVAL '18 days 14 hours', 'entregado', 99.00, 'Estafeta', 'EST4400142542');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'HOG-006', NULL, 1, 749.00), ((SELECT MAX(id_pedido) FROM pedidos), 'HOG-001', NULL, 1, 799.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 1, 1647.00, NOW() - INTERVAL '18 days 14 hours' + INTERVAL '6 minutes', 'TXN-1018 ****4242', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'paola@correo.com'), NOW() - INTERVAL '16 days 19 hours', 'entregado', 99.00, 'DHL', 'DHL4400150461');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'ALIM-004', NULL, 2, 120.00), ((SELECT MAX(id_pedido) FROM pedidos), 'ALIM-003', (SELECT id_variante FROM variantes_producto WHERE sku = 'ALIM-003' AND presentacion = '500 g'), 1, 380.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 2, 719.00, NOW() - INTERVAL '16 days 19 hours' + INTERVAL '6 minutes', 'PAYID-7547OAX', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'jorge@correo.com'), NOW() - INTERVAL '14 days 12 hours', 'enviado', 99.00, 'Estafeta', 'EST4400158380');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'ELEC-010', (SELECT id_variante FROM variantes_producto WHERE sku = 'ELEC-010' AND capacidad = '128 GB'), 1, 4299.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 1, 4398.00, NOW() - INTERVAL '14 days 12 hours' + INTERVAL '6 minutes', 'TXN-1020 ****2621', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'sofia@correo.com'), NOW() - INTERVAL '12 days 17 hours', 'enviado', 99.00, 'Estafeta', 'EST4400166299');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'DIG-500', NULL, 1, 500.00), ((SELECT MAX(id_pedido) FROM pedidos), 'ROPA-004', (SELECT id_variante FROM variantes_producto WHERE sku = 'ROPA-004' AND talla = 'CH'), 1, 1090.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 1, 1689.00, NOW() - INTERVAL '12 days 17 hours' + INTERVAL '6 minutes', 'TXN-1021 ****4242', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'alejandro@correo.com'), NOW() - INTERVAL '10 days 10 hours', 'enviado', 99.00, 'FedEx', 'FDX4400174218');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'DEP-003', NULL, 2, 349.00), ((SELECT MAX(id_pedido) FROM pedidos), 'CALZ-004', (SELECT id_variante FROM variantes_producto WHERE sku = 'CALZ-004' AND talla = '28'), 1, 1199.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 2, 1996.00, NOW() - INTERVAL '10 days 10 hours' + INTERVAL '6 minutes', 'PAYID-7586OAX', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'emilio@correo.com'), NOW() - INTERVAL '8 days 15 hours', 'enviado', 99.00, 'DHL', 'DHL4400182137');
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'ART-002', NULL, 1, 480.00), ((SELECT MAX(id_pedido) FROM pedidos), 'HOG-005', NULL, 4, 149.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 1, 1175.00, NOW() - INTERVAL '8 days 15 hours' + INTERVAL '6 minutes', 'TXN-1023 ****2732', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'andrea@correo.com'), NOW() - INTERVAL '6 days 8 hours', 'pagado', 99.00, NULL, NULL);
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'BEL-002', NULL, 1, 239.00), ((SELECT MAX(id_pedido) FROM pedidos), 'BEL-001', NULL, 2, 85.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 2, 508.00, NOW() - INTERVAL '6 days 8 hours' + INTERVAL '6 minutes', 'PAYID-7612OAX', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'fernanda@correo.com'), NOW() - INTERVAL '5 days 13 hours', 'pagado', 99.00, NULL, NULL);
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'ELEC-011', NULL, 1, 299.00), ((SELECT MAX(id_pedido) FROM pedidos), 'ELEC-008', NULL, 1, 549.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 1, 947.00, NOW() - INTERVAL '5 days 13 hours' + INTERVAL '6 minutes', 'TXN-1025 ****2806', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'valeria@correo.com'), NOW() - INTERVAL '4 days 18 hours', 'pagado', 99.00, NULL, NULL);
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'ROPA-003', (SELECT id_variante FROM variantes_producto WHERE sku = 'ROPA-003' AND talla = 'G'), 2, 549.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 1, 1197.00, NOW() - INTERVAL '4 days 18 hours' + INTERVAL '6 minutes', 'TXN-1026 ****2843', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'camila@correo.com'), NOW() - INTERVAL '3 days 11 hours', 'pagado', 0.00, NULL, NULL);
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'DIG-1000', NULL, 1, 1000.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 2, 1000.00, NOW() - INTERVAL '3 days 11 hours' + INTERVAL '6 minutes', 'PAYID-7651OAX', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'miguel@correo.com'), NOW() - INTERVAL '2 days 16 hours', 'pagado', 99.00, NULL, NULL);
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'HOG-008', NULL, 3, 249.00), ((SELECT MAX(id_pedido) FROM pedidos), 'ELEC-002', NULL, 1, 249.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 1, 1095.00, NOW() - INTERVAL '2 days 16 hours' + INTERVAL '6 minutes', 'TXN-1028 ****2917', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'daniela@correo.com'), NOW() - INTERVAL '2 days 9 hours', 'pagado', 99.00, NULL, NULL);
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'ALIM-002', (SELECT id_variante FROM variantes_producto WHERE sku = 'ALIM-002' AND presentacion = '1 kg'), 1, 255.00), ((SELECT MAX(id_pedido) FROM pedidos), 'ALIM-005', NULL, 2, 160.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 2, 674.00, NOW() - INTERVAL '2 days 9 hours' + INTERVAL '6 minutes', 'PAYID-7677OAX', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'paola@correo.com'), NOW() - INTERVAL '1 days 14 hours', 'pagado', 99.00, NULL, NULL);
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'ART-003', NULL, 1, 890.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 1, 989.00, NOW() - INTERVAL '1 days 14 hours' + INTERVAL '6 minutes', 'TXN-1030 ****4242', 'aprobado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'ricardo@correo.com'), NOW() - INTERVAL '1 days 19 hours', 'pendiente', 99.00, NULL, NULL);
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'ELEC-012', NULL, 1, 699.00);
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'sofia@correo.com'), NOW() - INTERVAL '0 days 12 hours', 'pendiente', 99.00, NULL, NULL);
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'DEP-001', NULL, 1, 399.00), ((SELECT MAX(id_pedido) FROM pedidos), 'DEP-004', NULL, 1, 279.00);
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'jorge@correo.com'), NOW() - INTERVAL '9 days 17 hours', 'cancelado', 99.00, NULL, NULL);
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'HOG-004', NULL, 1, 699.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 1, 798.00, NOW() - INTERVAL '9 days 17 hours' + INTERVAL '6 minutes', 'TXN-1033 ****4242', 'reembolsado');
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'alejandro@correo.com'), NOW() - INTERVAL '27 days 10 hours', 'cancelado', 99.00, NULL, NULL);
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'ROPA-005', (SELECT id_variante FROM variantes_producto WHERE sku = 'ROPA-005' AND talla = '32'), 1, 699.00);
INSERT INTO pedidos (id_direccion, fecha_pedido, estado, costo_envio, paqueteria, numero_guia) VALUES ((SELECT MIN(d.id_direccion) FROM direcciones d JOIN usuarios u ON u.id_usuario = d.id_usuario WHERE u.email = 'emilio@correo.com'), NOW() - INTERVAL '0 days 15 hours', 'pagado', 0.00, NULL, NULL);
INSERT INTO detalle_pedido (id_pedido, sku, id_variante, cantidad, precio_unitario) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 'DIG-200', NULL, 2, 200.00);
INSERT INTO pagos (id_pedido, id_metodo, monto, fecha_pago, referencia, estado) VALUES ((SELECT MAX(id_pedido) FROM pedidos), 2, 400.00, NOW() - INTERVAL '0 days 15 hours' + INTERVAL '6 minutes', 'PAYID-7755OAX', 'aprobado');

UPDATE pedidos p SET subtotal = d.suma, total = d.suma + p.costo_envio
  FROM (SELECT id_pedido, SUM(importe) AS suma FROM detalle_pedido GROUP BY id_pedido) d
 WHERE d.id_pedido = p.id_pedido;

-- Los pedidos cancelados regresan su stock
UPDATE variantes_producto v SET stock = v.stock + d.cantidad
  FROM (SELECT dp.id_variante, SUM(dp.cantidad) AS cantidad FROM detalle_pedido dp
          JOIN pedidos p ON p.id_pedido = dp.id_pedido
         WHERE p.estado = 'cancelado' AND dp.id_variante IS NOT NULL GROUP BY dp.id_variante) d
 WHERE v.id_variante = d.id_variante;
UPDATE productos pr SET stock = pr.stock + d.cantidad
  FROM (SELECT dp.sku, SUM(dp.cantidad) AS cantidad FROM detalle_pedido dp
          JOIN pedidos p ON p.id_pedido = dp.id_pedido
         WHERE p.estado = 'cancelado' AND dp.id_variante IS NULL GROUP BY dp.sku) d
 WHERE pr.sku = d.sku;

-- Fechas de los pedidos originales
UPDATE pedidos SET fecha_pedido = NOW() - INTERVAL '60 days 3 hours' WHERE id_pedido = 1;
UPDATE pagos SET fecha_pago = NOW() - INTERVAL '60 days 3 hours' + INTERVAL '5 minutes' WHERE id_pedido = 1;
UPDATE pedidos SET fecha_pedido = NOW() - INTERVAL '15 days 3 hours' WHERE id_pedido = 2;
UPDATE pagos SET fecha_pago = NOW() - INTERVAL '15 days 3 hours' + INTERVAL '5 minutes' WHERE id_pedido = 2;
UPDATE pedidos SET fecha_pedido = NOW() - INTERVAL '7 days 3 hours' WHERE id_pedido = 3;
UPDATE pagos SET fecha_pago = NOW() - INTERVAL '7 days 3 hours' + INTERVAL '5 minutes' WHERE id_pedido = 3;
UPDATE pedidos SET fecha_pedido = NOW() - INTERVAL '3 days 3 hours' WHERE id_pedido = 4;
UPDATE pagos SET fecha_pago = NOW() - INTERVAL '3 days 3 hours' + INTERVAL '5 minutes' WHERE id_pedido = 4;
UPDATE pedidos SET fecha_pedido = NOW() - INTERVAL '2 days 3 hours' WHERE id_pedido = 5;
UPDATE pagos SET fecha_pago = NOW() - INTERVAL '2 days 3 hours' + INTERVAL '5 minutes' WHERE id_pedido = 5;
UPDATE pedidos SET fecha_pedido = NOW() - INTERVAL '1 days 3 hours' WHERE id_pedido = 6;
UPDATE pagos SET fecha_pago = NOW() - INTERVAL '1 days 3 hours' + INTERVAL '5 minutes' WHERE id_pedido = 6;
UPDATE resenas SET fecha = NOW() - INTERVAL '55 days' WHERE id_resena <= 4;
UPDATE usuarios SET fecha_registro = NOW() - INTERVAL '365 days' WHERE id_usuario <= 2;
UPDATE usuarios SET fecha_registro = NOW() - INTERVAL '320 days' WHERE id_usuario BETWEEN 3 AND 6;
UPDATE productos SET fecha_alta = NOW() - INTERVAL '120 days' WHERE fecha_alta > NOW() - INTERVAL '1 day' AND sku IN ('ELEC-001','ELEC-002','ELEC-003','ELEC-004','ELEC-005','ROPA-001','ROPA-002','CALZ-001','HOG-001','HOG-002','ALIM-001','BEB-001','DIG-500','DIG-1000');
UPDATE productos SET fecha_alta = NOW() - INTERVAL '90 days' WHERE sku = 'ELEC-006';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '88 days' WHERE sku = 'ELEC-007';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '86 days' WHERE sku = 'ELEC-008';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '84 days' WHERE sku = 'ELEC-009';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '82 days' WHERE sku = 'ELEC-010';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '80 days' WHERE sku = 'ELEC-011';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '78 days' WHERE sku = 'ELEC-012';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '76 days' WHERE sku = 'ROPA-003';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '74 days' WHERE sku = 'ROPA-004';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '72 days' WHERE sku = 'ROPA-005';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '70 days' WHERE sku = 'ROPA-006';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '68 days' WHERE sku = 'ROPA-007';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '66 days' WHERE sku = 'CALZ-002';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '64 days' WHERE sku = 'CALZ-003';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '62 days' WHERE sku = 'CALZ-004';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '60 days' WHERE sku = 'CALZ-005';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '58 days' WHERE sku = 'HOG-003';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '56 days' WHERE sku = 'HOG-004';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '54 days' WHERE sku = 'HOG-005';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '52 days' WHERE sku = 'HOG-006';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '50 days' WHERE sku = 'HOG-007';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '48 days' WHERE sku = 'HOG-008';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '46 days' WHERE sku = 'HOG-009';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '44 days' WHERE sku = 'ALIM-002';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '42 days' WHERE sku = 'ALIM-003';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '40 days' WHERE sku = 'ALIM-004';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '38 days' WHERE sku = 'ALIM-005';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '36 days' WHERE sku = 'BEB-002';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '34 days' WHERE sku = 'DEP-001';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '32 days' WHERE sku = 'DEP-002';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '30 days' WHERE sku = 'DEP-003';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '28 days' WHERE sku = 'DEP-004';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '26 days' WHERE sku = 'DEP-005';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '24 days' WHERE sku = 'BEL-001';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '22 days' WHERE sku = 'BEL-002';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '20 days' WHERE sku = 'BEL-003';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '18 days' WHERE sku = 'BEL-004';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '16 days' WHERE sku = 'ART-001';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '14 days' WHERE sku = 'ART-002';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '12 days' WHERE sku = 'ART-003';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '10 days' WHERE sku = 'ART-004';
UPDATE productos SET fecha_alta = NOW() - INTERVAL '8 days' WHERE sku = 'DIG-200';

INSERT INTO resenas (id_usuario, sku, calificacion, comentario, fecha) VALUES
((SELECT id_usuario FROM usuarios WHERE email = 'fernanda@correo.com'), 'ROPA-004', 5, 'El bordado es precioso y la tela muy fresca. Me quedó perfecto en talla M.', NOW() - INTERVAL '53 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'fernanda@correo.com'), 'HOG-005', 4, 'Bonitas tazas, una llegó con un detalle mínimo en el esmalte pero se ven muy bien.', NOW() - INTERVAL '53 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'ricardo@correo.com'), 'ELEC-009', 5, 'Buenos colores y llegó muy bien empacado. Excelente para trabajar desde casa.', NOW() - INTERVAL '50 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'ricardo@correo.com'), 'ELEC-006', 4, 'Se siente muy bien al escribir, solo el Bluetooth tarda un poco en conectar.', NOW() - INTERVAL '50 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'valeria@correo.com'), 'BEL-002', 5, 'Mi piel se siente suave todo el día, no es grasosa.', NOW() - INTERVAL '48 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'valeria@correo.com'), 'BEL-001', 5, 'Huele delicioso y dura bastante.', NOW() - INTERVAL '48 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'valeria@correo.com'), 'BEL-003', 3, 'Está bien, pero esperaba que oliera más a romero.', NOW() - INTERVAL '48 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'miguel@correo.com'), 'CALZ-004', 4, 'Muy cómodos para correr, aunque tallan un poco grande.', NOW() - INTERVAL '45 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'miguel@correo.com'), 'DEP-004', 5, 'De verdad mantiene el agua fría todo el día.', NOW() - INTERVAL '45 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'daniela@correo.com'), 'ALIM-002', 5, 'Sabe igual al chocolate de mi abuela. Ideal para el champurrado.', NOW() - INTERVAL '42 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'daniela@correo.com'), 'ALIM-003', 5, 'El mejor mole que he comprado en línea, muy auténtico.', NOW() - INTERVAL '42 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'jorge@correo.com'), 'BEB-002', 5, 'Mezcal muy suave y aromático, vale cada peso.', NOW() - INTERVAL '40 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'jorge@correo.com'), 'BEB-001', 4, 'Buen espadín para el día a día.', NOW() - INTERVAL '40 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'sofia@correo.com'), 'ROPA-007', 4, 'Muy bonita, la manta es delgadita, perfecta para el calor.', NOW() - INTERVAL '38 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'sofia@correo.com'), 'CALZ-002', 5, 'Hechos a mano y súper cómodos desde el primer día.', NOW() - INTERVAL '38 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'alejandro@correo.com'), 'ART-001', 5, 'Una obra de arte. Los detalles de la pintura son impresionantes.', NOW() - INTERVAL '35 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'alejandro@correo.com'), 'ART-003', 5, 'Llegó perfecto y muy bien protegido. Brilla muchísimo.', NOW() - INTERVAL '35 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'paola@correo.com'), 'HOG-003', 4, 'Toallas suaves y absorbentes.', NOW() - INTERVAL '33 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'paola@correo.com'), 'HOG-004', 5, 'Calientita y se ve hermosa en la sala.', NOW() - INTERVAL '33 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'paola@correo.com'), 'HOG-007', 3, 'Está bien, pero el plato es más chico de lo que pensé.', NOW() - INTERVAL '33 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'emilio@correo.com'), 'DEP-002', 4, 'Muy prácticas, cambiar los discos es rápido.', NOW() - INTERVAL '31 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'emilio@correo.com'), 'DEP-001', 5, 'No se resbala nada, ideal para yoga.', NOW() - INTERVAL '31 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'emilio@correo.com'), 'DEP-005', 2, 'Se enreda fácil, esperaba mejor calidad.', NOW() - INTERVAL '31 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'maria@correo.com'), 'ROPA-003', 5, 'Muy calientita y la tela no hace bolitas.', NOW() - INTERVAL '29 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'maria@correo.com'), 'ROPA-005', 4, 'Buen corte, la mezclilla es gruesa.', NOW() - INTERVAL '29 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'carlos@correo.com'), 'ELEC-008', 5, 'Carga mi celular dos veces completas.', NOW() - INTERVAL '27 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'carlos@correo.com'), 'HOG-009', 4, 'Hace muy buen café, el vidrio se ve resistente.', NOW() - INTERVAL '27 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'carlos@correo.com'), 'ALIM-001', 5, 'Café de altura con muy buen aroma.', NOW() - INTERVAL '27 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'ana@correo.com'), 'ART-004', 5, 'Los colores naturales son hermosos, se nota el trabajo artesanal.', NOW() - INTERVAL '25 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'camila@correo.com'), 'BEL-004', 4, 'No deja la piel blanca y aguanta en la playa.', NOW() - INTERVAL '23 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'camila@correo.com'), 'CALZ-005', 3, 'Cómodas pero se ven más sencillas que en la foto.', NOW() - INTERVAL '23 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'camila@correo.com'), 'DEP-004', 4, 'Buena botella, un poco pesada.', NOW() - INTERVAL '23 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'fernanda@correo.com'), 'ART-002', 5, 'Le encantó a mi mamá, súper colorido.', NOW() - INTERVAL '21 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'fernanda@correo.com'), 'ALIM-005', 5, 'Miel pura, se nota la calidad.', NOW() - INTERVAL '21 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'ricardo@correo.com'), 'ELEC-007', 4, 'La batería sí dura una semana. La app podría mejorar.', NOW() - INTERVAL '19 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'valeria@correo.com'), 'ROPA-006', 5, 'Clásica y de muy buena calidad.', NOW() - INTERVAL '17 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'valeria@correo.com'), 'CALZ-003', 4, 'Piel de buena calidad, tardaron un poco en ablandar.', NOW() - INTERVAL '17 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'miguel@correo.com'), 'ELEC-003', 5, 'La cancelación de ruido funciona muy bien en el camión.', NOW() - INTERVAL '15 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'miguel@correo.com'), 'ELEC-004', 4, 'Suena fuerte para su tamaño y aguanta el agua.', NOW() - INTERVAL '15 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'daniela@correo.com'), 'HOG-006', 5, 'Cortan increíble, la base de madera está muy bonita.', NOW() - INTERVAL '13 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'daniela@correo.com'), 'HOG-001', 3, 'Funcionan bien pero el antiadherente ya se empieza a rayar.', NOW() - INTERVAL '13 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'paola@correo.com'), 'ALIM-004', 5, 'Crujientes y con el toque justo de limón.', NOW() - INTERVAL '11 days'),
((SELECT id_usuario FROM usuarios WHERE email = 'paola@correo.com'), 'ALIM-003', 4, 'Muy rico, un poco picoso para mis hijos.', NOW() - INTERVAL '11 days');

INSERT INTO favoritos (id_usuario, sku) VALUES
((SELECT id_usuario FROM usuarios WHERE email = 'fernanda@correo.com'), 'ART-001'),
((SELECT id_usuario FROM usuarios WHERE email = 'fernanda@correo.com'), 'ROPA-007'),
((SELECT id_usuario FROM usuarios WHERE email = 'ricardo@correo.com'), 'ELEC-010'),
((SELECT id_usuario FROM usuarios WHERE email = 'ricardo@correo.com'), 'BEB-002'),
((SELECT id_usuario FROM usuarios WHERE email = 'valeria@correo.com'), 'ROPA-004'),
((SELECT id_usuario FROM usuarios WHERE email = 'valeria@correo.com'), 'BEL-004'),
((SELECT id_usuario FROM usuarios WHERE email = 'miguel@correo.com'), 'DEP-002'),
((SELECT id_usuario FROM usuarios WHERE email = 'daniela@correo.com'), 'ART-004'),
((SELECT id_usuario FROM usuarios WHERE email = 'jorge@correo.com'), 'ELEC-009'),
((SELECT id_usuario FROM usuarios WHERE email = 'sofia@correo.com'), 'CALZ-003'),
((SELECT id_usuario FROM usuarios WHERE email = 'sofia@correo.com'), 'ART-002'),
((SELECT id_usuario FROM usuarios WHERE email = 'alejandro@correo.com'), 'ELEC-007'),
((SELECT id_usuario FROM usuarios WHERE email = 'paola@correo.com'), 'HOG-006'),
((SELECT id_usuario FROM usuarios WHERE email = 'emilio@correo.com'), 'DEP-003'),
((SELECT id_usuario FROM usuarios WHERE email = 'camila@correo.com'), 'BEL-002'),
((SELECT id_usuario FROM usuarios WHERE email = 'andrea@correo.com'), 'ROPA-003'),
((SELECT id_usuario FROM usuarios WHERE email = 'andrea@correo.com'), 'ALIM-002'),
((SELECT id_usuario FROM usuarios WHERE email = 'carlos@correo.com'), 'ART-003'),
((SELECT id_usuario FROM usuarios WHERE email = 'maria@correo.com'), 'HOG-004'),
((SELECT id_usuario FROM usuarios WHERE email = 'ana@correo.com'), 'ALIM-003');

-- Contraseña de todas las cuentas de prueba: Tienda2026
UPDATE usuarios SET password_hash = '$2a$10$xOUzH6ZX7lBv1g8qzAcZG.Dsf26x82/Au3IVJn4fvxEK6KIm15iKq';

-- Fotos de los productos (carpeta public/img del front)
UPDATE productos SET imagen_url = 'img/laptop.jpg' WHERE sku = 'ELEC-001';
UPDATE productos SET imagen_url = 'img/mouse.jpg' WHERE sku = 'ELEC-002';
UPDATE productos SET imagen_url = 'img/audifonos.jpg' WHERE sku = 'ELEC-003';
UPDATE productos SET imagen_url = 'img/bocina.jpg' WHERE sku = 'ELEC-004';
UPDATE productos SET imagen_url = 'img/celular.jpg' WHERE sku = 'ELEC-005';
UPDATE productos SET imagen_url = 'img/playera-negra.jpg' WHERE sku = 'ROPA-001';
UPDATE productos SET imagen_url = 'img/playera-bordada.jpg' WHERE sku = 'ROPA-002';
UPDATE productos SET imagen_url = 'img/tenis.jpg' WHERE sku = 'CALZ-001';
UPDATE productos SET imagen_url = 'img/sartenes.jpg' WHERE sku = 'HOG-001';
UPDATE productos SET imagen_url = 'img/lampara.jpg' WHERE sku = 'HOG-002';
UPDATE productos SET imagen_url = 'img/cafe.jpg' WHERE sku = 'ALIM-001';
UPDATE productos SET imagen_url = 'img/mezcal.jpg' WHERE sku = 'BEB-001';
UPDATE productos SET imagen_url = 'img/tarjeta-regalo.jpg' WHERE sku = 'DIG-500';
UPDATE productos SET imagen_url = 'img/tarjeta-regalo.jpg' WHERE sku = 'DIG-1000';
UPDATE productos SET imagen_url = 'img/teclado.jpg' WHERE sku = 'ELEC-006';
UPDATE productos SET imagen_url = 'img/smartwatch.jpg' WHERE sku = 'ELEC-007';
UPDATE productos SET imagen_url = 'img/power-bank.jpg' WHERE sku = 'ELEC-008';
UPDATE productos SET imagen_url = 'img/monitor.jpg' WHERE sku = 'ELEC-009';
UPDATE productos SET imagen_url = 'img/tablet.jpg' WHERE sku = 'ELEC-010';
UPDATE productos SET imagen_url = 'img/cargador.jpg' WHERE sku = 'ELEC-011';
UPDATE productos SET imagen_url = 'img/camara-web.jpg' WHERE sku = 'ELEC-012';
UPDATE productos SET imagen_url = 'img/sudadera.jpg' WHERE sku = 'ROPA-003';
UPDATE productos SET imagen_url = 'img/huipil.jpg' WHERE sku = 'ROPA-004';
UPDATE productos SET imagen_url = 'img/jeans.jpg' WHERE sku = 'ROPA-005';
UPDATE productos SET imagen_url = 'img/chamarra.jpg' WHERE sku = 'ROPA-006';
UPDATE productos SET imagen_url = 'img/blusa.jpg' WHERE sku = 'ROPA-007';
UPDATE productos SET imagen_url = 'img/huaraches.jpg' WHERE sku = 'CALZ-002';
UPDATE productos SET imagen_url = 'img/botas.jpg' WHERE sku = 'CALZ-003';
UPDATE productos SET imagen_url = 'img/tenis-correr.jpg' WHERE sku = 'CALZ-004';
UPDATE productos SET imagen_url = 'img/sandalias.jpg' WHERE sku = 'CALZ-005';
UPDATE productos SET imagen_url = 'img/toallas.jpg' WHERE sku = 'HOG-003';
UPDATE productos SET imagen_url = 'img/cobija.jpg' WHERE sku = 'HOG-004';
UPDATE productos SET imagen_url = 'img/taza.jpg' WHERE sku = 'HOG-005';
UPDATE productos SET imagen_url = 'img/cuchillos.jpg' WHERE sku = 'HOG-006';
UPDATE productos SET imagen_url = 'img/maceta.jpg' WHERE sku = 'HOG-007';
UPDATE productos SET imagen_url = 'img/foco.jpg' WHERE sku = 'HOG-008';
UPDATE productos SET imagen_url = 'img/prensa-francesa.jpg' WHERE sku = 'HOG-009';
UPDATE productos SET imagen_url = 'img/chocolate.jpg' WHERE sku = 'ALIM-002';
UPDATE productos SET imagen_url = 'img/mole.jpg' WHERE sku = 'ALIM-003';
UPDATE productos SET imagen_url = 'img/chapulines.jpg' WHERE sku = 'ALIM-004';
UPDATE productos SET imagen_url = 'img/miel.jpg' WHERE sku = 'ALIM-005';
UPDATE productos SET imagen_url = 'img/mezcal-tobala.jpg' WHERE sku = 'BEB-002';
UPDATE productos SET imagen_url = 'img/tapete-yoga.jpg' WHERE sku = 'DEP-001';
UPDATE productos SET imagen_url = 'img/mancuernas.jpg' WHERE sku = 'DEP-002';
UPDATE productos SET imagen_url = 'img/balon.jpg' WHERE sku = 'DEP-003';
UPDATE productos SET imagen_url = 'img/botella.jpg' WHERE sku = 'DEP-004';
UPDATE productos SET imagen_url = 'img/cuerda.jpg' WHERE sku = 'DEP-005';
UPDATE productos SET imagen_url = 'img/jabon.jpg' WHERE sku = 'BEL-001';
UPDATE productos SET imagen_url = 'img/crema.jpg' WHERE sku = 'BEL-002';
UPDATE productos SET imagen_url = 'img/shampoo.jpg' WHERE sku = 'BEL-003';
UPDATE productos SET imagen_url = 'img/protector-solar.jpg' WHERE sku = 'BEL-004';
UPDATE productos SET imagen_url = 'img/alebrije-jaguar.jpg' WHERE sku = 'ART-001';
UPDATE productos SET imagen_url = 'img/alebrije-colibri.jpg' WHERE sku = 'ART-002';
UPDATE productos SET imagen_url = 'img/barro-negro.jpg' WHERE sku = 'ART-003';
UPDATE productos SET imagen_url = 'img/tapete-lana.jpg' WHERE sku = 'ART-004';
UPDATE productos SET imagen_url = 'img/tarjeta-regalo.jpg' WHERE sku = 'DIG-200';

COMMIT;
