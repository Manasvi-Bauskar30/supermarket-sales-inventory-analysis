Step 1:
desc supermarket_dataset_cleaned;
+-----------------+--------+------+-----+---------+-------+
| Field           | Type   | Null | Key | Default | Extra |
+-----------------+--------+------+-----+---------+-------+
| InvoiceID       | text   | YES  |     | NULL    |       |
| Branch          | text   | YES  |     | NULL    |       |
| City            | text   | YES  |     | NULL    |       |
| CustomerType    | text   | YES  |     | NULL    |       |
| Gender          | text   | YES  |     | NULL    |       |
| ProductLine     | text   | YES  |     | NULL    |       |
| UnitPrice       | double | YES  |     | NULL    |       |
| Quantity        | int    | YES  |     | NULL    |       |
| Tax             | double | YES  |     | NULL    |       |
| Sales           | double | YES  |     | NULL    |       |
| Date            | text   | YES  |     | NULL    |       |
| Time            | text   | YES  |     | NULL    |       |
| Payment         | text   | YES  |     | NULL    |       |
| COGS            | double | YES  |     | NULL    |       |
| GrossMarginPct  | double | YES  |     | NULL    |       |
| GrossIncome     | double | YES  |     | NULL    |       |
| Rating          | int    | YES  |     | NULL    |       |
| CalculatedSales | double | YES  |     | NULL    |       |
| Month           | text   | YES  |     | NULL    |       |
| MonthNumber     | int    | YES  |     | NULL    |       |
| Hour            | int    | YES  |     | NULL    |       |
| HighValueSale   | text   | YES  |     | NULL    |       |
| DayName         | text   | YES  |     | NULL    |       |
| Weekend         | int    | YES  |     | NULL    |       |
+-----------------+--------+------+-----+---------+-------+


Step 2 :
CREATE TABLE supermarket_dataset_cleaned (
    InvoiceID TEXT,
    Branch TEXT,
    City TEXT,
    CustomerType TEXT,
    Gender TEXT,
    ProductLine TEXT,
    UnitPrice DOUBLE,
    Quantity INT,
    Tax DOUBLE,
    Sales DOUBLE,
    Date TEXT,
    Time TEXT,
    Payment TEXT,
    COGS DOUBLE,
    GrossMarginPct DOUBLE,
    GrossIncome DOUBLE,
    Rating INT,
    CalculatedSales DOUBLE,
    Month TEXT,
    MonthNumber INT,
    Hour INT,
    HighValueSale TEXT,
    DayName TEXT,
    Weekend INT
);



