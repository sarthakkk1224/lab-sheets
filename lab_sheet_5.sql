LABSHEET - 5 SQL JOINS
SELECT * FROM Student INNER JOIN Department ON Student.City = Department.Location;

SELECT Student.Name, Department.Dept_Name FROM Student INNER JOIN Department ON Student.Student_ID = Department.Dept_ID;

SELECT Employee.Emp_Name, Department.Dept_Name FROM Employee INNER JOIN Department ON Employee.Department = Department.Dept_Name;

SELECT Student.Name, Course.Course_Name, Course.Fees FROM Student INNER JOIN Course ON Student.Course = Course.Course_Name;

SELECT Student.Name FROM Student INNER JOIN Department ON Student.Student_ID = Department.Dept_ID WHERE Department.Dept_Name = 'Computer Science';

SELECT Student.Name, Department.Dept_Name FROM Student LEFT OUTER JOIN Department ON Student.Student_ID = Department.Dept_ID;

SELECT Student.Name, Department.Dept_Name FROM Student RIGHT OUTER JOIN Department ON Student.Student_ID = Department.Dept_ID;

SELECT Student.Name FROM Student LEFT JOIN Department ON Student.Student_ID = Department.Dept_ID WHERE Department.Dept_ID IS NULL;

SELECT Department.Dept_Name FROM Student RIGHT JOIN Department ON Student.Student_ID = Department.Dept_ID WHERE Student.Student_ID IS NULL;

SELECT Student.Name, Department.Dept_Name FROM Student LEFT JOIN Department ON Student.Student_ID = Department.Dept_ID
UNION
SELECT Student.Name, Department.Dept_Name FROM Student RIGHT JOIN Department ON Student.Student_ID = Department.Dept_ID;

SELECT Student.Name, Course.Course_Name FROM Student CROSS JOIN Course;

SELECT COUNT(*) AS Total_Combinations FROM Student CROSS JOIN Course;

SELECT * FROM Student NATURAL JOIN Department;

SELECT Student.Name, Course.Course_Name, Department.Dept_Name 
FROM Student 
JOIN Course ON Student.Course = Course.Course_Name 
JOIN Department ON Student.Student_ID = Department.Dept_ID;

SELECT E1.Emp_Name, E1.Salary, E1.Department 
FROM Employee E1 
WHERE E1.Salary > (SELECT AVG(E2.Salary) FROM Employee E2 WHERE E2.Department = E1.Department);

SELECT Department.Dept_Name, COUNT(Student.Student_ID) AS Total_Students 
FROM Department 
LEFT JOIN Student ON Department.Dept_ID = Student.Student_ID 
GROUP BY Department.Dept_Name 
ORDER BY Total_Students DESC 
LIMIT 1;

SELECT Department.Dept_Name, COUNT(Student.Student_ID) AS Total_Students 
FROM Department 
LEFT JOIN Student ON Department.Dept_ID = Student.Student_ID 
GROUP BY Department.Dept_Name;

SELECT Course.Course_Name, COUNT(Student.Student_ID) AS Enrolled_Students 
FROM Course 
LEFT JOIN Student ON Course.Course_Name = Student.Course 
GROUP BY Course.Course_Name;

SELECT Department.Dept_Name, Course.Course_Name, COUNT(Student.Student_ID) AS Student_Count 
FROM Department 
LEFT JOIN Student ON Department.Dept_ID = Student.Student_ID 
INNER JOIN Course ON Student.Course = Course.Course_Name 
GROUP BY Department.Dept_Name, Course.Course_Name;
