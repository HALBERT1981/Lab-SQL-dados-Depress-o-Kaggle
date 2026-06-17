# 📊 Ingestão de Dados & Analytics Avançado: Dataset de Depressão do Kaggle

[![SQL](https://img.shields.io/badge/SQL-PostgreSQL%2017-blue)](https://www.postgresql.org/)
[![Docker](https://img.shields.io/badge/Docker-Container-blue)](https://www.docker.com/)
[![DVC](https://img.shields.io/badge/DVC-Data%20Version%20Control-darkgreen)](https://dvc.org/)
[![Git](https://img.shields.io/badge/Git-Version%20Control-orange)](https://git-scm.com/)

Este projeto demonstra a implementação de um pipeline de dados local voltado para Engenharia de Dados e Analytics. O objetivo principal foi realizar o versionamento de dados de um dataset do Kaggle utilizando **DVC (Data Version Control)**, estruturar um ambiente de banco de dados relacional via **Docker (PostgreSQL)**, realizar a ingestão de dados em massa de forma performática (`COPY`) e extrair insights analíticos de alto valor utilizando **SQL Avançado**.

---

## 💱 Arquitetura e Stack Tecnológica

O projeto foi desenhado seguindo as melhores práticas da indústria para desacoplamento de código e dados, além de isolamento de infraestrutura:

* **Controle de Versão de Código:** Git & GitHub.
* **Controle de Versão de Dados (Data Lineage):** DVC (Data Version Control) integrado com **Google Drive** como storage remoto, garantindo que arquivos pesados (`.csv`) não sobrecarreguem o repositório Git.
* **Banco de Dados:** PostgreSQL 17.5 rodando de forma isolada dentro de um container **Docker**.
* **Interface de Administração:** pgAdmin 4 conectado à porta mapeada do container.

---

## 📁 Estrutura do Projeto

```text
├── .dvc/                   # Configurações internas do DVC
├── data/                   
│   ├── .gitignore          # Instrui o Git a ignorar os dados reais
│   └── depression_data.csv.dvc # Ponteiro do DVC para o arquivo real
├── sql/
│   ├── table_ddl.sql       # Script de criação de tabelas e schemas
│   └── analytical_queries.sql # Queries avançadas e análises de negócio
├── .gitignore              # Ignora arquivos temporários e logs
└── README.md               # Documentação do projeto
