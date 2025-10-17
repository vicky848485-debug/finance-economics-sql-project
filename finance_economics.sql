/* Average Close Price per Year by Stock Index */
SELECT 
    `Stock Index`,
    EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d')) AS Year,
    ROUND(AVG(`Close Price`), 2) AS Avg_Close_Price
FROM finance_economics
GROUP BY `Stock Index`, EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d'))
ORDER BY `Stock Index`, Year;

/* Average GDP Growth (%) by Year */
SELECT 
    EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d')) AS Year,
    ROUND(AVG(`GDP Growth (%)`), 2) AS Avg_GDP_Growth
FROM finance_economics
GROUP BY EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d'))
ORDER BY Year;


/* Average Inflation Rate (%) by Year */
SELECT 
    EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d')) AS Year,
    ROUND(AVG(`Inflation Rate (%)`), 2) AS Avg_Inflation
FROM finance_economics
GROUP BY EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d'))
ORDER BY Year;

/* GDP Growth vs Inflation Rate Comparison */
SELECT 
    EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d')) AS Year,
    ROUND(AVG(`GDP Growth (%)`), 2) AS Avg_GDP_Growth,
    ROUND(AVG(`Inflation Rate (%)`), 2) AS Avg_Inflation
FROM finance_economics
GROUP BY EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d'))
ORDER BY Year;

/* GDP Growth vs Close Price */
SELECT 
    EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d')) AS Year,
    ROUND(AVG(`GDP Growth (%)`), 2) AS Avg_GDP_Growth,
    ROUND(AVG(`Close Price`), 2) AS Avg_Close_Price
FROM finance_economics
GROUP BY EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d'))
ORDER BY Year;

/* Top 5 Years with Highest GDP Growth (%) */
SELECT 
    EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d')) AS Year,
    ROUND(AVG(`GDP Growth (%)`), 2) AS Avg_GDP_Growth
FROM finance_economics
GROUP BY EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d'))
ORDER BY Avg_GDP_Growth DESC
LIMIT 5;

/* Inflation Rate vs Unemployment Rate (%) Relationship */
SELECT 
    EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d')) AS Year,
    ROUND(AVG(`Inflation Rate (%)`), 2) AS Avg_Inflation,
    ROUND(AVG(`Unemployment Rate (%)`), 2) AS Avg_Unemployment
FROM finance_economics
GROUP BY EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d'))
ORDER BY Year;

/* Average Crude Oil and Gold Prices by Year */
SELECT 
    EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d')) AS Year,
    ROUND(AVG(`Crude Oil Price (USD per Barrel)`), 2) AS Avg_Crude_Oil,
    ROUND(AVG(`Gold Price (USD per Ounce)`), 2) AS Avg_Gold
FROM finance_economics
GROUP BY EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d'))
ORDER BY Year;

/* Real Estate Index vs Retail Sales (Billion USD) */
SELECT 
    EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d')) AS Year,
    ROUND(AVG(`Real Estate Index`), 2) AS Avg_Real_Estate,
    ROUND(AVG(`Retail Sales (Billion USD)`), 2) AS Avg_Retail_Sales
FROM finance_economics
GROUP BY EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d'))
ORDER BY Year;


/* GDP Growth vs Corporate Profits (Billion USD) */
SELECT 
    EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d')) AS Year,
    ROUND(AVG(`GDP Growth (%)`), 2) AS Avg_GDP_Growth,
    ROUND(AVG(`Corporate Profits (Billion USD)`), 2) AS Avg_Corporate_Profits
FROM finance_economics
GROUP BY EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d'))
ORDER BY Year;

/* Correlation between GDP Growth (%) and Close Price */
SELECT 
    COVAR_POP(`GDP Growth (%)`, `Close Price`) / 
    (STD(`GDP Growth (%)`) * STD(`Close Price`)) AS Correlation_Stock_GDP
FROM finance_economics;

/* GDP Growth vs Forex Exchange Rates */
SELECT 
    EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d')) AS Year,
    ROUND(AVG(`GDP Growth (%)`), 2) AS Avg_GDP_Growth,
    ROUND(AVG(`Forex USD/EUR`), 4) AS Avg_USD_EUR,
    ROUND(AVG(`Forex USD/JPY`), 4) AS Avg_USD_JPY
FROM finance_economics
GROUP BY EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d'))
ORDER BY Year;

/* Venture Capital Funding and Mergers & Acquisitions by Year */
SELECT 
    EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d')) AS Year,
    SUM(`Venture Capital Funding (Billion USD)`) AS Total_VC_Funding,
    SUM(`Mergers & Acquisitions Deals`) AS Total_MA_Deals
FROM finance_economics
GROUP BY EXTRACT(YEAR FROM STR_TO_DATE(`Date`, '%Y-%m-%d'))
ORDER BY Year;

/* Correlation between GDP Growth and Close Price */

/* Correlation between GDP Growth and Close Price (MySQL compatible) */

SELECT 
    (
        SUM((`GDP Growth (%)` - (SELECT AVG(`GDP Growth (%)`) FROM finance_economics)) * 
            (`Close Price` - (SELECT AVG(`Close Price`) FROM finance_economics))
        ) /
        SQRT(
            SUM(POW(`GDP Growth (%)` - (SELECT AVG(`GDP Growth (%)`) FROM finance_economics), 2)) *
            SUM(POW(`Close Price` - (SELECT AVG(`Close Price`) FROM finance_economics), 2))
        )
    ) AS Correlation_GDP_Close
FROM finance_economics;
