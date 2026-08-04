DROP TABLE IF EXISTS fact_sales;
DROP TABLE IF EXISTS targets;

CREATE TABLE fact_sales (
  order_id TEXT PRIMARY KEY,
  order_date TEXT NOT NULL,
  year INTEGER NOT NULL,
  month INTEGER NOT NULL CHECK(month BETWEEN 1 AND 12),
  region TEXT NOT NULL,
  channel TEXT NOT NULL,
  customer_id TEXT NOT NULL,
  product_id TEXT NOT NULL,
  product_name TEXT NOT NULL,
  category TEXT NOT NULL,
  units INTEGER NOT NULL CHECK(units > 0),
  unit_price REAL NOT NULL CHECK(unit_price >= 0),
  discount_rate REAL NOT NULL CHECK(discount_rate BETWEEN 0 AND 1),
  revenue REAL NOT NULL CHECK(revenue >= 0),
  cost REAL NOT NULL CHECK(cost >= 0),
  gross_profit REAL NOT NULL
);

CREATE TABLE targets (
  year INTEGER NOT NULL,
  month INTEGER NOT NULL,
  region TEXT NOT NULL,
  revenue_target REAL NOT NULL CHECK(revenue_target >= 0),
  PRIMARY KEY(year, month, region)
);
