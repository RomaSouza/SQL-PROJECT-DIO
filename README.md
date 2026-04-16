# 🛒 E-commerce Database

Relational database project designed for an e-commerce system, covering customers, products, orders, payments, inventory, suppliers, sellers, and shipping.

---

## 📌 Overview

This project implements a structured and normalized database using SQL, focusing on data integrity, scalability, and clear business rules. It supports both individual (CPF) and company (CNPJ) customers, along with full product lifecycle management.

(PS. There are two scripts because the non refined one was the original one that the tutor helped us do. The Refined version has some modifications that she asked for.)

---

## 🛠️ Tech Stack

* **Database:** MySQL
* **Language:** SQL (DDL & DML)
* **Modeling:** Relational

---

## 🧱 Database Structure

### Main Entities

* **Clients** – Individual and company customers
* **Products** – Product catalog with categories and ratings
* **Orders** – Order management and status tracking
* **Payments** – Payment limits and methods
* **Suppliers** – Product providers
* **Sellers** – Marketplace sellers (PF/PJ)
* **Inventory** – Stock and storage locations
* **Shipping** – Delivery tracking

---

## 🔗 Relationships

* One-to-many:

  * Client → Orders
  * Client → Payment

* Many-to-many (via junction tables):

  * Products ↔ Sellers
  * Products ↔ Suppliers
  * Products ↔ Orders
  * Payments ↔ Payment Methods

---

## ⚙️ Key Features

* ✔️ Support for **CPF and CNPJ validation**
* ✔️ Data integrity with **PRIMARY KEY** and **FOREIGN KEY**
* ✔️ Business rules enforced using **CHECK constraints**
* ✔️ Controlled values using **ENUM**
* ✔️ Scalable and normalized schema
* ✔️ Inventory tracking by location

---

## 🧪 Database Operations

### DDL (Data Definition)

* `CREATE DATABASE`
* `CREATE TABLE`
* `ALTER TABLE`
* Constraints:

  * `PRIMARY KEY`
  * `FOREIGN KEY`
  * `UNIQUE`
  * `CHECK`

### DML (Data Manipulation)

* `INSERT INTO`
* `SELECT`

---

## 🔎 Queries Implemented

### 📊 Q1: Orders per Client

Returns the total number of orders for each client, including those without orders.

### 🔍 Q2: Sellers also acting as Suppliers

Identifies sellers whose CNPJ matches a supplier.

### 📦 Q3: Product, Supplier and Inventory

Displays product supply chain and stock distribution.

### 📋 Q4: Supplier Product List

Lists all products provided by each supplier with quantities.

---

## 📌 Technical Notes

* `ENUM` improves consistency but reduces portability across DBMS
* `CHECK` constraints require modern MySQL versions
* Normalization reduces redundancy and improves performance
* Clear entity separation enhances scalability

---

# 🇧🇷 Versão em Português

## 📌 Visão Geral

Projeto de banco de dados relacional para um sistema de e-commerce, com foco em integridade, escalabilidade e organização dos dados.

(PS. Tem dois scripts porque a versão não refinada foi a que a tutora orintou a fazer de primeira mão. A versão refinada tem algumas mudanças que a mesma solicitou a gente a fazer e algumas queries a mais.)

---

## 🛠️ Tecnologias

* **Banco de Dados:** MySQL
* **Linguagem:** SQL
* **Modelagem:** Relacional

---

## 🧱 Estrutura

### Entidades Principais

* **Clientes** – Pessoa Física e Jurídica
* **Produtos** – Catálogo com categorias
* **Pedidos** – Controle de pedidos
* **Pagamentos** – Métodos e limites
* **Fornecedores** – Origem dos produtos
* **Vendedores** – Marketplace
* **Estoque** – Armazenamento
* **Envio** – Rastreamento

---

## 🔗 Relacionamentos

* Um-para-muitos:

  * Cliente → Pedido
  * Cliente → Pagamento

* Muitos-para-muitos:

  * Produto ↔ Vendedor
  * Produto ↔ Fornecedor
  * Produto ↔ Pedido
  * Pagamento ↔ Forma de pagamento

---

## ⚙️ Funcionalidades

* ✔️ Validação de CPF e CNPJ
* ✔️ Integridade referencial com chaves
* ✔️ Regras de negócio com `CHECK`
* ✔️ Controle de valores com `ENUM`
* ✔️ Banco normalizado
* ✔️ Controle de estoque por localização

---

## 🧪 Operações

### DDL

* Criação de banco e tabelas
* Alterações estruturais
* Definição de constraints

### DML

* Inserção de dados
* Consultas

---

## 🔎 Consultas

* **Q1:** Pedidos por cliente
* **Q2:** Vendedores que também são fornecedores
* **Q3:** Relação produto × fornecedor × estoque
* **Q4:** Produtos por fornecedor

---

## 📌 Observações

* `ENUM` melhora consistência, mas reduz portabilidade
* `CHECK` depende da versão do MySQL
* Modelagem normalizada evita redundância
* Estrutura preparada para crescimento

---

## 🚀 How to Run

```sql
-- Create database
CREATE DATABASE ecommerce_refined;

-- Select database
USE ecommerce_refined;

-- Run all scripts (tables + inserts + queries)
```

---

## 👨‍💻 Author

Developed as a relational database modeling project for e-commerce systems.
