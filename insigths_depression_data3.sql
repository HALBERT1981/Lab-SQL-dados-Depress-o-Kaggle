-- Insight 3: Genética vs Hábitos Saudáveis
SELECT 
    CASE
		WHEN GROUPIfamily_history_of_depression,
    dietary_habits,
    physical_activity_level,
    COUNT(*) AS total_pacientes,
    -- Quantos mesmo com hábitos bons ou ruins têm histórico de doença mental própria
    SUM(CASE WHEN history_of_mental_illness = 'Yes' THEN 1 ELSE 0 END) AS adoeceram,
    ROUND(
        (SUM(CASE WHEN history_of_mental_illness = 'Yes' THEN 1 ELSE 0 END)::NUMERIC / COUNT(*)) * 100, 2
    ) AS taxa_adoecimento
FROM 
    kaggle_lab2.analise_depressao
GROUP BY 
    GROUPING SETS (
        (family_history_of_depression),
        (dietary_habits, physical_activity_level)
    )
ORDER BY 
    taxa_adoecimento DESC;