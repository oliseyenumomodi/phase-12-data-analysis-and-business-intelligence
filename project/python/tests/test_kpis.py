from decimal import Decimal
import unittest
from sales_analytics.kpis import Sale, average_order_value, gross_profit, target_attainment

class KpiTests(unittest.TestCase):
    def setUp(self):
        self.sales = [
            Sale("O-1", Decimal("100"), Decimal("60"), 2),
            Sale("O-2", Decimal("50"), Decimal("30"), 1),
        ]

    def test_gross_profit(self):
        self.assertEqual(gross_profit(self.sales), Decimal("60"))

    def test_average_order_value(self):
        self.assertEqual(average_order_value(self.sales), Decimal("75"))

    def test_target_attainment(self):
        self.assertEqual(target_attainment(Decimal("120"), Decimal("100")), Decimal("1.2"))

    def test_invalid_target(self):
        with self.assertRaises(ValueError):
            target_attainment(Decimal("10"), Decimal("0"))

if __name__ == "__main__":
    unittest.main()
