from __future__ import annotations
from dataclasses import dataclass
from decimal import Decimal

@dataclass(frozen=True, slots=True)
class Sale:
    order_id: str
    revenue: Decimal
    cost: Decimal
    units: int

def revenue(sales: list[Sale]) -> Decimal:
    return sum((sale.revenue for sale in sales), start=Decimal("0"))

def gross_profit(sales: list[Sale]) -> Decimal:
    return sum((sale.revenue - sale.cost for sale in sales), start=Decimal("0"))

def order_count(sales: list[Sale]) -> int:
    return len({sale.order_id for sale in sales})

def average_order_value(sales: list[Sale]) -> Decimal:
    orders = order_count(sales)
    return Decimal("0") if orders == 0 else revenue(sales) / orders

def target_attainment(actual: Decimal, target: Decimal) -> Decimal:
    if target <= 0:
        raise ValueError("Target must be positive.")
    return actual / target
