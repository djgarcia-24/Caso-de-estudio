--------------------------------------------------------
-- SCRIPT DE CREACIÓN DE TABLAS Y RESTRICCIONES
-- CASO DE ESTUDIO: SUBASTA DE FLORES
--------------------------------------------------------

-- 1. PAÍS (Debe ir de primera porque otras tablas dependen de ella)
CREATE TABLE PAIS (
    id          NUMBER(5) CONSTRAINT pk_pais PRIMARY KEY,
    nombre      VARCHAR2(70) NOT NULL
);

-- 2. CASA SUBASTADORA (David + Foreign Key a PAIS)
CREATE TABLE CASA_SUBASTADORA (
    id          NUMBER(5) CONSTRAINT pk_casa_subastadora PRIMARY KEY,
    nombre      VARCHAR2(70) NOT NULL,
    id_pais     NUMBER(5) NOT NULL,
    CONSTRAINT fk_casa_pais FOREIGN KEY (id_pais) REFERENCES PAIS(id)
);

-- 3. FLOR DE CORTE (Tabla de David)
CREATE TABLE FLOR_CORTE (
    id              NUMBER(6) CONSTRAINT pk_flor_corte PRIMARY KEY,
    nombre_comun    VARCHAR2(60) NOT NULL,
    genero_especie  VARCHAR2(70) NOT NULL,
    etimologia      VARCHAR2(250) NOT NULL,
    colores         VARCHAR2(150) NOT NULL,
    temperatura     NUMBER(3,1) NOT NULL
);

-- 4. FLORISTERÍA (Tabla de David)
CREATE TABLE FLORISTERIA (
    id          NUMBER(6) CONSTRAINT pk_floristeria PRIMARY KEY,
    nombre      VARCHAR2(70) NOT NULL,
    email       VARCHAR2(50) NOT NULL
);

-- 5. PRODUCTOR (Asignada a ti + FK a PAIS)
CREATE TABLE PRODUCTOR (
    id          NUMBER(6) CONSTRAINT pk_productor PRIMARY KEY,
    nombre      VARCHAR2(80) NOT NULL,
    pagina_web  VARCHAR2(120),
    direccion   VARCHAR2(200) NOT NULL,
    id_pais     NUMBER(5) NOT NULL,
    CONSTRAINT fk_prod_pais FOREIGN KEY (id_pais) REFERENCES PAIS(id)
);

-- 6. CONTACTO COMPRADOR (Asignada a ti + FK a FLORISTERIA)
CREATE TABLE CONTACTO_COMPRADOR (
    id              NUMBER(6) CONSTRAINT pk_contacto PRIMARY KEY,
    nombre          VARCHAR2(50) NOT NULL,
    apellido        VARCHAR2(50) NOT NULL,
    doc_identidad   VARCHAR2(20) NOT NULL,
    id_floristeria  NUMBER(6) NOT NULL,
    CONSTRAINT fk_cont_flor FOREIGN KEY (id_floristeria) REFERENCES FLORISTERIA(id)
);

-- 7. AFILIADO (Asignada a ti: relación N a M entre Floristería y Casa Subastadora)
CREATE TABLE AFILIADO (
    id_floristeria      NUMBER(6) NOT NULL,
    id_casa_subastadora NUMBER(5) NOT NULL,
    fecha_afiliacion    DATE DEFAULT SYSDATE NOT NULL,
    CONSTRAINT pk_afiliado PRIMARY KEY (id_floristeria, id_casa_subastadora),
    CONSTRAINT fk_afiliado_flor FOREIGN KEY (id_floristeria) REFERENCES FLORISTERIA(id),
    CONSTRAINT fk_afiliado_casa FOREIGN KEY (id_casa_subastadora) REFERENCES CASA_SUBASTADORA(id)
);

-- 8. CATÁLOGO DEL PRODUCTOR (Asignada a ti + FKs a PRODUCTOR y FLOR_CORTE)
CREATE TABLE CATALOGO_PRODUCTOR (
    cod_ubn         NUMBER(8) NOT NULL,
    id_productor    NUMBER(6) NOT NULL,
    id_flor         NUMBER(6) NOT NULL,
    nombre_propio   VARCHAR2(80) NOT NULL,
    descripcion     VARCHAR2(255),
    CONSTRAINT pk_cat_productor PRIMARY KEY (cod_ubn, id_productor),
    CONSTRAINT fk_cat_prod FOREIGN KEY (id_productor) REFERENCES PRODUCTOR(id),
    CONSTRAINT fk_cat_flor FOREIGN KEY (id_flor) REFERENCES FLOR_CORTE(id)
);

-- 9. CONTRATO (Productor - Casa Subastadora, incluye renovación recursiva)
CREATE TABLE CONTRATO (
    numero                  NUMBER(8) CONSTRAINT pk_contrato PRIMARY KEY,
    produccion_total        NUMBER(10) NOT NULL,
    clasificacion           VARCHAR2(30) NOT NULL,
    fecha_emision           DATE DEFAULT SYSDATE NOT NULL,
    cancelado               VARCHAR2(2) DEFAULT 'NO' NOT NULL CONSTRAINT chk_cont_canc CHECK (cancelado IN ('SI', 'NO')),
    id_productor            NUMBER(6) NOT NULL,
    id_casa_subastadora     NUMBER(5) NOT NULL,
    num_contrato_renovado   NUMBER(8),
    CONSTRAINT fk_cont_prod FOREIGN KEY (id_productor) REFERENCES PRODUCTOR(id),
    CONSTRAINT fk_cont_casa FOREIGN KEY (id_casa_subastadora) REFERENCES CASA_SUBASTADORA(id),
    CONSTRAINT fk_cont_renov FOREIGN KEY (num_contrato_renovado) REFERENCES CONTRATO(numero)
);

-- 10. DETALLE DEL CONTRATO (Relaciona el Contrato con el Catálogo)
CREATE TABLE DETALLE_CONTRATO (
    id_detalle      NUMBER(8) CONSTRAINT pk_det_contrato PRIMARY KEY,
    numero_contrato NUMBER(8) NOT NULL,
    cod_ubn         NUMBER(8) NOT NULL,
    id_productor    NUMBER(6) NOT NULL,
    cantidad        NUMBER(8) NOT NULL,
    CONSTRAINT fk_det_contrato FOREIGN KEY (numero_contrato) REFERENCES CONTRATO(numero),
    CONSTRAINT fk_det_catalogo FOREIGN KEY (cod_ubn, id_productor) REFERENCES CATALOGO_PRODUCTOR(cod_ubn, id_productor)
);

-- 11. FACTURA DE COMPRA (Emitida al comprador afiliado)
CREATE TABLE FACTURA_COMPRA (
    numero                  NUMBER(8) CONSTRAINT pk_factura PRIMARY KEY,
    fecha_compra_subasta    DATE DEFAULT SYSDATE NOT NULL,
    monto_total             NUMBER(12,2) DEFAULT 0 NOT NULL,
    envio                   VARCHAR2(2) DEFAULT 'NO' CONSTRAINT chk_fact_envio CHECK (envio IN ('SI', 'NO')),
    id_floristeria          NUMBER(6) NOT NULL,
    id_casa_subastadora     NUMBER(5) NOT NULL,
    CONSTRAINT fk_factura_afiliado FOREIGN KEY (id_floristeria, id_casa_subastadora) 
        REFERENCES AFILIADO(id_floristeria, id_casa_subastadora)
);

-- 12. LOTE SUBASTADO (Flores puestas en subasta)
CREATE TABLE LOTE_SUBASTADO (
    numero          NUMBER(8) CONSTRAINT pk_lote PRIMARY KEY,
    cantidad        NUMBER(8) NOT NULL,
    precio_inicial  NUMBER(10,2) NOT NULL,
    precio_final    NUMBER(10,2),
    bi              VARCHAR2(20),
    fecha_subasta   DATE NOT NULL,
    id_detalle      NUMBER(8) NOT NULL,
    numero_factura  NUMBER(8),
    CONSTRAINT fk_lote_detalle FOREIGN KEY (id_detalle) REFERENCES DETALLE_CONTRATO(id_detalle),
    CONSTRAINT fk_lote_factura FOREIGN KEY (numero_factura) REFERENCES FACTURA_COMPRA(numero)
);

-- 13. PAGOS Y MULTAS (Sanciones a contratos)
CREATE TABLE PAGOS_MULTA (
    id              NUMBER(8) CONSTRAINT pk_pagos_multa PRIMARY KEY,
    fecha_pago      DATE DEFAULT SYSDATE NOT NULL,
    monto           NUMBER(10,2) NOT NULL,
    tipo            VARCHAR2(50) NOT NULL,
    numero_contrato NUMBER(8) NOT NULL,
    CONSTRAINT fk_multa_contrato FOREIGN KEY (numero_contrato) REFERENCES CONTRATO(numero)
);