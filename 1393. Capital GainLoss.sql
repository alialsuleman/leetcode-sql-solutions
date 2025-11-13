SELECT new_stocks.stock_name , SUM(new_stocks.price) AS capital_gain_loss
FROM (
    SELECT stock_name  , operation  , 
    CASE
            WHEN s.operation = "Buy" THEN -1*SUM(s.price)
            Else  SUM(s.price)
    END AS price FROM Stocks AS s GROUP BY s.stock_name  , s.operation 
) AS new_stocks 
GROUP BY stock_name ;