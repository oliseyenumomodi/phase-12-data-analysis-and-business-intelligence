from __future__ import annotations
import json
from pathlib import Path
import pandas as pd

REQUIRED = {
    "order_id","order_date","year","month","region","channel","customer_id",
    "product_id","product_name","category","units","unit_price","discount_rate",
    "revenue","cost","gross_profit"
}

def load_sales(path: Path) -> pd.DataFrame:
    frame = pd.read_csv(path, parse_dates=["order_date"])
    missing = REQUIRED.difference(frame.columns)
    if missing:
        raise ValueError(f"Missing required columns: {sorted(missing)}")
    if frame["order_id"].duplicated().any():
        raise ValueError("Duplicate order identifiers were found.")
    if (frame[["units","unit_price","revenue","cost"]] < 0).any().any():
        raise ValueError("Negative numeric value was found.")
    difference = (frame["gross_profit"] - (frame["revenue"] - frame["cost"])).abs()
    if (difference > 0.01).any():
        raise ValueError("Gross-profit formula validation failed.")
    return frame

def build_monthly_region(frame: pd.DataFrame) -> pd.DataFrame:
    result = (
        frame.groupby(["year","month","region"], as_index=False)
        .agg(
            revenue=("revenue","sum"),
            gross_profit=("gross_profit","sum"),
            orders=("order_id","nunique"),
            units=("units","sum"),
        )
    )
    result["average_order_value"] = result["revenue"] / result["orders"]
    result["gross_margin"] = result["gross_profit"] / result["revenue"]
    return result

def run(input_path: Path, output_dir: Path) -> dict[str, object]:
    frame = load_sales(input_path)
    monthly = build_monthly_region(frame)
    output_dir.mkdir(parents=True, exist_ok=True)
    monthly.to_csv(output_dir / "monthly-region-kpis.csv", index=False)
    summary = {
        "rows": int(len(frame)),
        "orders": int(frame["order_id"].nunique()),
        "revenue": float(frame["revenue"].sum()),
        "grossProfit": float(frame["gross_profit"].sum()),
        "customers": int(frame["customer_id"].nunique()),
    }
    (output_dir / "summary.json").write_text(json.dumps(summary, indent=2))
    return summary

def main() -> None:
    base = Path(__file__).resolve().parents[4]
    summary = run(base / "data" / "sales.csv", base / "outputs")
    print(json.dumps(summary, indent=2))

if __name__ == "__main__":
    main()
