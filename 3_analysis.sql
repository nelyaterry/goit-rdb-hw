-- 3. Проаналізуйте дані:
-- Для кожної унікальної комбінації Entity та Code або їх id 
-- порахуйте середнє, мінімальне, максимальне значення та суму для 
-- атрибута Number_rabies.
-- Врахуйте, що атрибут Number_rabies може містити порожні значення ‘’ — 
-- вам попередньо необхідно їх відфільтрувати.

-- Результат відсортуйте за порахованим середнім значенням у 
-- порядку спадання.

-- Оберіть тільки 10 рядків для виведення на екран.

SELECT
    c.entity,
    c.code,
    MIN(dc.cases) AS min_rabies,
    MAX(dc.cases) AS max_rabies,
    AVG(dc.cases) AS avg_rabies,
    SUM(dc.cases) AS sum_rabies
FROM disease_cases dc
JOIN diseases d
    ON d.disease_id = dc.disease_id
JOIN countries c
    ON c.country_id = dc.country_id
WHERE d.disease_key = 'rabies'
  AND dc.cases IS NOT NULL
GROUP BY c.country_id, c.entity, c.code
ORDER BY avg_rabies DESC
LIMIT 10;

-- 4. Побудуйте колонку різниці в роках.
-- Для оригінальної або нормованої таблиці для колонки Year побудуйте з 
-- використанням вбудованих SQL-функцій:
-- атрибут, що створює дату першого січня відповідного року,
-- Наприклад, якщо атрибут містить значення ’1996’, то значення нового 
-- атрибута має бути ‘1996-01-01’.
-- атрибут, що дорівнює поточній даті,
-- атрибут, що дорівнює різниці в роках двох вищезгаданих колонок.
-- Перераховувати всі інші атрибути, такі як Number_malaria, не потрібно.

-- original
SELECT
    Year,
    DATE(CONCAT(Year, '-01-01')) AS year_start_date,
    CURRENT_DATE()               AS today,
    TIMESTAMPDIFF(
        YEAR,
        DATE(CONCAT(Year, '-01-01')),
        CURRENT_DATE()
    ) AS years_difference
FROM infectious_cases
WHERE Year IS NOT NULL;

-- normalized
SELECT
    year,
    DATE(CONCAT(year, '-01-01')) AS year_start_date,
    CURRENT_DATE()                  AS today,
    TIMESTAMPDIFF(
        YEAR,
        DATE(CONCAT(year, '-01-01')),
        CURRENT_DATE()
    ) AS years_difference
FROM disease_cases;


-- Побудуйте власну функцію.
-- Створіть і використайте функцію, що будує такий же атрибут, як і в 
-- попередньому завданні: функція має приймати на вхід значення року, 
-- а повертати різницю в роках між поточною датою та датою, створеною 
-- з атрибута року (1996 рік → ‘1996-01-01’).

DELIMITER $$

DROP FUNCTION IF EXISTS years_diff_from_now $$

CREATE FUNCTION years_diff_from_now(p_year INT)
RETURNS INT
DETERMINISTIC
BEGIN
    RETURN TIMESTAMPDIFF(
        YEAR,
        DATE(CONCAT(p_year, '-01-01')),
        CURRENT_DATE()
    );
END $$

DELIMITER ;


SELECT years_diff_from_now(1996); -- 30

SELECT
    year,
    years_diff_from_now(year) AS years_difference
FROM disease_cases;