--------------------------------------------------------
-- 1. PAÍSES
--------------------------------------------------------
INSERT INTO PAIS (id, nombre) VALUES (1, 'Holanda');
INSERT INTO PAIS (id, nombre) VALUES (2, 'Kenia');
INSERT INTO PAIS (id, nombre) VALUES (3, 'Ecuador');
INSERT INTO PAIS (id, nombre) VALUES (4, 'Etiopía');
INSERT INTO PAIS (id, nombre) VALUES (5, 'Israel');
INSERT INTO PAIS (id, nombre) VALUES (6, 'Alemania');
INSERT INTO PAIS (id, nombre) VALUES (7, 'Reino Unido');
INSERT INTO PAIS (id, nombre) VALUES (8, 'Francia');
INSERT INTO PAIS (id, nombre) VALUES (9, 'Italia');
INSERT INTO PAIS (id, nombre) VALUES (10, 'Bélgica');
COMMIT;

--------------------------------------------------------
-- 2. CASAS SUBASTADORAS
--------------------------------------------------------
INSERT INTO CASA_SUBASTADORA (id, nombre, id_pais) VALUES (1, 'FloraHolland Aalsmeer', 1);
INSERT INTO CASA_SUBASTADORA (id, nombre, id_pais) VALUES (2, 'FloraHolland Naaldwijk', 1);
INSERT INTO CASA_SUBASTADORA (id, nombre, id_pais) VALUES (3, 'FloraHolland Rijnsburg', 1);
INSERT INTO CASA_SUBASTADORA (id, nombre, id_pais) VALUES (4, 'Plantion Ede', 1);
INSERT INTO CASA_SUBASTADORA (id, nombre, id_pais) VALUES (5, 'Veiling Rhein-Maas', 6);
INSERT INTO CASA_SUBASTADORA (id, nombre, id_pais) VALUES (6, 'Nairobi Flower Auction Center', 2);
INSERT INTO CASA_SUBASTADORA (id, nombre, id_pais) VALUES (7, 'Quito Flower Exchange', 3);
INSERT INTO CASA_SUBASTADORA (id, nombre, id_pais) VALUES (8, 'Addis Ababa Floral Hub', 4);
INSERT INTO CASA_SUBASTADORA (id, nombre, id_pais) VALUES (9, 'Tel Aviv International Flora', 5);
INSERT INTO CASA_SUBASTADORA (id, nombre, id_pais) VALUES (10, 'Euroveiling Brussels', 10);
COMMIT;

--------------------------------------------------------
-- 3. FLOR DE CORTE
--------------------------------------------------------
INSERT INTO FLOR_CORTE (id, nombre_comun, genero_especie, etimologia, colores, temperatura) 
VALUES (1, 'Gerbera', 'Gerbera jamesonii', 'Lleva el nombre de Traugott Gerber, medico aleman que colecciono muchas plantas', 'blanco, amarillo, naranja, rojo, rosa', 25.0);

INSERT INTO FLOR_CORTE (id, nombre_comun, genero_especie, etimologia, colores, temperatura) 
VALUES (2, 'Rosa', 'Rosa grandiflora', 'Del latin rosa, flor por excelencia de gran aroma y belleza', 'rojo, blanco, rosado, amarillo', 3.5);

INSERT INTO FLOR_CORTE (id, nombre_comun, genero_especie, etimologia, colores, temperatura) 
VALUES (3, 'Clavel', 'Dianthus caryophyllus', 'Del griego flor divina, asociada a la tradicion mediterranea', 'rojo, blanco, bicolor, rosado', 4.0);

INSERT INTO FLOR_CORTE (id, nombre_comun, genero_especie, etimologia, colores, temperatura) 
VALUES (4, 'Crisantemo', 'Chrysanthemum morifolium', 'Flor dorada, simbolo de longevidad y nobleza en Asia', 'amarillo, blanco, violeta, bronce', 4.5);

INSERT INTO FLOR_CORTE (id, nombre_comun, genero_especie, etimologia, colores, temperatura) 
VALUES (5, 'Tulipán', 'Tulipa gesneriana', 'Del turco tulbend o turbante por la forma de su flor cerrada', 'rojo, amarillo, blanco, purpura', 2.0);

INSERT INTO FLOR_CORTE (id, nombre_comun, genero_especie, etimologia, colores, temperatura) 
VALUES (6, 'Lirio / Lilium', 'Lilium candidum', 'Simbolo de pureza y elegancia de grandes petalos', 'blanco, naranja, rosado, amarillo', 4.0);

INSERT INTO FLOR_CORTE (id, nombre_comun, genero_especie, etimologia, colores, temperatura) 
VALUES (7, 'Alstroemeria', 'Alstroemeria aurantiaca', 'Nombrada en honor al botanico sueco Clas Alstromer', 'bicolor, salmon, amarillo, blanco', 4.0);

INSERT INTO FLOR_CORTE (id, nombre_comun, genero_especie, etimologia, colores, temperatura) 
VALUES (8, 'Hortensia', 'Hydrangea macrophylla', 'Del griego bebedora de agua por su alta demanda hidrica', 'azul, blanco, rosado, lila', 5.0);

INSERT INTO FLOR_CORTE (id, nombre_comun, genero_especie, etimologia, colores, temperatura) 
VALUES (9, 'Orquídea', 'Phalaenopsis amabilis', 'Del griego apariencia de mariposa nocturna', 'blanco, morado, fucsia, moteado', 15.0);

INSERT INTO FLOR_CORTE (id, nombre_comun, genero_especie, etimologia, colores, temperatura) 
VALUES (10, 'Girasol', 'Helianthus annuus', 'Flor que gira siguiendo la trayectoria del sol', 'amarillo, dorado, naranja', 7.0);
COMMIT;

--------------------------------------------------------
-- 4. FLORISTERÍA
--------------------------------------------------------
INSERT INTO FLORISTERIA (id, nombre, email) VALUES (1, 'Flowers4Florists.com', 'info@Flowers4Florists.com');
INSERT INTO FLORISTERIA (id, nombre, email) VALUES (2, 'Bloemenhandel Van Dijk', 'bestellingen@vandijkbloemen.nl');
INSERT INTO FLORISTERIA (id, nombre, email) VALUES (3, 'Berlin Blütenparadies', 'service@berlinblueten.de');
INSERT INTO FLORISTERIA (id, nombre, email) VALUES (4, 'London Luxury Blooms Ltd', 'sales@londonluxuryblooms.co.uk');
INSERT INTO FLORISTERIA (id, nombre, email) VALUES (5, 'Fleurs de Paris Étoile', 'contact@fleursdeparis.fr');
INSERT INTO FLORISTERIA (id, nombre, email) VALUES (6, 'Fioreria Bella Milano', 'ordini@fioreriabellamilano.it');
INSERT INTO FLORISTERIA (id, nombre, email) VALUES (7, 'Bruxelles Florale Boutique', 'info@bruxellesflorale.be');
INSERT INTO FLORISTERIA (id, nombre, email) VALUES (8, 'Madrid Arte Floral', 'pedidos@madridartefloral.es');
INSERT INTO FLORISTERIA (id, nombre, email) VALUES (9, 'Munich Blumen Express', 'info@munichblumen.de');
INSERT INTO FLORISTERIA (id, nombre, email) VALUES (10, 'Amsterdam Floral Studio', 'support@amsterdamfloral.nl');
COMMIT;
--------------------------------------------------------
-- NIVEL 2: TABLAS RELACIONADAS DIRECTAS
--------------------------------------------------------

-- 5. PRODUCTOR (Incluye LG Flowers del enunciado)
INSERT INTO PRODUCTOR (id, nombre, pagina_web, direccion, id_pais) 
VALUES (1, 'LG Flowers (Lansbergen)', 'www.lansbergen.com', 'Aalsmeerderweg 102, Aalsmeer', 1);

INSERT INTO PRODUCTOR (id, nombre, pagina_web, direccion, id_pais) 
VALUES (2, 'Dummen Orange B.V.', 'www.dummenorange.com', 'Coldenhovelaan 6, De Lier', 1);

INSERT INTO PRODUCTOR (id, nombre, pagina_web, direccion, id_pais) 
VALUES (3, 'Red Lands Roses Ltd', 'www.redlandsroses.com', 'Ruiru, Kiambu County', 2);

INSERT INTO PRODUCTOR (id, nombre, pagina_web, direccion, id_pais) 
VALUES (4, 'Oserian Development Flowers', 'www.oserian.com', 'South Lake Road, Naivasha', 2);

INSERT INTO PRODUCTOR (id, nombre, pagina_web, direccion, id_pais) 
VALUES (5, 'Agroflora Pichincha Cía', 'www.agrofloraecuador.com', 'Panamericana Norte Km 24, Cayambe', 3);

INSERT INTO PRODUCTOR (id, nombre, pagina_web, direccion, id_pais) 
VALUES (6, 'Rosadex Floral Farms', 'www.rosadex.com.ec', 'Vía Tabacundo, Pedro Moncayo', 3);

INSERT INTO PRODUCTOR (id, nombre, pagina_web, direccion, id_pais) 
VALUES (7, 'Sher Ethiopia Roses', 'www.sherethiopia.com', 'Ziway, Oromia Region', 4);

INSERT INTO PRODUCTOR (id, nombre, pagina_web, direccion, id_pais) 
VALUES (8, 'Golan Heights Flora Farm', 'www.golanflora.co.il', 'Kibbutz Merom Golan', 5);

INSERT INTO PRODUCTOR (id, nombre, pagina_web, direccion, id_pais) 
VALUES (9, 'Selecta Klemm Flowers', 'www.selecta-one.com', 'Hanfäcker 10, Stuttgart', 6);

INSERT INTO PRODUCTOR (id, nombre, pagina_web, direccion, id_pais) 
VALUES (10, 'Van den Berg Roses', 'www.vandenbergroses.com', 'Hogeweg 22, Delfgauw', 1);
COMMIT;

-- 6. CONTACTO COMPRADOR (Personas de las floristerías)
INSERT INTO CONTACTO_COMPRADOR (id, nombre, apellido, doc_identidad, id_floristeria) 
VALUES (1, 'Jan', 'Van Houten', 'NL-8849201', 1);

INSERT INTO CONTACTO_COMPRADOR (id, nombre, apellido, doc_identidad, id_floristeria) 
VALUES (2, 'Sophie', 'De Boer', 'NL-3920194', 2);

INSERT INTO CONTACTO_COMPRADOR (id, nombre, apellido, doc_identidad, id_floristeria) 
VALUES (3, 'Hans', 'Müller', 'DE-7749201', 3);

INSERT INTO CONTACTO_COMPRADOR (id, nombre, apellido, doc_identidad, id_floristeria) 
VALUES (4, 'Edward', 'Smith', 'UK-5501924', 4);

INSERT INTO CONTACTO_COMPRADOR (id, nombre, apellido, doc_identidad, id_floristeria) 
VALUES (5, 'Claire', 'Dubois', 'FR-2294012', 5);

INSERT INTO CONTACTO_COMPRADOR (id, nombre, apellido, doc_identidad, id_floristeria) 
VALUES (6, 'Marco', 'Rossi', 'IT-9920412', 6);

INSERT INTO CONTACTO_COMPRADOR (id, nombre, apellido, doc_identidad, id_floristeria) 
VALUES (7, 'Antoine', 'Peeters', 'BE-4491023', 7);

INSERT INTO CONTACTO_COMPRADOR (id, nombre, apellido, doc_identidad, id_floristeria) 
VALUES (8, 'Elena', 'García', 'ES-5192048', 8);

INSERT INTO CONTACTO_COMPRADOR (id, nombre, apellido, doc_identidad, id_floristeria) 
VALUES (9, 'Klaus', 'Weber', 'DE-3391024', 9);

INSERT INTO CONTACTO_COMPRADOR (id, nombre, apellido, doc_identidad, id_floristeria) 
VALUES (10, 'Lars', 'Jansen', 'NL-6629103', 10);
COMMIT;

-- 7. AFILIADO (Inscripción de floristerías en casas subastadoras)
INSERT INTO AFILIADO (id_floristeria, id_casa_subastadora, fecha_afiliacion) 
VALUES (1, 1, DATE '2024-01-15');

INSERT INTO AFILIADO (id_floristeria, id_casa_subastadora, fecha_afiliacion) 
VALUES (1, 2, DATE '2024-02-01');

INSERT INTO AFILIADO (id_floristeria, id_casa_subastadora, fecha_afiliacion) 
VALUES (2, 1, DATE '2024-01-20');

INSERT INTO AFILIADO (id_floristeria, id_casa_subastadora, fecha_afiliacion) 
VALUES (2, 4, DATE '2024-03-10');

INSERT INTO AFILIADO (id_floristeria, id_casa_subastadora, fecha_afiliacion) 
VALUES (3, 1, DATE '2024-02-15');

INSERT INTO AFILIADO (id_floristeria, id_casa_subastadora, fecha_afiliacion) 
VALUES (4, 1, DATE '2024-02-18');

INSERT INTO AFILIADO (id_floristeria, id_casa_subastadora, fecha_afiliacion) 
VALUES (5, 1, DATE '2024-03-01');

INSERT INTO AFILIADO (id_floristeria, id_casa_subastadora, fecha_afiliacion) 
VALUES (6, 1, DATE '2024-03-05');

INSERT INTO AFILIADO (id_floristeria, id_casa_subastadora, fecha_afiliacion) 
VALUES (7, 10, DATE '2024-03-12');

INSERT INTO AFILIADO (id_floristeria, id_casa_subastadora, fecha_afiliacion) 
VALUES (8, 1, DATE '2024-04-01');
COMMIT;

-- 8. CATÁLOGO DEL PRODUCTOR (Códigos VBN reales del enunciado)
INSERT INTO CATALOGO_PRODUCTOR (cod_ubn, id_productor, id_flor, nombre_propio, descripcion) 
VALUES (107283, 1, 1, 'BONNI', 'Gerbera miniatura rosa pastel centro oscuro');

INSERT INTO CATALOGO_PRODUCTOR (cod_ubn, id_productor, id_flor, nombre_propio, descripcion) 
VALUES (103644, 1, 1, 'PINKY DREAM', 'Gerbera estandar fucsia brillante duradera');

INSERT INTO CATALOGO_PRODUCTOR (cod_ubn, id_productor, id_flor, nombre_propio, descripcion) 
VALUES (105143, 1, 1, 'ALISTAIR', 'Gerbera bicolor blanca con borde rosado');

INSERT INTO CATALOGO_PRODUCTOR (cod_ubn, id_productor, id_flor, nombre_propio, descripcion) 
VALUES (201140, 2, 2, 'Freedom Red', 'Rosa roja clasica de exportacion 70cm');

INSERT INTO CATALOGO_PRODUCTOR (cod_ubn, id_productor, id_flor, nombre_propio, descripcion) 
VALUES (201141, 3, 2, 'Mondial White', 'Rosa blanca cremosa de apertura uniforme');

INSERT INTO CATALOGO_PRODUCTOR (cod_ubn, id_productor, id_flor, nombre_propio, descripcion) 
VALUES (302210, 5, 3, 'Master Red', 'Clavel rojo estandar para exportacion');

INSERT INTO CATALOGO_PRODUCTOR (cod_ubn, id_productor, id_flor, nombre_propio, descripcion) 
VALUES (403320, 7, 4, 'Anastasia Sunny', 'Crisantemo uniflora amarillo dorado');

INSERT INTO CATALOGO_PRODUCTOR (cod_ubn, id_productor, id_flor, nombre_propio, descripcion) 
VALUES (504410, 10, 5, 'Strong Gold', 'Tulipan amarillo intenso de bulbo holandes');

INSERT INTO CATALOGO_PRODUCTOR (cod_ubn, id_productor, id_flor, nombre_propio, descripcion) 
VALUES (605530, 6, 6, 'Siberia Oriental', 'Lirio blanco oriental perfumado');

INSERT INTO CATALOGO_PRODUCTOR (cod_ubn, id_productor, id_flor, nombre_propio, descripcion) 
VALUES (706640, 8, 7, 'Virginia White', 'Alstroemeria blanca con toques verdes');
COMMIT;
--------------------------------------------------------
-- NIVEL 3: TRANSACCIONES, SUBASTAS Y CONTRATOS
--------------------------------------------------------

-- 9. CONTRATOS (Con clasificaciones CA, CB, CC, CG, KA y renovaciones)
-- Contrato 1: LG Flowers con FloraHolland Aalsmeer (CA: >50% produccion)
INSERT INTO CONTRATO (numero, produccion_total, clasificacion, fecha_emision, cancelado, id_productor, id_casa_subastadora, num_contrato_renovado) 
VALUES (1001, 500000, 'CA', DATE '2023-01-10', 'NO', 1, 1, NULL);

-- Contrato 2: Renovacion del contrato 1 al año siguiente
INSERT INTO CONTRATO (numero, produccion_total, clasificacion, fecha_emision, cancelado, id_productor, id_casa_subastadora, num_contrato_renovado) 
VALUES (1002, 550000, 'CA', DATE '2024-01-10', 'NO', 1, 1, 1001);

-- Contrato 3: Dummen Orange con FloraHolland (CB: 20% a 49%)
INSERT INTO CONTRATO (numero, produccion_total, clasificacion, fecha_emision, cancelado, id_productor, id_casa_subastadora, num_contrato_renovado) 
VALUES (1003, 300000, 'CB', DATE '2024-02-01', 'NO', 2, 1, NULL);

-- Contrato 4: Red Lands Roses de Kenia (KA: extranjero 100%)
INSERT INTO CONTRATO (numero, produccion_total, clasificacion, fecha_emision, cancelado, id_productor, id_casa_subastadora, num_contrato_renovado) 
VALUES (1004, 800000, 'KA', DATE '2024-02-15', 'NO', 3, 1, NULL);

-- Contrato 5: Agroflora de Ecuador (KA: extranjero 100%)
INSERT INTO CONTRATO (numero, produccion_total, clasificacion, fecha_emision, cancelado, id_productor, id_casa_subastadora, num_contrato_renovado) 
VALUES (1005, 450000, 'KA', DATE '2024-03-01', 'NO', 5, 1, NULL);

-- Contrato 6: Sher Ethiopia (KA: 100% produccion)
INSERT INTO CONTRATO (numero, produccion_total, clasificacion, fecha_emision, cancelado, id_productor, id_casa_subastadora, num_contrato_renovado) 
VALUES (1006, 600000, 'KA', DATE '2024-03-10', 'NO', 7, 1, NULL);

-- Contrato 7: Selecta Klemm de Alemania con Veiling Rhein-Maas (CC: <20%)
INSERT INTO CONTRATO (numero, produccion_total, clasificacion, fecha_emision, cancelado, id_productor, id_casa_subastadora, num_contrato_renovado) 
VALUES (1007, 150000, 'CC', DATE '2024-03-15', 'NO', 9, 5, NULL);

-- Contrato 8: Van den Berg con Plantion Ede (CG: varias subastadoras)
INSERT INTO CONTRATO (numero, produccion_total, clasificacion, fecha_emision, cancelado, id_productor, id_casa_subastadora, num_contrato_renovado) 
VALUES (1008, 400000, 'CG', DATE '2024-04-01', 'NO', 10, 4, NULL);

-- Contrato 9: Rosadex Ecuador (KA)
INSERT INTO CONTRATO (numero, produccion_total, clasificacion, fecha_emision, cancelado, id_productor, id_casa_subastadora, num_contrato_renovado) 
VALUES (1009, 350000, 'KA', DATE '2024-04-10', 'NO', 6, 7, NULL);

-- Contrato 10: Oserian Kenia (Contrato cancelado por incumplimiento)
INSERT INTO CONTRATO (numero, produccion_total, clasificacion, fecha_emision, cancelado, id_productor, id_casa_subastadora, num_contrato_renovado) 
VALUES (1010, 200000, 'CB', DATE '2024-01-05', 'SI', 4, 1, NULL);
COMMIT;

-- 10. DETALLE DEL CONTRATO (Flores y cantidades pactadas)
INSERT INTO DETALLE_CONTRATO (id_detalle, numero_contrato, cod_ubn, id_productor, cantidad) 
VALUES (1, 1002, 107283, 1, 200000); -- BONNI

INSERT INTO DETALLE_CONTRATO (id_detalle, numero_contrato, cod_ubn, id_productor, cantidad) 
VALUES (2, 1002, 103644, 1, 200000); -- PINKY DREAM

INSERT INTO DETALLE_CONTRATO (id_detalle, numero_contrato, cod_ubn, id_productor, cantidad) 
VALUES (3, 1002, 105143, 1, 150000); -- ALISTAIR

INSERT INTO DETALLE_CONTRATO (id_detalle, numero_contrato, cod_ubn, id_productor, cantidad) 
VALUES (4, 1003, 201140, 2, 300000); -- Freedom Red

INSERT INTO DETALLE_CONTRATO (id_detalle, numero_contrato, cod_ubn, id_productor, cantidad) 
VALUES (5, 1004, 201141, 3, 800000); -- Mondial White

INSERT INTO DETALLE_CONTRATO (id_detalle, numero_contrato, cod_ubn, id_productor, cantidad) 
VALUES (6, 1005, 302210, 5, 450000); -- Master Red

INSERT INTO DETALLE_CONTRATO (id_detalle, numero_contrato, cod_ubn, id_productor, cantidad) 
VALUES (7, 1006, 403320, 7, 600000); -- Anastasia Sunny

INSERT INTO DETALLE_CONTRATO (id_detalle, numero_contrato, cod_ubn, id_productor, cantidad) 
VALUES (8, 1008, 504410, 10, 400000); -- Strong Gold

INSERT INTO DETALLE_CONTRATO (id_detalle, numero_contrato, cod_ubn, id_productor, cantidad) 
VALUES (9, 1009, 605530, 6, 350000); -- Siberia Oriental

INSERT INTO DETALLE_CONTRATO (id_detalle, numero_contrato, cod_ubn, id_productor, cantidad) 
VALUES (10, 1007, 706640, 8, 150000); -- Virginia White
COMMIT;

-- 11. FACTURA DE COMPRA (Con recargo de 10% si envio = 'SI')
INSERT INTO FACTURA_COMPRA (numero, fecha_compra_subasta, monto_total, envio, id_floristeria, id_casa_subastadora) 
VALUES (5001, DATE '2024-11-04', 13200.00, 'SI', 1, 1); -- Incluye 10% envio

INSERT INTO FACTURA_COMPRA (numero, fecha_compra_subasta, monto_total, envio, id_floristeria, id_casa_subastadora) 
VALUES (5002, DATE '2024-11-04', 8500.00, 'NO', 2, 1);

INSERT INTO FACTURA_COMPRA (numero, fecha_compra_subasta, monto_total, envio, id_floristeria, id_casa_subastadora) 
VALUES (5003, DATE '2024-11-05', 24200.00, 'SI', 3, 1); -- Incluye 10% envio

INSERT INTO FACTURA_COMPRA (numero, fecha_compra_subasta, monto_total, envio, id_floristeria, id_casa_subastadora) 
VALUES (5004, DATE '2024-11-05', 15000.00, 'NO', 4, 1);

INSERT INTO FACTURA_COMPRA (numero, fecha_compra_subasta, monto_total, envio, id_floristeria, id_casa_subastadora) 
VALUES (5005, DATE '2024-11-06', 9900.00, 'SI', 5, 1); -- Incluye 10% envio

INSERT INTO FACTURA_COMPRA (numero, fecha_compra_subasta, monto_total, envio, id_floristeria, id_casa_subastadora) 
VALUES (5006, DATE '2024-11-06', 18000.00, 'NO', 6, 1);

INSERT INTO FACTURA_COMPRA (numero, fecha_compra_subasta, monto_total, envio, id_floristeria, id_casa_subastadora) 
VALUES (5007, DATE '2024-11-07', 7150.00, 'SI', 7, 10); -- Incluye 10% envio

INSERT INTO FACTURA_COMPRA (numero, fecha_compra_subasta, monto_total, envio, id_floristeria, id_casa_subastadora) 
VALUES (5008, DATE '2024-11-07', 12000.00, 'NO', 8, 1);

INSERT INTO FACTURA_COMPRA (numero, fecha_compra_subasta, monto_total, envio, id_floristeria, id_casa_subastadora) 
VALUES (5009, DATE '2024-11-08', 16500.00, 'SI', 1, 2); -- Incluye 10% envio

INSERT INTO FACTURA_COMPRA (numero, fecha_compra_subasta, monto_total, envio, id_floristeria, id_casa_subastadora) 
VALUES (5010, DATE '2024-11-08', 9200.00, 'NO', 2, 4);
COMMIT;

-- 12. LOTES SUBASTADOS (Con índice BI entre 0.5 y 1.0)
INSERT INTO LOTE_SUBASTADO (numero, cantidad, precio_inicial, precio_final, bi, fecha_subasta, id_detalle, numero_factura) 
VALUES (8001, 10000, 1.10, 1.20, '0.95', DATE '2024-11-04', 1, 5001); -- BONNI

INSERT INTO LOTE_SUBASTADO (numero, cantidad, precio_inicial, precio_final, bi, fecha_subasta, id_detalle, numero_factura) 
VALUES (8002, 10000, 1.05, 1.15, '0.90', DATE '2024-11-04', 2, 5002); -- PINKY DREAM

INSERT INTO LOTE_SUBASTADO (numero, cantidad, precio_inicial, precio_final, bi, fecha_subasta, id_detalle, numero_factura) 
VALUES (8003, 15000, 1.30, 1.45, '0.98', DATE '2024-11-05', 4, 5003); -- Freedom Red

INSERT INTO LOTE_SUBASTADO (numero, cantidad, precio_inicial, precio_final, bi, fecha_subasta, id_detalle, numero_factura) 
VALUES (8004, 12000, 1.20, 1.25, '0.88', DATE '2024-11-05', 5, 5004); -- Mondial White

INSERT INTO LOTE_SUBASTADO (numero, cantidad, precio_inicial, precio_final, bi, fecha_subasta, id_detalle, numero_factura) 
VALUES (8005, 8000, 0.90, 1.00, '0.82', DATE '2024-11-06', 3, 5005); -- ALISTAIR

INSERT INTO LOTE_SUBASTADO (numero, cantidad, precio_inicial, precio_final, bi, fecha_subasta, id_detalle, numero_factura) 
VALUES (8006, 20000, 0.85, 0.90, '0.85', DATE '2024-11-06', 6, 5006); -- Master Red

INSERT INTO LOTE_SUBASTADO (numero, cantidad, precio_inicial, precio_final, bi, fecha_subasta, id_detalle, numero_factura) 
VALUES (8007, 5000, 1.20, 1.30, '0.92', DATE '2024-11-07', 7, 5007); -- Anastasia

INSERT INTO LOTE_SUBASTADO (numero, cantidad, precio_inicial, precio_final, bi, fecha_subasta, id_detalle, numero_factura) 
VALUES (8008, 10000, 1.15, 1.20, '0.89', DATE '2024-11-07', 8, 5008); -- Tulipan

INSERT INTO LOTE_SUBASTADO (numero, cantidad, precio_inicial, precio_final, bi, fecha_subasta, id_detalle, numero_factura) 
VALUES (8009, 8000, 1.80, 1.95, '0.96', DATE '2024-11-08', 9, 5009); -- Lirio

-- Lote que no se logró vender en la subasta (precio_final y factura en NULL como dice el enunciado):
INSERT INTO LOTE_SUBASTADO (numero, cantidad, precio_inicial, precio_final, bi, fecha_subasta, id_detalle, numero_factura) 
VALUES (8010, 5000, 1.00, NULL, '0.70', DATE '2024-11-08', 10, NULL);
COMMIT;

-- 13. PAGOS Y MULTAS (Multa del 20% por atraso en comisiones)
INSERT INTO PAGOS_MULTA (id, fecha_pago, monto, tipo, numero_contrato) 
VALUES (1, DATE '2024-03-10', 1200.00, 'Retraso de comisiones primer trimestre (20%)', 1003);

INSERT INTO PAGOS_MULTA (id, fecha_pago, monto, tipo, numero_contrato) 
VALUES (2, DATE '2024-04-12', 2500.00, 'Retraso en pago de comisiones mensuales', 1004);

INSERT INTO PAGOS_MULTA (id, fecha_pago, monto, tipo, numero_contrato) 
VALUES (3, DATE '2024-04-15', 850.00, 'Incumplimiento de horario de entrega de lotes', 1005);

INSERT INTO PAGOS_MULTA (id, fecha_pago, monto, tipo, numero_contrato) 
VALUES (4, DATE '2024-05-08', 1500.00, 'Retraso superior a 5 dias en comisiones', 1006);

INSERT INTO PAGOS_MULTA (id, fecha_pago, monto, tipo, numero_contrato) 
VALUES (5, DATE '2024-05-20', 3000.00, 'Multa por cancelacion anticipada de contrato', 1010);

INSERT INTO PAGOS_MULTA (id, fecha_pago, monto, tipo, numero_contrato) 
VALUES (6, DATE '2024-06-10', 950.00, 'Discrepancia en descripcion de calidad BI', 1007);

INSERT INTO PAGOS_MULTA (id, fecha_pago, monto, tipo, numero_contrato) 
VALUES (7, DATE '2024-06-15', 1800.00, 'Retraso de comisiones segundo trimestre', 1008);

INSERT INTO PAGOS_MULTA (id, fecha_pago, monto, tipo, numero_contrato) 
VALUES (8, DATE '2024-07-05', 1100.00, 'Falla en especificaciones de conservacion fria', 1009);

INSERT INTO PAGOS_MULTA (id, fecha_pago, monto, tipo, numero_contrato) 
VALUES (9, DATE '2024-08-10', 600.00, 'Atraso en entrega de documentacion fitosanitaria', 1002);

INSERT INTO PAGOS_MULTA (id, fecha_pago, monto, tipo, numero_contrato) 
VALUES (10, DATE '2024-09-12', 1350.00, 'Retraso de comisiones mensuales (20%)', 1004);
COMMIT;
