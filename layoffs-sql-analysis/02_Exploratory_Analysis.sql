-- Exploratory Data Analysis

SELECT *
FROM layoffs_staging2;

/* Inspecting the cleaned dataset to understand its structure and ensure data quality before analysis. */


SELECT company, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company
ORDER BY 2 DESC; 

/* Aggregated layoffs by company to identify which organisations were responsible for the highest number of job losses during the period. */


SELECT MIN(`date`), MAX(`date`)
FROM layoffs_staging2;

/* Identified the date range of the dataset to contextualise trends over time. */


SELECT industry, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY industry
ORDER BY 2 DESC; 

SELECT country, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY country
ORDER BY 2 DESC; 

/* Aggregated layoffs by industry to understand which sectors experienced the greatest workforce reductions and by country to identify geographical patterns in workforce reductions. */


SELECT YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY YEAR(`date`)
ORDER BY 1  DESC; 

/* Examined year-level trends to understand how layoffs evolved over time. */


SELECT SUBSTRING(`date`,1,7) AS `MONTH`, SUM(total_laid_off)
FROM layoffs_staging2
WHERE SUBSTRING(`date`,1,7) IS NOT NULL
GROUP BY `MONTH`
ORDER BY 1 ASC;

/* Analysed layoffs on a monthly basis to capture more granular trends. */


WITH Rolling_Total AS
(SELECT SUBSTRING(`date`,1,7) AS `MONTH`, SUM(total_laid_off) AS Total_Off
FROM layoffs_staging2
WHERE SUBSTRING(`date`,1,7) IS NOT NULL
GROUP BY `MONTH`
ORDER BY 1 ASC
)
SELECT `MONTH`, Total_Off, 
SUM(Total_Off) OVER (ORDER BY `MONTH`) AS R_T
FROM Rolling_Total;

/* Calculated a rolling total to visualise how layoffs accumulated over time rather than viewing each month in isolation. */


SELECT company, YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company, YEAR(`date`)
ORDER BY company ASC;


WITH Company_Year (Company, Years, Total_Laid_Off) AS
(SELECT company, YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company, YEAR(`date`)
), Company_Year_Rank AS
(SELECT *, 
DENSE_RANK() OVER (PARTITION BY Years ORDER BY Total_Laid_Off DESC) AS `Rank`
FROM Company_Year
WHERE Years IS NOT NULL
ORDER BY `Rank`)
SELECT *
FROM Company_Year_Rank
WHERE `Rank` <= 5
ORDER BY Years;

/* Ranked companies by total layoffs within each year to identify the most affected organisations annually. */