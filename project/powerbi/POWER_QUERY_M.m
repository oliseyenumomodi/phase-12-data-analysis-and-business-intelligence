let
    Source = Csv.Document(
        File.Contents(ParameterSalesPath),
        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]
    ),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(
        PromotedHeaders,
        {
            {"order_id", type text},
            {"order_date", type date},
            {"year", Int64.Type},
            {"month", Int64.Type},
            {"region", type text},
            {"channel", type text},
            {"customer_id", type text},
            {"product_id", type text},
            {"product_name", type text},
            {"category", type text},
            {"units", Int64.Type},
            {"unit_price", Currency.Type},
            {"discount_rate", Percentage.Type},
            {"revenue", Currency.Type},
            {"cost", Currency.Type},
            {"gross_profit", Currency.Type}
        }
    ),
    Trimmed = Table.TransformColumns(
        Typed,
        {
            {"region", Text.Trim, type text},
            {"channel", Text.Trim, type text},
            {"product_name", Text.Trim, type text}
        }
    ),
    AddedQualityFlag = Table.AddColumn(
        Trimmed,
        "quality_status",
        each if [order_id] = null or [units] <= 0 or [revenue] < 0 then "Review" else "Valid",
        type text
    )
in
    AddedQualityFlag
