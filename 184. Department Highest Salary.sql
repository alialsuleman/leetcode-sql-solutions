SELECT d.name AS Department, e.name AS Employee, e.Salary
FROM Department d
JOIN Employee e ON d.id = e.departmentId
JOIN (
    SELECT departmentId, MAX(Salary) AS MaxSalary
    FROM Employee
    GROUP BY departmentId
) m ON e.departmentId = m.departmentId AND e.Salary = m.MaxSalary;