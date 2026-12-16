--Q1: How many appointments are recorded?
SELECT COUNT(*) as No_of_Appointments
FROM Appointments;

-- Result:
/*No_of_Appointments
12*/



--Q2: What is the average waiting time?
SELECT AVG(Waitminutes) as Average_Waiting_time
FROM Appointments;

-- Result:
/*Average_Waiting_time
36.25*/


--Q3: Which appointments have waiting times above average?
SELECT * 
FROM Appointments
WHERE waitminutes>( SELECT avg(waitminutes) from appointments);

-- RESULT:
/*AppointmentID	Age	Department	Type	WaitMinutes	Status	Cost
2	58	Cardiology	Follow-up	40	Completed	120
3	45	Orthopaedics	New	55	Completed	250
7	41	Orthopaedics	Follow-up	70	Completed	200
9	73	Cardiology	New	65	No-show	0
11	61	Orthopaedics	New	45	Cancelled	0**/


    
--Q4: Which appointments have costs above average?
SELECT * 
FROM Appointments
WHERE Cost>( SELECT avg(Cost) FROM Appointments);

-- result:
/*AppointmentID	Age	Department	Type	WaitMinutes	Status	Cost
1	34	Cardiology	New	25	Completed	180
2	58	Cardiology	Follow-up	40	Completed	120
3	45	Orthopaedics	New	55	Completed	250
6	52	Dermatology	New	20	Completed	140
7	41	Orthopaedics	Follow-up	70	Completed	200*/


--Q5: How many appointments fall into each waiting-time category?
SELECT COUNT(*), CASE 
 WHEN Waitminutes <30 THEN 'SHORT'
 WHEN Waitminutes < 50 THEN 'MEDIUM'
ELSE 'LONG'
  END AS Wait_Category
  FROM Appointments
GROUP BY Wait_Category;

-- Result:
/*count(*)	Wait_Category
3	LONG
4	MEDIUM
5	SHORT*/


--Q6: How many appointments were completed or not completed?
SELECT COUNT(*) AS No_of_appointments, CASE
 WHEN Status='Completed' THEN 'Completed' 
 ELSE 'Not Completed'
   END AS Status_Column
FROM Appointments
GROUP BY Status_Column

-- Result:
/*No_of_appointments	Status_Column
9	Completed
3	Not Completed*/


-- Q7: Which departments have appointments with waiting times above 60 minutes?
SELECT DISTINCT Department
FROM Appointments
WHERE Department IN (
    SELECT Department
    FROM Appointments
    WHERE WaitMinutes > 60);

-- Result:
/*Department
Cardiology
Orthopaedics*/


--Q8: What is the average waiting time for each department?
SELECT Department, ROUND(Avg(waitminutes),2) AS Avg_Waiting_Time
FROM Appointments 
GROUP BY Department

-- Result:
/*Department	Avg_Waiting_Time
Cardiology	43.33
Dermatology	25
GP	21.25
Orthopaedics	56.67*/
