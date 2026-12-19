use day2_practice;

CREATE TABLE Patients (
    PatientID INT PRIMARY KEY,
    PatientName VARCHAR(50),
    Age INT,
    Disease VARCHAR(50),
    BillAmount INT,
    Status VARCHAR(20),
    DischargeDate DATE NULL
);

INSERT INTO Patients VALUES
(201, 'Arun', 25, 'Fever', 5000, 'Paid', '2026-12-10'),
(202, 'Priya', 45, 'Diabetes', 25000, 'Pending', NULL),
(203, 'Karthik', 60, 'Heart Disease', 85000, 'Pending', NULL),
(204, 'Divya', 32, 'Fever', 4500, 'Paid', '2026-12-12'),
(205, 'Ravi', 55, 'Diabetes', 35000, 'Paid', '2026-12-14'),
(206, 'Meena', 28, 'Asthma', 12000, 'Pending', NULL),
(207, 'Suresh', 65, 'Heart Disease', 95000, 'Paid', '2026-12-15'),
(208, 'Kavya', 19, 'Fever', 3000, 'Pending', NULL),
(209, 'Rajesh', 48, 'Asthma', 18000, 'Paid', '2026-12-16'),
(210, 'Anitha', 38, 'Diabetes', 28000, 'Pending', NULL);

# question 1 - Display patients aged between 25 and 60 who suffer from Diabetes or Asthma, have pending payments and have not yet been discharged.

SELECT *
FROM Patients
WHERE Age BETWEEN 25 AND 60
AND Disease IN ('Diabetes', 'Asthma')
AND Status = 'Pending'
AND DischargeDate IS NULL; 

# question 2 -  Display the top three patients with the highest pending bill amounts. Display PatientName as Patient and BillAmount as Outstanding_Amount.

 select patientname as patient , billamount as outstanding_amount from patients where status="pending" order by billamount desc limit 3;
 
 # question 3 -  Calculate the total pending bill amount, average pending bill amount, highest pending bill amount and number of patients with pending payments who have not been discharged.

 select sum(billamount),avg(billamount),max(billamount),count(patientname) from patients where status ="Pending" and dischargedate is null;
 
 # question 4 -  Display patients whose names contain 'a' as the second character and whose disease is neither Fever nor Asthma. Sort the results by age in descending order.
 
 select * from patients where patientname like "_a%" and disease!="fever" and disease!="Asthma" order by age desc;
 
 # question 5 -  Provide a 15% discount on the bill amount for patients aged 60 or above whose payment status is Pending and whose discharge date is NULL.
 
  update patients set billamount=billamount-billamount*15/100 where age>= 60 and status="pending";
  
  # question 6 -  Insert the following new patient record and display all patients with pending payments in descending order of their bill amount.

INSERT INTO Patients
VALUES (211, 'Nandhini', 42, 'Diabetes', 32000, 'Pending', NULL);

SELECT *
FROM Patients
WHERE Status = 'Pending'
ORDER BY BillAmount DESC;