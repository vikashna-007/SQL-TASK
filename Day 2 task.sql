USE Day2_Practice;

SELECT Name, Department, Marks FROM Students WHERE Department = 'CSE' AND Marks > 85;

SELECT Name, Department
FROM Students
WHERE Department = 'CSE' OR Department = 'ECE';

SELECT Name, Department
FROM Students
WHERE NOT Department = 'CSE';

SELECT Name
FROM Students
WHERE Name LIKE 'A%';

SELECT Name
FROM Students
WHERE Name LIKE 'R%';

SELECT Name
FROM Students
WHERE Name LIKE '_a%';

SELECT Name, Department
FROM Students
WHERE Department IN ('CSE', 'IT');

SELECT Name, Marks
FROM Students
WHERE Marks BETWEEN 80 AND 90;

SELECT Name, Marks,
       CASE
           WHEN Marks >= 90 THEN 'A Grade'
           WHEN Marks >= 80 THEN 'B Grade'
           ELSE 'C Grade'
       END AS Grade
FROM Students;


