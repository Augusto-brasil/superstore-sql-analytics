# 🛒 Projeto Superstore — Análise Exploratória e Modelagem Relacional (PostgreSQL)

Este repositório contém a modelagem de dados, normalização e consultas analíticas para a base de dados comercial da **Superstore**, focando na resolução de **perguntas de negócio** essenciais para a tomada de decisão estratégica do CEO e da liderança executiva.

O projeto demonstra a transição de uma estrutura desnormalizada de dados brutos (*flat*) fornecidos pelo CEO para um **Modelo Relacional Normalizado**, garantindo integridade e consultas de alta performance utilizando `JOIN`s, Views, CTEs e Window Functions em **PostgreSQL**.

---

## 📌 Visão Geral do Projeto

A pedido do **CEO da Superstore**, a equipe de dados recebeu o conjunto de arquivos CSV brutos da operação comercial para extrair análises e respondê-los a perguntas estratégicas sobre o faturamento, perfil de clientes e abrangência geográfica das vendas.

### 📊 Métricas Principais da Base
* **Faturamento Total Analisado:** ~$2.297.200,86
* **Total de Pedidos:** 5.009 pedidos
* **Base de Clientes Ativos:** 793 clientes
* **Variedade de Produtos (SKUs):** 1.862 produtos

---

## 🛠️ Tecnologias Utilizadas

* **SGBD:** PostgreSQL
* **Linguagem SQL:** ANSI SQL / PostgreSQL Dialect
* **IDE / Cliente SQL:** DBeaver
* **Modelagem:** Normalização Relacional (Chaves de Ligação, `JOIN`s e Views Analíticas)

---

## 🗂️ Arquitetura e Estrutura do Banco de Dados

A partir dos dados brutos entregues pelo CEO, a estrutura foi normalizada e dividida em **4 tabelas relacionais** interligadas na pasta `data/`:

1. **`customer`**: Cadastro de clientes e seus segmentos (`Consumer`, `Corporate`, `Home Office`).
2. **`product`**: Catálogo de produtos por categoria e subcategoria.
3. **`location`**: Dados geográficos vinculados aos pedidos (`region`, `state`, `city`, `postal_code`).
4. **`orders`**: Tabela fato com as movimentações financeiras (`sales`, `quantity`, `discount`, `profit`).

### 🔗 Relacionamentos entre Tabelas
* `orders.customer_id` $\rightarrow$ `customer.customer_id`
* `orders.product_id` $\rightarrow$ `product.product_id`
* `orders.order_id` $\rightarrow$ `location.order_id`

---

## ❓ Perguntas de Negócio Respondidas ao CEO

O script analítico (`02_analises.sql`) foi construído para responder às seguintes demandas da diretoria:

### 1. Portfólio de Produtos
* **Quantas e quais são as categorias de produtos comercializadas?**  
  > *Insight:* A empresa opera com 3 categorias principais (`Technology`, `Furniture` e `Office Supplies`), subdivididas em 17 subcategorias.
* **Qual é o total de produtos cadastrados?**  
  > *Insight:* O portfólio conta com **1.862 SKUs únicos**.

### 2. Comportamento e Segmentação de Clientes
* **Como a base de clientes está distribuída entre os segmentos de mercado?**  
  > *Insight:* O segmento **Consumer** lidera com **409 clientes**, seguido por **Corporate** (236) e **Home Office** (148).

### 3. Análise Geográfica de Vendas (`JOIN`s & Views)
* **Qual é a distribuição do faturamento por Região, Estado e Cidade?**  
  > *Insight:* Através do cruzamento das tabelas `orders` e `location` na View `vendas_regiao`, o CEO pode monitorar o faturamento contínuo por polo regional.

### 4. Rankings Regionais (CTEs & Window Functions)
* **Quais são os TOP 3 Estados com maior faturamento em cada Região?**  
  > *Insight:* Utilizando Common Table Expressions (CTEs) e a função de janela `DENSE_RANK()`, a View `top_03_regiao` mapeia os principais polos geradores de receita por área geográfica.

---

## 📁 Estrutura do Repositório

```text
SQL_PostgreSQL_Superstore/
│
├── 📁 data/                 -- Arquivos CSV brutos fornecidos pelo CEO
│   ├── customers.csv
│   ├── location.csv
│   ├── orders.csv
│   └── product.csv
│
├── 📜 01_schema.sql         -- Script DDL de criação das tabelas no PostgreSQL
├── 📜 02_analises.sql       -- Consultas analíticas, JOINs, Views, CTEs e Window Functions
└── 📘 README.md             -- Documentação do projeto