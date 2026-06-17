
SELECT * FROM kaggle_lab2.analise_depressao LIMIT 50;

-- Lab 2 - Sumarização de Dados (Métricas por Status de Emprego)
-- Objetivo: Mostrar volumetria, comportamento financeiro e histórico de saúde por tipo de emprego.
-- Dica: Cuidado com o tratamento de nulos na renda (income) simulando a lógica da DSA.

SELECT
	employment_status
	COUNT(*) AS total_pacientes,
	SUM (income) AS total_renda_acumulada,
	ROUND(AVG)


-- Lab 2 - Distribuição de Dados (Análise de Idade por Emprego e Estado Civil)
-- Objetivo: Entender o espalhamento estatístico da idade dos pacientes avaliados.
-- Apresenta: Média, Desvio Padrão, Mínimo, Máximo e os Quartis (Q1, Q2/Mediana, Q3).

SELECT
    employment_status,
    marital_status,
    COUNT(*) AS quantidade_registros,
    ROUND(AVG(age)::NUMERIC, 2) AS media_idade,
    ROUND(STDDEV(age)::NUMERIC, 2) AS desvio_padrao_idade,
    MIN(age) AS menor_idade,
    MAX(age) AS maior_idade,
    ROUND((PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY age))::NUMERIC, 2) AS primeiro_quartil,
    ROUND((PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY age))::NUMERIC, 2) AS mediana_idade,
    ROUND((PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY age))::NUMERIC, 2) AS terceiro_quartil
FROM
    kaggle_lab2.analise_depressao
GROUP BY
    employment_status, marital_status
ORDER BY
    employment_status, marital_status;


-- Lab 2 - Análise Multivariada com Filtros Dinâmicos e Rankings
-- Objetivo: Calcular médias gerais e aplicar a cláusula FILTER para segmentar a média de renda
-- apenas de quem já possui histórico de doença mental, ranqueando os grupos.

SELECT
    A.employment_status,
    A.marital_status,
    ROUND(AVG(A.age), 2) AS media_idade,
    DENSE_RANK() OVER (ORDER BY AVG(A.age) DESC) AS rank_media_idade,
    ROUND(AVG(A.income), 2) AS media_renda,
    DENSE_RANK() OVER (ORDER BY AVG(A.income) DESC) AS rank_media_renda,
    COUNT(A.*) AS total_registros,
    -- Uso do FILTER condicional padrão DSA
    COALESCE(ROUND(AVG(A.income) FILTER (WHERE A.history_of_mental_illness = 'Yes'), 2), 0) AS media_renda_com_historico,
    DENSE_RANK() OVER (ORDER BY COALESCE(ROUND(AVG(A.income) FILTER (WHERE A.history_of_mental_illness = 'Yes'), 2), 0) DESC) AS rank_media_renda_historico
FROM
    kaggle_lab2.analise_depressao A
WHERE 
    A.employment_status IN ('Employed', 'Unemployed', 'Student')
GROUP BY
    A.employment_status, A.marital_status
ORDER BY 
    rank_media_idade, rank_media_renda;


-- Lab 2 - Identificação de Outliers (Mapeando anomalias na Renda com IQR)
-- Objetivo: Identificar pacientes com rendas muito discrepantes dentro do seu grupo de emprego/estado civil.
-- Regra aplicada da DSA: Outliers abaixo de Q1 - 0.5 * IQR ou acima de Q3 + 0.5 * IQR.

WITH Estatisticas AS (
    SELECT
        employment_status,
        marital_status,
        PERCENTILE_CONT(0.25) WITHIN GROUP (ORDER BY income) AS q1,
        PERCENTILE_CONT(0.75) WITHIN GROUP (ORDER BY income) AS q3
    FROM
        kaggle_lab2.analise_depressao
    GROUP BY
        employment_status, marital_status
),
LimitesOutliers AS (
    SELECT
        employment_status,
        marital_status,
        q1,
        q3,
        q1 - 0.5 * (q3 - q1) AS limite_inferior,
        q3 + 0.5 * (q3 - q1) AS limite_superior
    FROM
        Estatisticas
)
SELECT
    L.id,
    L.name,
    L.employment_status,
    L.marital_status,
    L.income
FROM
    kaggle_lab2.analise_depressao L
INNER JOIN
    LimitesOutliers E
ON
    L.employment_status = E.employment_status AND L.marital_status = E.marital_status
WHERE
    L.income < E.limite_inferior OR L.income > E.limite_superior
ORDER BY
    L.income DESC, L.employment_status;


-- Lab 2 - Análise de Sequência (A Query com o ERRO de Lógica Clássico da DSA)
-- Objetivo: Tentar calcular a média móvel da renda dos últimos 3 registros inseridos (baseado no ID).
-- Lembre-se: Esta query contém a falha de "explosão de linhas" provocada pelo JOIN + RANGE BETWEEN.

WITH RegistrosOrdenados AS (
    SELECT
        id,
        employment_status,
        marital_status,
        income,
        ROW_NUMBER() OVER (PARTITION BY employment_status ORDER BY id) AS ordem
    FROM
        kaggle_lab2.analise_depressao
),
MediaMovelBugada AS (
    SELECT
        L1.employment_status,
        L1.id,
        L1.marital_status,
        L1.income,
        ROUND(AVG(L2.income) OVER (PARTITION BY L1.employment_status ORDER BY L1.ordem RANGE BETWEEN 2 PRECEDING AND CURRENT ROW), 2) AS media_movel_3registros
    FROM
        RegistrosOrdenados L1
    JOIN
        RegistrosOrdenados L2 ON L1.employment_status = L2.employment_status AND L1.ordem BETWEEN L2.ordem - 2 AND L2.ordem
)
SELECT
    M.employment_status,
    M.marital_status,
    M.id,
    M.income,
    M.media_movel_3registros,
    DENSE_RANK() OVER (PARTITION BY M.id ORDER BY M.media_movel_3registros DESC) AS rank_media_movel
FROM
    MediaMovelBugada M
ORDER BY
    M.id, rank_media_movel;