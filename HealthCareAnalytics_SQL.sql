SHOW VARIABLES LIKE 'secure_file_priv';
CREATE DATABASE healthcare_db;
USE healthcare_db;

# KPI 1 : Total Patients 
select count( distinct patient_id) As Total_Patients from patient;

# KPI 2 : Total Doctors
select count(distinct Doctor_id) As Total_Doctors from doctors;

# KPI 3 : Total Visits
select count(distinct visit_id) As Total_Visits from visit;

# KPI 4 : Average Age Of Patients
select round(avg(age),0) As Average_age from patient;

# KPI 5 : Top 5 Diagnosed Condition
select Diagnosis,
 count(*) As Total_diagnosis
 from visit
 group by Diagnosis
 order by Total_diagnosis desc
 limit 5;
 
# KPI 6 : Follow up rate
select
 Round(count(
	case
		when follow_up = 'Yes' then 1
    End)*100/count(*),2) As follow_up
from visit;

# KPI 7 : Treatmet Cost per visit(avg)
select Round(avg(Visit_Cost),2) As Treatment_Cost_Per_Visit
from(
   select visit_id,
	 sum(Treatment_Cost) As Visit_Cost
   From treatments
   group by visit_id
 ) t;  
 
# KPI 8 : Total Lab Test Conducted
select count(*) As Total_lab_tests
from lab_test; 

# KPI 9 : Percentage of Abnormal Lab Result
select 
	(sum(case when Test_Result = 'Abnormal' 
			then '1'
            else '0'
		End
		)*100/count(*)) As Abnormal_Percentage
from lab_test;   

# KPI 10 : Doctor Workload(Avg Patient Per Doctor)    
SELECT d.Doctor_ID, d.Doctor_Name,
count(visit_id) as Total_Visits from doctors d
Join visit v on d.Doctor_ID = v.Doctor_ID
Group By d.Doctor_ID,d.Doctor_Name
Order By Doctor_ID DESC
limit 5;


# KPI 11. Total Revenue

SELECT 
CONCAT('$ ',
    CASE 
        WHEN SUM(Treatment_Cost) >= 1000000 
            THEN CONCAT(ROUND(SUM(Treatment_Cost)/1000000,2), ' M')
        ELSE ROUND(SUM(Treatment_Cost),2)
    END
) AS Total_Revenue
FROM treatments;
SELECT 
CONCAT('$', ROUND((SUM(treatment_cost) + SUM(cost)) / 1000000, 2), 'M') AS Total_Revenue
FROM treatments



