-- SQL Tasks:
-- Retrieve stock levels per product
-- Find products nearing out-of-stock
-- Calculate total sales per product category
-- Identify slow-moving products
-- Rank products by sales revenue
-- Determine monthly reorder requirements
-- Track inventory turnover rate per store


Task 1: Retrieve stock levels per product

select
    -> ProductLine,
    -> sum(Quantity) AS TotalUnitsSold
    -> from supermarket_dataset_cleaned
    -> group by ProductLine
    -> order by TotalUnitsSold desc;
+------------------------+----------------+
| ProductLine            | TotalUnitsSold |
+------------------------+----------------+
| Home and lifestyle     |            463 |
| Food and beverages     |            427 |
| Fashion accessories    |            389 |
| Sports and travel      |            371 |
| Electronic accessories |            349 |
| Health and beauty      |            346 |
+------------------------+----------------+




Task 2 : Find products nearing out-of-stock.


mysql> SELECT
    ->     ProductLine,
    ->     SUM(Quantity) AS UnitsSold
    -> FROM supermarket_dataset_cleaned
    -> GROUP BY ProductLine
    -> ORDER BY UnitsSold DESC;
+------------------------+-----------+
| ProductLine            | UnitsSold |
+------------------------+-----------+
| Home and lifestyle     |       463 |
| Food and beverages     |       427 |
| Fashion accessories    |       389 |
| Sports and travel      |       371 |
| Electronic accessories |       349 |
| Health and beauty      |       346 |
+------------------------+-----------+
6 rows in set (0.00 sec)

mysql> SELECT
    ->     ProductLine,
    ->     SUM(Quantity) AS UnitsSold
    -> FROM supermarket_dataset_cleaned
    -> GROUP BY ProductLine
    -> HAVING SUM(Quantity) > 350
    -> ORDER BY UnitsSold DESC;
+---------------------+-----------+
| ProductLine         | UnitsSold |
+---------------------+-----------+
| Home and lifestyle  |       463 |
| Food and beverages  |       427 |
| Fashion accessories |       389 |
| Sports and travel   |       371 |
+---------------------+-----------+
4 rows in set (0.00 sec)

mysql> SELECT
    ->     ProductLine,
    ->     SUM(Quantity) AS UnitsSold
    -> FROM supermarket_dataset_cleaned
    -> GROUP BY ProductLine
    -> HAVING SUM(Quantity) >
    -> (
    ->     SELECT AVG(total_qty)
    ->     FROM (
    ->         SELECT SUM(Quantity) AS total_qty
    ->         FROM supermarket_dataset_cleaned
    ->         GROUP BY ProductLine
    ->     ) t
    -> )
    -> ORDER BY UnitsSold DESC;
+--------------------+-----------+
| ProductLine        | UnitsSold |
+--------------------+-----------+
| Home and lifestyle |       463 |
| Food and beverages |       427 |
+--------------------+-----------+

mysql> SELECT
    ->     ProductLine,
    ->     SUM(Quantity) AS UnitsSold
    -> FROM supermarket_dataset_cleaned
    -> GROUP BY ProductLine
    -> ORDER BY UnitsSold DESC
    -> LIMIT 3;
+---------------------+-----------+
| ProductLine         | UnitsSold |
+---------------------+-----------+
| Home and lifestyle  |       463 |
| Food and beverages  |       427 |
| Fashion accessories |       389 |
+---------------------+-----------+



Task 3 : Calculate total sales per product category.


mysql> SELECT
    ->     ProductLine,
    ->     SUM(Sales) AS TotalSales
    -> FROM supermarket_dataset_cleaned
    -> GROUP BY ProductLine
    -> ORDER BY TotalSales DESC;
+------------------------+--------------------+
| ProductLine            | TotalSales         |
+------------------------+--------------------+
| Home and lifestyle     | 26632.693500000005 |
| Food and beverages     | 24356.262000000002 |
| Fashion accessories    | 24221.756999999998 |
| Sports and travel      | 21692.916000000005 |
| Health and beauty      | 19541.969999999994 |
| Electronic accessories |           18909.66 |
+------------------------+--------------------+



Task 4 : Identify slow-moving products.


mysql> SELECT
    ->     ProductLine,
    ->     SUM(Quantity) AS UnitsSold
    -> FROM supermarket_dataset_cleaned
    -> GROUP BY ProductLine
    -> HAVING SUM(Quantity) <
    -> (
    ->     SELECT AVG(total_qty)
    ->     FROM (
    ->         SELECT SUM(Quantity) AS total_qty
    ->         FROM supermarket_dataset_cleaned
    ->         GROUP BY ProductLine
    ->     ) t
    -> )
    -> ORDER BY UnitsSold ASC;
+------------------------+-----------+
| ProductLine            | UnitsSold |
+------------------------+-----------+
| Health and beauty      |       346 |
| Electronic accessories |       349 |
| Sports and travel      |       371 |
| Fashion accessories    |       389 |
+------------------------+-----------+



Task 5 : Rank products by sales revenue.

 SELECT
    ->     ProductLine,
    ->     SUM(Sales) AS TotalSales,
    ->     RANK() OVER (ORDER BY SUM(Sales) DESC) AS SalesRank
    -> FROM supermarket_dataset_cleaned
    -> GROUP BY ProductLine;
+------------------------+--------------------+-----------+
| ProductLine            | TotalSales         | SalesRank |
+------------------------+--------------------+-----------+
| Home and lifestyle     | 26632.693500000005 |         1 |
| Food and beverages     | 24356.262000000002 |         2 |
| Fashion accessories    | 24221.756999999998 |         3 |
| Sports and travel      | 21692.916000000005 |         4 |
| Health and beauty      | 19541.969999999994 |         5 |
| Electronic accessories |           18909.66 |         6 |
+------------------------+--------------------+-----------+



Task 6: Determine monthly reorder requirements.

SELECT
    ->     ProductLine,
    ->     Month,
    ->     MonthNumber,
    ->     SUM(Quantity) AS MonthlyUnitsSold
    -> FROM supermarket_dataset_cleaned
    -> GROUP BY ProductLine, Month, MonthNumber
    -> ORDER BY ProductLine, MonthNumber;
+------------------------+-----------+-------------+------------------+
| ProductLine            | Month     | MonthNumber | MonthlyUnitsSold |
+------------------------+-----------+-------------+------------------+
| Electronic accessories | January   |           1 |               40 |
| Electronic accessories | February  |           2 |               38 |
| Electronic accessories | March     |           3 |               31 |
| Electronic accessories | April     |           4 |               35 |
| Electronic accessories | May       |           5 |               12 |
| Electronic accessories | June      |           6 |               30 |
| Electronic accessories | July      |           7 |               51 |
| Electronic accessories | August    |           8 |               13 |
| Electronic accessories | September |           9 |               30 |
| Electronic accessories | October   |          10 |               31 |
| Electronic accessories | November  |          11 |                5 |
| Electronic accessories | December  |          12 |               33 |
| Fashion accessories    | January   |           1 |               29 |
| Fashion accessories    | February  |           2 |               42 |
| Fashion accessories    | March     |           3 |                7 |
| Fashion accessories    | April     |           4 |               19 |
| Fashion accessories    | May       |           5 |               26 |
| Fashion accessories    | June      |           6 |               21 |
| Fashion accessories    | July      |           7 |               38 |
| Fashion accessories    | August    |           8 |               64 |
| Fashion accessories    | September |           9 |               54 |
| Fashion accessories    | October   |          10 |               36 |
| Fashion accessories    | November  |          11 |               15 |
| Fashion accessories    | December  |          12 |               38 |
| Food and beverages     | January   |           1 |               34 |
| Food and beverages     | February  |           2 |               38 |
| Food and beverages     | March     |           3 |               50 |
| Food and beverages     | April     |           4 |               17 |
| Food and beverages     | May       |           5 |               33 |
| Food and beverages     | June      |           6 |               36 |
| Food and beverages     | July      |           7 |               35 |
| Food and beverages     | August    |           8 |               51 |
| Food and beverages     | September |           9 |               28 |
| Food and beverages     | October   |          10 |               31 |
| Food and beverages     | November  |          11 |               53 |
| Food and beverages     | December  |          12 |               21 |
| Health and beauty      | January   |           1 |               11 |
| Health and beauty      | February  |           2 |               21 |
| Health and beauty      | March     |           3 |               39 |
| Health and beauty      | April     |           4 |               38 |
| Health and beauty      | May       |           5 |               67 |
| Health and beauty      | June      |           6 |               34 |
| Health and beauty      | July      |           7 |               27 |
| Health and beauty      | August    |           8 |               19 |
| Health and beauty      | September |           9 |               24 |
| Health and beauty      | October   |          10 |               14 |
| Health and beauty      | November  |          11 |               25 |
| Health and beauty      | December  |          12 |               27 |
| Home and lifestyle     | January   |           1 |               19 |
| Home and lifestyle     | February  |           2 |               38 |
| Home and lifestyle     | March     |           3 |               59 |
| Home and lifestyle     | April     |           4 |               33 |
| Home and lifestyle     | May       |           5 |               52 |
| Home and lifestyle     | June      |           6 |               32 |
| Home and lifestyle     | July      |           7 |               55 |
| Home and lifestyle     | August    |           8 |               39 |
| Home and lifestyle     | September |           9 |               36 |
| Home and lifestyle     | October   |          10 |               30 |
| Home and lifestyle     | November  |          11 |               32 |
| Home and lifestyle     | December  |          12 |               38 |
| Sports and travel      | January   |           1 |               33 |
| Sports and travel      | February  |           2 |               49 |
| Sports and travel      | March     |           3 |               28 |
| Sports and travel      | April     |           4 |               15 |
| Sports and travel      | May       |           5 |               22 |
| Sports and travel      | June      |           6 |               35 |
| Sports and travel      | July      |           7 |               12 |
| Sports and travel      | August    |           8 |               39 |
| Sports and travel      | September |           9 |               54 |
| Sports and travel      | October   |          10 |               34 |
| Sports and travel      | November  |          11 |               24 |
| Sports and travel      | December  |          12 |               26 |
+------------------------+-----------+-------------+------------------+




Task 7 : Track inventory turnover rate per store.

SELECT
    ->     Branch,
    ->     ROUND(SUM(Quantity) / COUNT(DISTINCT Date), 2) AS AvgDailyUnitsSold
    -> FROM supermarket_dataset_cleaned
    -> GROUP BY Branch
    -> ORDER BY AvgDailyUnitsSold DESC;
+--------+-------------------+
| Branch | AvgDailyUnitsSold |
+--------+-------------------+
| Cairo  |             23.47 |
| Giza   |             21.86 |
| Alex   |             21.11 |
+--------+-------------------+




