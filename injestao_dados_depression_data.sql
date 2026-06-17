-- Criando Schema para o lab
CREATE SCHEMA kaggle_lab2 AUTHORIZATION dsa;

-- Criando a estrutura(DDL) da tabela que recebera os dados
CREATE TABLE kaggle_lab2.analise_depressao(
	id SERIAL PRIMARY KEY, -- Opcional, cria um identificador sequencial interno
	name VARCHAR(255),
	age INT,
	marital_status VARCHAR(50),
	education_level VARCHAR(50),
	number_of_children INT,
	smokin_status VARCHAR(50),
	physical_activity_level VARCHAR(50),
	employment_status VARCHAR(50),
	income NUMERIC(12,2),
	alcohol_consumption VARCHAR(50),
	dietary_habits VARCHAR(50),
	sleep_patterns VARCHAR(50),
	history_of_mental_illness VARCHAR(50),
	history_of_substance_abuse VARCHAR(50),
	family_history_of_depression VARCHAR(50),
	chronic_medical_conditions VARCHAR(50)
);

-- Injestão de dados via comando COPY

COPY kaggle_lab2.analise_depressao(
    name,
	age,
	marital_status,
	education_level,
	number_of_children,
	smokin_status,
	physical_activity_level,
	employment_status,
	income,
	alcohol_consumption,
	dietary_habits,
	sleep_patterns,
	history_of_mental_illness,
	history_of_substance_abuse,
	family_history_of_depression,
	chronic_medical_conditions
)
FROM '/tmp/depression_data.csv'
DELIMITER ','
CSV HEADER;

SELECT * FROM kaggle_lab2.analise_depressao
LIMIT 50;