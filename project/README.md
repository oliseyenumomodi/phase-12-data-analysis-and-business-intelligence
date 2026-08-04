# Executive Sales Performance Dashboard

A fictional cross-tool business-intelligence capstone.

## Included
- sales and target CSV data;
- Excel production workbook;
- analytical SQL schema and queries;
- Python KPI package and tests;
- Power Query M script;
- Power BI star-schema specification;
- DAX measure library;
- KPI dictionary and reconciliation workflow.

## Python tests
```bash
cd python
PYTHONPATH=src python -m unittest discover -s tests -v
```

## Python pipeline
Install the project dependencies, then run:
```bash
sales-analytics
```

## Power BI
Create file-path parameters, load the CSV sources, construct the documented star schema and add the supplied DAX measures.

All data, customers, products, targets and commercial activity are fictional.
