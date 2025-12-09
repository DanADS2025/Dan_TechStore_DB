# Dan_TechStore - Sistema de Banco de Dados 

## 📋 Descrição do Projeto
Este projeto consiste na modelagem e implementação de um banco de dados relacional para a **Dan_TechStore**, uma loja de informática online. [cite_start]O sistema gerencia o fluxo de vendas, desde o cadastro de clientes e produtos até o controle de estoque e pedidos[cite: 2, 33].

## 🛠️ Tecnologias Utilizadas
* **Linguagem:** SQL (Structured Query Language)
* **Banco de Dados:** MySQL / MariaDB
* **Ferramentas:** VS Code / MySQL Workbench

## 📂 Estrutura dos Arquivos
O projeto está dividido em scripts sequenciais para facilitar a execução:

1.  **`1_tabelas.sql`**: Script DDL para criação do banco de dados e das tabelas (Cliente, Produto, Pedido, Estoque, etc.) com suas chaves primárias e estrangeiras.
2.  **`2_dados.sql`**: Script DML contendo comandos `INSERT` para povoar o banco com dados fictícios de categorias, produtos e clientes para testes.
3.  **`3_scripts_consulta.sql`**: Contém exemplos práticos de manipulação de dados, incluindo:
    * `SELECT` com `JOIN` e `WHERE`.
    * `UPDATE` para alteração de preços e estoque.
    * `DELETE` para remoção de registros.

## 🚀 Como Executar
1.  Abra seu cliente SQL (MySQL Workbench, DBeaver, ou extensão do VS Code).
2.  Execute os arquivos na ordem numérica (1, depois 2, depois 3).
3.  Verifique os resultados das consultas na grade de resultados.
