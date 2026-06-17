-- Insight 2: Profiling multidimensional de Renda usando CUBE (Agrega tudo de forma hierárquica)
-- O objetivo principal desta consulta SQL é realizar uma análise estatística multidimensional da renda média
-- e do volume de pacientes que declararam possuir histórico de doenças mentais. A consulta busca cruzar as 
-- dimensões de estado civil e status de emprego para identificar padrões de renda entre esses grupos, 
-- fornecendo tanto detalhamentos específicos quanto subtotais agregados e um total geral para fins de 
-- relatórios analíticos (OLAP).

SELECT 
    -- Se GROUPING retornar 1, significa que é o total do estado civil
	-- Substitui o valor nulo do subtotal/total por um texto descritivo
	-- A função GROUPING identifica se a linha é um subtotal ou total
    CASE 
        WHEN GROUPING(marital_status) = 1 THEN 'Todos os Estados Civis' 
        ELSE marital_status 
    END AS marital_status,

    -- Se GROUPING retornar 1, significa que é o total do status de emprego
	-- Substitui o valor nulo do subtotal/total por um texto descritivo
    CASE 
        WHEN GROUPING(employment_status) = 1 THEN 'Todos os Status de Emprego' 
        ELSE employment_status 
    END AS employment_status,
   -- Calcula a média da renda com duas casas decimais
    ROUND(AVG(income), 2) AS renda_media,
   -- Conta o total de pacientes no grupo
    COUNT(*) AS volume_pacientes,
	  -- Calcula a porcentagem do grupo em relação ao total geral do WHERE
    ROUND(
        (COUNT(*)::NUMERIC / SUM(COUNT(*)) OVER()) * 100, 2
    ) AS percentual_do_total
FROM 
    kaggle_lab2.analise_depressao
   -- Filtra apenas pacientes com histórico de doença mental
WHERE 
    history_of_mental_illness = 'Yes'
   -- Gera cubos de dados (subtotais para todas as combinações de colunas)
GROUP BY 
    CUBE(marital_status, employment_status)
HAVING 
  -- Filtra agrupamentos com amostragem maior que 100
    COUNT(*) > 100
ORDER BY 
  -- Ordena do maior volume para o menor, jogando nulos para o fim
   percentual_do_total DESC NULLS LAST;
   
--=============================================================================
