SELECT 
    CASE
        WHEN s.id%2 <> 0 AND s.id < (select MAX(ss.id) from seat as ss) THEN s.id+1
        WHEN s.id%2 = 0 then s.id-1
        Else s.id
    END AS id ,  s.student 
FROM Seat as s ORDER BY id ;