# DAX Measure Library

```DAX
Revenue :=
SUM ( FactSales[revenue] )

Gross Profit :=
SUM ( FactSales[gross_profit] )

Orders :=
DISTINCTCOUNT ( FactSales[order_id] )

Units :=
SUM ( FactSales[units] )

Average Order Value :=
DIVIDE ( [Revenue], [Orders] )

Gross Margin % :=
DIVIDE ( [Gross Profit], [Revenue] )

Revenue Target :=
SUM ( Targets[revenue_target] )

Target Variance :=
[Revenue] - [Revenue Target]

Target Attainment % :=
DIVIDE ( [Revenue], [Revenue Target] )

Revenue Previous Year :=
CALCULATE ( [Revenue], SAMEPERIODLASTYEAR ( DimDate[Date] ) )

Revenue YoY % :=
DIVIDE ( [Revenue] - [Revenue Previous Year], [Revenue Previous Year] )

Revenue YTD :=
TOTALYTD ( [Revenue], DimDate[Date] )
```

Validate every measure under year, region, channel, category and product filters.
