
ALTER SESSION SET CURRENT_SCHEMA = MERCADO_INT_FLORES;

--------------------------------------------------------

-- =====================================================
-- 1. ÍNDICES SOBRE FOREIGN KEYS (Optimización de JOINs)
-- =====================================================

-- Casa Subastadora -> Pais
CREATE INDEX IDX_FK_CASA_PAIS 
ON CASA_SUBASTADORA (ID_PAIS);

-- Productor -> Pais
CREATE INDEX IDX_FK_PROD_PAIS 
ON PRODUCTOR (ID_PAIS);

-- Afiliado -> Casa Subastadora
CREATE INDEX IDX_FK_AFILIADO_CASA 
ON AFILIADO (ID_CASA_SUBASTADORA);

-- Catalogo Productor -> Productor
CREATE INDEX IDX_FK_CAT_PROD 
ON CATALOGO_PRODUCTOR (ID_PRODUCTOR);

-- Contrato -> Productor
CREATE INDEX IDX_FK_CONT_PROD 
ON CONTRATO (ID_PRODUCTOR);

-- Contrato -> Renovación recursiva
CREATE INDEX IDX_FK_CONT_RENOV 
ON CONTRATO (ID_CASA_SUBASTADORA, ID_PRODUCTOR, NUM_CONTRATO_RENOVADO);

-- Detalle Contrato -> Catalogo Productor
CREATE INDEX IDX_FK_DET_CAT 
ON DETALLE_CONTRATO (ID_FLOR_CORTE, ID_PRODUCTOR, COD_VBN_CATALOGO);

-- Detalle Contrato -> Contrato
CREATE INDEX IDX_FK_DET_CONT 
ON DETALLE_CONTRATO (ID_CASA_SUBASTADORA, ID_PRODUCTOR, NUMERO_CONTRATO);

-- Pagos Multa -> Contrato
CREATE INDEX IDX_FK_PAG_CONT 
ON PAGOS_MULTA (ID_CASA_SUBASTADORA, ID_PRODUCTOR, NUMERO_CONTRATO);

-- Lote Subastado -> Detalle Contrato
CREATE INDEX IDX_FK_LOTE_DETALLE 
ON LOTE_SUBASTADO (ID_PRODUCTOR, ID_CASA_SUBASTADORA, ID_FLOR_CORTE, COD_VBN_CATALOGO, NUMERO_CONTRATO);

-- Factura Compra -> Afiliado
CREATE INDEX IDX_FK_FACTURA_AFILIADO 
ON FACTURA_COMPRA (ID_FLORISTERIA, ID_CASA_SUBASTADORA);


-- =====================================================
-- 2. ÍNDICES DE NEGOCIO (Filtros frecuentes en WHERE)
-- =====================================================

-- El reloj de subastas filtra diariamente los lotes por fecha:
CREATE INDEX IDX_LOTE_FECHA 
ON LOTE_SUBASTADO (FECHA_SUBASTA);

-- Los compradores y pantallas filtran por índice de calidad BI (0.5 a 1.0):
CREATE INDEX IDX_LOTE_BI 
ON LOTE_SUBASTADO (BI);

-- Búsqueda rápida de flores por nombre común:
CREATE INDEX IDX_FLOR_NOMBRE 
ON FLOR_CORTE (NOMBRE_COMUN);

-- Consultas frecuentes de contratos activos vs cancelados:
CREATE INDEX IDX_CONTRATO_CANC 
ON CONTRATO (CANCELADO);

-- Búsqueda de facturas en rangos de fechas:
CREATE INDEX IDX_FACTURA_FECHA 
ON FACTURA_COMPRA (FECHA_COMPRA_SUBASTA);