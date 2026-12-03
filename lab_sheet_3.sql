-LAB 3: SQL FUNCTIONS
SELECT ABS(-15.5) AS Absolute_Value;

SELECT ROUND(123.4567, 2) AS Rounded_Value;

SELECT CEIL(42.2) AS Ceiling_Val, FLOOR(42.8) AS Floor_Val;

SELECT MOD(10, 3) AS Remainder_Val;

SELECT Emp_Name, Salary, ROUND(Salary, 0) AS Rounded_Salary FROM Employee;


SELECT COUNT(*) AS Total_Students FROM Student;

SELECT SUM(Salary) AS Total_Salary FROM Employee;

SELECT AVG(Salary) AS Average_Salary FROM Employee;

SELECT MAX(Salary) AS Highest_Salary FROM Employee;

SELECT MIN(Salary) AS Lowest_Salary FROM Employee;


SELECT UPPER(Name) AS Uppercase_Name FROM Student;

SELECT LOWER(Name) AS Lowercase_Name FROM Student;

SELECT CONVERT('123', SIGNED) AS Converted_Val;

SELECT CONCAT('John', ' ', 'Doe') AS Full_Name;

SELECT SUBSTRING(Name, 1, 3) AS Short_Name FROM Student;


SELECT CAST(12345 AS CHAR) AS Number_To_String;

SELECT CAST('456.78' AS DECIMAL(6,2)) AS String_To_Number;

SELECT DATE_FORMAT(NOW(), '%d-%m-%Y') AS Formatted_Date;

SELECT CAST('2026-10-13' AS DATE) AS Cast_Date;

SELECT CONVERT(INT, '123') AS Converted_Val;


SELECT CURRENT_DATE() AS Current_Date;

SELECT YEAR(NOW()) AS Current_Year, MONTH(NOW()) AS Current_Month, DAY(NOW()) AS Current_Day;

SELECT DATEDIFF('2026-12-31', '2026-01-01') AS Date_Difference_Days;

SELECT DATE_ADD('2026-10-13', INTERVAL 10 DAY) AS Future_Date;

