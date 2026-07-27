-- ============================================================================
-- PROJETO SUPERSTORE - ESTRUTURAÇÃO DO BANCO (POSTGRESQL)
-- ============================================================================

-- 1. LIMPEZA PREVENTIVA (Caso as tabelas já existam)
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS product CASCADE;
DROP TABLE IF EXISTS location CASCADE;
DROP TABLE IF EXISTS customer CASCADE;

-- ----------------------------------------------------------------------------
-- 2. TABELA DE CLIENTES (Origem: superstore.csv)
-- ----------------------------------------------------------------------------
CREATE TABLE customer (
    customer_id   VARCHAR(20),
    customer_name VARCHAR(255),
    segment       VARCHAR(50)
);

-- ----------------------------------------------------------------------------
-- 3. TABELA DE PRODUTOS (Origem: product.csv)
-- ----------------------------------------------------------------------------
CREATE TABLE product (
    product_id   VARCHAR(50),
    category     VARCHAR(100),
    sub_category VARCHAR(100),
    product_name VARCHAR(255)
);

-- ----------------------------------------------------------------------------
-- 4. TABELA DE LOCALIZAÇÃO (Origem: location.csv)
-- ----------------------------------------------------------------------------
CREATE TABLE location (
    order_id    VARCHAR(50),
    country     VARCHAR(100),
    city        VARCHAR(100),
    state       VARCHAR(100),
    postal_code VARCHAR(20),
    region      VARCHAR(50)
);

-- ----------------------------------------------------------------------------
-- 5. TABELA DE PEDIDOS / VENDAS (Origem: orders.csv)
-- ----------------------------------------------------------------------------
CREATE TABLE orders (
    order_id    VARCHAR(50),
    order_date  DATE,
    ship_date   DATE,
    ship_mode   VARCHAR(50),
    customer_id VARCHAR(20),
    product_id  VARCHAR(50),
    sales       DECIMAL(10,2),
    quantity    INT,
    discount    DECIMAL(5,2),
    profit      DECIMAL(10,2)
);


select * from product p ;
select * from customer c  ;
select * from orders o ;
select * from "location" l  ;




