USE layoffs;
SELECT * 
FROM layoffs;

-- ******************
SELECT *
FROM (
SELECT *, 
ROW_NUMBER() OVER(
PARTITION BY company, location, total_laid_off, percentage_laid_off, `date`, stage, country
) as row_num
FROM layoffs2
) t
WHERE row_num > 1;

CREATE TABLE layoffs2(
SELECT *, 
ROW_NUMBER() OVER(
PARTITION BY company, location, total_laid_off, percentage_laid_off, `date`, stage, country
) as row_num
FROM layoffs
);

SELECT * 
FROM layoffs2;

SELECT *
FROM layoffs2
WHERE row_num > 1;

DELETE FROM layoffs2
WHERE row_num > 1;


-- ******************
SELECT * 
FROM layoffs2;

SELECT STR_TO_DATE(`date`, "%m/%d/%Y")
FROM layoffs2;

UPDATE layoffs2
SET `date` = STR_TO_DATE(`date`, "%m/%d/%Y");

ALTER TABLE layoffs2
MODIFY `date` DATE;


-- ******************
SELECT * 
FROM layoffs2;

SELECT DISTINCT company
FROM layoffs2
ORDER BY 1;

SELECT DISTINCT company
FROM layoffs2
WHERE company LIKE ' %';

SELECT DISTINCT company
FROM (
SELECT TRIM(company) company
FROM layoffs2
) t
WHERE company LIKE ' %';

UPDATE layoffs2
SET company = TRIM(company);

SELECT DISTINCT company
FROM layoffs2
ORDER BY 1;

-- Domio - Domo, Impossible Foods - Impossible Foods copy, 

SELECT *
FROM layoffs2
WHERE company = 'Domio' OR 
company = 'Domo';


SELECT *
FROM layoffs2
WHERE company LIKE 'Impossible Foods%';

UPDATE layoffs2
SET company = 'Impossible Foods'
WHERE company LIKE 'Impossible Foods %';



SELECT DISTINCT industry
FROM layoffs2
ORDER BY 1;

-- Crypto Currency - CryptoCurrency - Crypto

SELECT *
FROM layoffs2
WHERE industry LIKE 'Crypto%'
ORDER BY industry;

UPDATE layoffs2
SET industry = 'Crypto Currency'
WHERE industry = 'CryptoCurrency';



SELECT DISTINCT location
FROM layoffs2
ORDER BY 1;




SELECT DISTINCT country
FROM layoffs2
ORDER BY 1;

-- United States - United States.

SELECT *
FROM layoffs2
WHERE country = 'United States.'
ORDER BY country;

UPDATE layoffs2
SET country = 'United States'
WHERE country = 'United States.';




-- ******************
SELECT * 
FROM layoffs2
WHERE company IS NULL OR company = '';

SELECT * 
FROM layoffs2
WHERE industry IS NULL OR industry = '';

-- Airbnb, Bally's Interactive, Carvana, Juul

SELECT *
FROM layoffs2
WHERE company = 'Airbnb'; -- Travel

SELECT *
FROM layoffs2
WHERE company = 'Bally\'s Interactive'; -- NULL

SELECT *
FROM layoffs2
WHERE company = 'Carvana'; -- Transoprtation

SELECT *
FROM layoffs2
WHERE company = 'Juul'; -- Consumer



WITH industry_cte AS(
SELECT t1.industry t1_industry, t2.industry t2_industry
FROM layoffs2 t1
JOIN layoffs2 t2
	ON t1.company = t2.company
    AND t1.location = t2.location
WHERE (t1.industry IS NULL OR t1.industry = '')
AND t2.industry != ''
)
SELECT *
FROM industry_cte;


UPDATE layoffs2 t1
JOIN layoffs2 t2
	ON t1.company = t2.company
    AND t1.location = t2.location
SET t1.industry = t2.industry
WHERE (t1.industry IS NULL OR t1.industry = '')
AND t2.industry != '';




SELECT stage
FROM layoffs2;

SELECT *
FROM layoffs2
WHERE stage IS NULL
OR stage = '';

UPDATE layoffs2
SET stage = 'Unknown'
WHERE stage IS NULL
OR stage = '';


SELECT * 
FROM layoffs2
WHERE (total_laid_off IS NULL
OR total_laid_off = '')
AND (percentage_laid_off IS NULL
OR percentage_laid_off = '');



ALTER TABLE layoffs2 
DROP COLUMN row_num;















