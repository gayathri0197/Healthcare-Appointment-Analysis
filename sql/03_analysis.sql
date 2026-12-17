-- Which age groups uses which department
SELECT Department, CASE
WHEN Age<30 THEN 'Under 30'
WHEN Age<50 THEN 'Under 30-50'
ELSE 'Above 50'
  END AS 'Age_Category'
FROM Appointments 
GROUP BY Department;

-- Result:
Department	Age_Category
Cardiology	Under 30-50
Dermatology	Above 50
GP	Under 30
Orthopaedics	Under 30-50
-- Explanation:
/*Under 30 to 50 people meet departments like cardiology, Gp and orthopaedics while
above 50 people spend appointments to dermatalogy department*/

-- Q2: Do new patients and follow-up patients have different waiting times and costs?
SELECT Type, waitminutes, costs
FROM Appointments
GROUP BY Type;
