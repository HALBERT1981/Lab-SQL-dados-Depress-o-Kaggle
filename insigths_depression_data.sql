SELECT * FROM kaggle_lab2.analise_depressao LIMIT 50;

-- Insight 1: Mapeando a Tempestade Perfeita (Sono Ruim + Álcool Alto + Fumante + alimentação ruim)
SELECT
	CASE
		WHEN age BETWEEN 18 AND 30 THEN '18 - 30 (Jovens Adultos)'
		WHEN age BETWEEN 31 AND 50 THEN '31 - 50 (Adultos)'
		ELSE '51+ (Seniores)'
	END AS faixa_etaria,
	COUNT(*) AS total_no_grupo,
	-- Contamos quantos indivíduos acumulam todos os hábitos nocivos simultaneamente
	SUM(CASE WHEN dietary_habits = 'Unhealthy' AND sleep_patterns = 'Poor' AND alcohol_consumption = 'High' AND smokin_status = 'Current' THEN 1 ELSE 0 END) AS casos_alta_vulnerabilidade,
	-- Percentual de vulnerabilidade dentro do grupo (CAST corrigido)
	ROUND(
		(CAST(SUM(CASE WHEN dietary_habits = 'Unhealthy' AND  sleep_patterns = 'Poor' AND alcohol_consumption = 'High' AND smokin_status = 'Current' THEN 1 ELSE 0 END) AS NUMERIC) / COUNT(*)) * 100, 2
	) AS pct_vulnerabilidade
FROM
	kaggle_lab2.analise_depressao
GROUP BY
	CASE
		WHEN age BETWEEN 18 AND 30 THEN '18 - 30 (Jovens Adultos)'
		WHEN age BETWEEN 31 AND 50 THEN '31 - 50 (Adultos)'
		ELSE '51+ (Seniores)'
	END
ORDER BY
	pct_vulnerabilidade DESC;

SELECT dietary_habits,COUNT(*)
FROM kaggle_lab2.analise_depressao GROUP BY dietary_habits;

-- Agora o inverso (Sono bom + baixo consumo de alcool + não fumante + boa alimentação )

SELECT
	CASE
		WHEN age BETWEEN 18 AND 30 THEN '18 - 30 (Jovens Adultos)'
		WHEN age BETWEEN 31 AND 50 THEN '31 - 50 (Adultos)'
		ELSE '51+ (Seniores)'
	END AS faixa_etaria,
	COUNT(*) AS total_no_grupo,
	-- Contamos quantos indivíduos acumulam todos os hábitos nocivos simultaneamente
	SUM(CASE WHEN dietary_habits = 'healthy' AND sleep_patterns = 'Good' AND alcohol_consumption = 'Low' AND smokin_status = 'Non-smoker' THEN 1 ELSE 0 END) AS casos_alta_vulnerabilidade,
	-- Percentual de vulnerabilidade dentro do grupo (CAST corrigido)
	ROUND(
		(CAST(SUM(CASE WHEN dietary_habits = 'healthy' AND  sleep_patterns = 'Good' AND alcohol_consumption = 'Low' AND smokin_status = 'Non-smoker' THEN 1 ELSE 0 END) AS NUMERIC) / COUNT(*)) * 100, 2
	) AS pct_vulnerabilidade
FROM
	kaggle_lab2.analise_depressao
GROUP BY
	CASE
		WHEN age BETWEEN 18 AND 30 THEN '18 - 30 (Jovens Adultos)'
		WHEN age BETWEEN 31 AND 50 THEN '31 - 50 (Adultos)'
		ELSE '51+ (Seniores)'
	END
ORDER BY
	pct_vulnerabilidade DESC;

-- Comparando as duas tabelas podemos notar que bons hábitos são fortes indicadores de saúde mental