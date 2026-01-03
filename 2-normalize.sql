USE pandemic;

-- Normalized tables
DROP TABLE IF EXISTS disease_cases;
DROP TABLE IF EXISTS diseases;
DROP TABLE IF EXISTS countries;

CREATE TABLE countries (
    country_id  BIGINT AUTO_INCREMENT PRIMARY KEY,
    entity      VARCHAR(255) NOT NULL,
    code        VARCHAR(10) NOT NULL,
    CONSTRAINT uq_countries_code UNIQUE (code)
);

CREATE TABLE diseases (
    disease_id   BIGINT AUTO_INCREMENT PRIMARY KEY,
    disease_key  VARCHAR(50) NOT NULL,
    disease_name VARCHAR(255) NOT NULL,
    CONSTRAINT uq_diseases_key UNIQUE (disease_key)
);

CREATE TABLE disease_cases (
    country_id BIGINT NOT NULL,
    year       INT NOT NULL,
    disease_id BIGINT NOT NULL,
    cases      DECIMAL(15,2),

    PRIMARY KEY (country_id, year, disease_id),

    CONSTRAINT fk_dc_country FOREIGN KEY (country_id) REFERENCES countries(country_id),

    CONSTRAINT fk_dc_disease FOREIGN KEY (disease_id) REFERENCES diseases(disease_id)
);

CREATE INDEX idx_disease_cases_country_year ON disease_cases (country_id, year);

CREATE INDEX idx_disease_cases_disease_year ON disease_cases (disease_id, year);


-- INSERT

INSERT INTO countries (entity, code)
SELECT MIN(entity) AS entity, code
FROM infectious_cases
WHERE code IS NOT NULL
  AND code <> ''
GROUP BY code;

SELECT * FROM countries;



INSERT INTO diseases (disease_key, disease_name)
VALUES
 ('yaws', 'Yaws'),
 ('polio', 'Polio'),
 ('guinea_wormpolio_cases', 'Guinea worm disease'),
 ('rabies', 'Rabies'),
 ('malaria', 'Malaria'),
 ('hiv', 'HIV'),
 ('tuberculosis', 'Tuberculosis'),
 ('smallpox', 'Smallpox'),
 ('cholera', 'Cholera');

SELECT * FROM diseases;

INSERT INTO disease_cases (country_id, year, disease_id, cases)

-- Yaws
SELECT
    c.country_id,
    r.Year,
    d.disease_id,
    CAST(r.Number_yaws AS DECIMAL(15,2))
FROM infectious_cases r
JOIN countries c ON c.code = r.Code
JOIN diseases d ON d.disease_key = 'yaws'
WHERE r.Number_yaws IS NOT NULL
  AND r.Number_yaws <> ''

UNION ALL

-- Polio
SELECT
    c.country_id,
    r.Year,
    d.disease_id,
    CAST(r.polio_cases AS DECIMAL(15,2))
FROM infectious_cases r
JOIN countries c ON c.code = r.Code
JOIN diseases d ON d.disease_key = 'polio'
WHERE r.polio_cases IS NOT NULL
  AND r.polio_cases <> ''

UNION ALL

-- Guinea worm
SELECT
    c.country_id,
    r.Year,
    d.disease_id,
    CAST(r.cases_guinea_worm AS DECIMAL(15,2))
FROM infectious_cases r
JOIN countries c ON c.code = r.Code
JOIN diseases d ON d.disease_key = 'guinea_worm'
WHERE r.cases_guinea_worm IS NOT NULL
  AND r.cases_guinea_worm <> ''

UNION ALL

-- Rabies
SELECT
    c.country_id,
    r.Year,
    d.disease_id,
    CAST(r.Number_rabies AS DECIMAL(15,2))
FROM infectious_cases r
JOIN countries c ON c.code = r.Code
JOIN diseases d ON d.disease_key = 'rabies'
WHERE r.Number_rabies IS NOT NULL
  AND r.Number_rabies <> ''

UNION ALL

-- Malaria
SELECT
    c.country_id,
    r.Year,
    d.disease_id,
    CAST(r.Number_malaria AS DECIMAL(15,2))
FROM infectious_cases r
JOIN countries c ON c.code = r.Code
JOIN diseases d ON d.disease_key = 'malaria'
WHERE r.Number_malaria IS NOT NULL
  AND r.Number_malaria <> ''

UNION ALL

-- HIV
SELECT
    c.country_id,
    r.Year,
    d.disease_id,
    CAST(r.Number_hiv AS DECIMAL(15,2))
FROM infectious_cases r
JOIN countries c ON c.code = r.Code
JOIN diseases d ON d.disease_key = 'hiv'
WHERE r.Number_hiv IS NOT NULL
  AND r.Number_hiv <> ''

UNION ALL

-- Tuberculosis
SELECT
    c.country_id,
    r.Year,
    d.disease_id,
    CAST(r.Number_tuberculosis AS DECIMAL(15,2))
FROM infectious_cases r
JOIN countries c ON c.code = r.Code
JOIN diseases d ON d.disease_key = 'tuberculosis'
WHERE r.Number_tuberculosis IS NOT NULL
  AND r.Number_tuberculosis <> ''

UNION ALL

-- Smallpox
SELECT
    c.country_id,
    r.Year,
    d.disease_id,
    CAST(r.Number_smallpox AS DECIMAL(15,2))
FROM infectious_cases r
JOIN countries c ON c.code = r.Code
JOIN diseases d ON d.disease_key = 'smallpox'
WHERE r.Number_smallpox IS NOT NULL
  AND r.Number_smallpox <> ''

UNION ALL

-- Cholera
SELECT
    c.country_id,
    r.Year,
    d.disease_id,
    CAST(r.Number_cholera_cases AS DECIMAL(15,2))
FROM infectious_cases r
JOIN countries c ON c.code = r.Code
JOIN diseases d ON d.disease_key = 'cholera'
WHERE r.Number_cholera_cases IS NOT NULL
  AND r.Number_cholera_cases <> '';


SELECT * FROM disease_cases;

SELECT COUNT(*) AS total_rows
FROM disease_cases;