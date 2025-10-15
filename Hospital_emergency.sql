CREATE TABLE hospital_emergency (
    patient_id VARCHAR(20) PRIMARY KEY,
    admission_date VARCHAR(50) NOT NULL,
    first_initial VARCHAR(5) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10) NOT NULL,
    age INT NOT NULL,
    race VARCHAR(100),
    department_referral VARCHAR(100),
    admission_flag BOOLEAN,
    satisfaction_score DECIMAL(3,1),
    wait_time INT,
    cm INT
);

Select  e.age,
		e.race,
		e.patient_id,
		e.last_name,
		e.department_referral
from hospital_emergency as e


SELECT department_referral, COUNT(*) AS total_referrals
FROM hospital_emergency
WHERE department_referral IS NOT NULL
GROUP BY department_referral
ORDER BY total_referrals DESC;


