# Power BI Semantic Model Specification

## Fact
`FactSales` — one row per order transaction.

## Dimensions
- `DimDate`
- `DimProduct`
- `DimCustomer`
- `DimRegion`
- `DimChannel`

## Target table
`Targets` relates to date and region at monthly grain.

## Relationship rules
- one-to-many from each dimension to FactSales;
- single-direction filtering by default;
- no direct dimension-to-dimension relationship;
- use a month-start key for target relationships;
- avoid calculated columns for totals that should remain measures.

## Required pages
1. Executive Overview
2. Revenue and Profit Trends
3. Region and Channel Performance
4. Product Performance
5. Customer and Order Analysis
6. Data Quality and Refresh
