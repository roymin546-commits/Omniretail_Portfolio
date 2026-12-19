EVALUATE
VAR ProductResults =
    SUMMARIZECOLUMNS(
        'sales'[product_id],
        "Total Units Sold", [02.Total Units Sold],
        "Product Rank", [Product Quantity Rank]
    )
RETURN
    TOPN(
        5,
        ProductResults,
        [Total Units Sold], DESC,
        'sales'[product_id], ASC
    )
ORDER BY
    [Total Units Sold] DESC,
    'sales'[product_id] ASC