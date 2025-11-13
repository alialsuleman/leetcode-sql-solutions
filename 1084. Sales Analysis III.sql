SELECT  p.product_name  , s.product_id  FROM Sales AS s JOIN Product AS p ON p.product_id  = s.product_id  GROUP BY  product_id  HAVING 
MIN(sale_date) >=  "2019-01-01" AND 
MIN(sale_date) <=  "2019-03-31" AND 
MAX(sale_date) >=  "2019-01-01" AND 
MAX(sale_date) <=  "2019-03-31"  