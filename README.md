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
```

🧠 Abstração de Negócio & Insights Extraídos (SQL Avançado)
Mais do que escrever sintaxe SQL, este projeto aplicou o "Método das 3 Perguntas Sagradas" para traduzir dores de negócio em queries estruturadas:

- Por quem o dado será agrupado? (Dimensão / GROUP BY)
- O que precisa ser medido? (Métrica / Funções de Agregação)
- Existe alguma restrição? (Filtro / WHERE)

Abaixo estão os 3 principais estudos analíticos gerados na camada Gold do banco:

### 1. Tempestade Perfeita de Saúde Comportamental (Feature Engineering)
Problema: Identificar a penetração de múltiplos fatores de risco combinados (Sono Ruim + Álcool Alto + Fumante Ativo) por Faixa Etária.

   - Abstração Aplicada: Agrupamento condicional por faixas etárias utilizando CASE WHEN combinado com métricas de penetração percentual. Essencial para times de Ciência de Dados criarem scores de risco para modelos preditivos.

### 2. Profiling Multidimensional de Renda (Agregações Complexas)
Problema: Analisar o comportamento financeiro (income) de pacientes com histórico de doença mental, cruzando estado civil e status de emprego de forma hierárquica.

  - Abstração Aplicada: Utilização do operador avançado CUBE, gerando relatórios de todas as combinações possíveis de sub-agregações em uma única passagem pelos dados. Ajuda o time de engenharia a rastrear volatilidades e criar regras de Data Quality.

### 3. Análise Estatística de Idade (Distribuição de Dados)
Problema: Entender o espalhamento estatístico e demográfico dos registros no banco.

   - Abstração Aplicada: Computação de Média, Desvio Padrão (STDDEV) e fatiamento por quartis estatísticos (Q1, Mediana/Q2, Q3) através da função PERCENTILE_CONT.

(Os scripts SQL completos com a resolução dos desafios e análises de sequência/média móvel encontram-se na pasta /sql).

## 🚀 Principais Aprendizados como Engenheiro de Dados  

- **Isolamento com Docker:** Entendimento prático de sistemas de arquivos isolados e uso do docker cp para transferência segura de volumes.
- **Data Lineage (DVC):** Gerenciamento e tagueamento de grandes volumes de dados sem poluir o histórico de commits do Git.
- **Performance em Ingestão:** Uso do comando COPY com mapeamento explícito de colunas, evitando o erro clássico de tipagem com campos SERIAL PRIMARY KEY.
- **Pensamento Analítico:** Capacidade de fatiar um enunciado de negócio complexo e estruturar agrupamentos, filtros e métricas antes de iniciar a codificação.

✉️ Contato: Halbert Soares - www.linkedin.com/in/halbert-soares-252a7393
