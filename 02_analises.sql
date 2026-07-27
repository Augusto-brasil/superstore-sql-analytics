-- ============================================================================
-- PROJETO SUPERSTORE - PERGUNTAS DE NEGÓCIO E ANÁLISE EXPLORATÓRIA
-- SGBD: PostgreSQL
-- ============================================================================


-- ----------------------------------------------------------------------------
-- 🛒 SEÇÃO 1: ANÁLISE DE PRODUTOS E PORTFÓLIO
-- ----------------------------------------------------------------------------

-- PERGUNTA 1: Quantas categorias distintas de produtos a Superstore comercializa?
SELECT 
    COUNT(DISTINCT category) AS total_categorias 
FROM product;

-- PERGUNTA 2: Quais são essas categorias?
SELECT 
    category AS categoria 
FROM product 
GROUP BY category;

-- PERGUNTA 3: Quais subcategorias compõem a linha de 'Office Supplies'?
SELECT 
    sub_category AS subcategoria 
FROM product 
WHERE category = 'Office Supplies' 
GROUP BY sub_category;

-- PERGUNTA 4: Qual é a variedade total de produtos (SKUs) disponíveis no catálogo?
SELECT 
    COUNT(DISTINCT product_id) AS total_skus 
FROM product;


-- ----------------------------------------------------------------------------
-- 👥 SEÇÃO 2: PERFIL E COMPORTAMENTO DA BASE DE CLIENTES
-- ----------------------------------------------------------------------------

-- PERGUNTA 5: Qual é o tamanho total da base de clientes ativos?
SELECT 
    COUNT(DISTINCT customer_id) AS total_clientes 
FROM customer;

-- PERGUNTA 6: Como a base de clientes está distribuída entre os segmentos de mercado?
SELECT 
    segment AS segmento, 
    COUNT(DISTINCT customer_name) AS total_clientes 
FROM customer 
GROUP BY segment 
ORDER BY total_clientes DESC;


-- ----------------------------------------------------------------------------
-- 🌍 SEÇÃO 3: DESEMPENHO GEOGRÁFICO DE VENDAS
-- ----------------------------------------------------------------------------

-- CRIAÇÃO DA VIEW BASE COM JOIN (Essencial para as consultas abaixo funcionarem!)
CREATE OR REPLACE VIEW vendas_regiao AS
SELECT 
    l.region   AS regiao,
    l.state    AS estado,
    l.city     AS cidade,
    o.sales    AS vendas
FROM orders o 
INNER JOIN location l ON (o.order_id = l.order_id);


-- PERGUNTA 7: Qual é o faturamento total gerado por Região?
SELECT 
    regiao,
    SUM(vendas) AS receita_total
FROM vendas_regiao
GROUP BY regiao
ORDER BY receita_total DESC;


-- PERGUNTA 8: Quais são os Estados e Cidades que mais faturam na empresa?

-- Vendas por Estado:
SELECT 
    estado,
    SUM(vendas) AS receita_total
FROM vendas_regiao 
GROUP BY estado
ORDER BY receita_total DESC;

-- Vendas por Cidade:
SELECT 
    cidade,
    SUM(vendas) AS receita_total
FROM vendas_regiao 
GROUP BY cidade
ORDER BY receita_total DESC;


-- ----------------------------------------------------------------------------
-- 🏆 SEÇÃO 4: RANKING DE DESEMPENHO (WINDOW FUNCTIONS & CTE)
-- ----------------------------------------------------------------------------

-- PERGUNTA 9: Quais são os TOP 3 Estados com maior faturamento dentro de cada Região?
CREATE OR REPLACE VIEW top_03_regiao AS 
WITH receita_por_estado AS (
    SELECT 
        regiao,
        estado,
        SUM(vendas) AS receita
    FROM vendas_regiao
    GROUP BY regiao, estado
),
ranking_regiao AS (
    SELECT 
        DENSE_RANK() OVER (PARTITION BY regiao ORDER BY receita DESC) AS rk,
        regiao,
        estado,
        receita
    FROM receita_por_estado
)
SELECT 
    rk AS ranking, 
    regiao, 
    estado, 
    receita
FROM ranking_regiao
WHERE rk <= 3
ORDER BY regiao, rk;

-- Consulta do resultado da View:
SELECT * FROM top_03_regiao;