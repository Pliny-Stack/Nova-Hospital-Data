select 
-- Patients Column
p.patient_id as Patient_ID,
p.name as Patient_Name,
p.gender as Gender,
p.weight as Weight,
p.age as Age,
p.email as Email,
p.admission_date as Admission_Date,
p.address as Address,
p.Img as Patient_img,
p.status as Status,
CASE
	when b.bed_id  IS NULL THEN "Discharged"
    else "Still Admitted"
    end as Patient_Admission_Status,

-- Doctors Column
dr.doctor_id as Doctor_ID,
dr.name as Doctor_Name,
dr.salary as Doctor_Salary,
dr.specialization as Doctor_Specialization,
dr.department as Doctor_Department,
dr.img as Doctor_Image,

-- Beds Column
b.bed_id as Bed_ID,
b.occupied_from as Occupied_From,
b.occupied_till as Occupied_Till,
b.status as Bed_Status,

-- Room Column
r.room_id as Room_ID,
r.floor as Room_Floor,
r.room_type as Room_Type,
r.capacity as Room_Capacity,
r.daily_charge as Daily_Charge,
r. avgmontlymaintenancecost as Avg_Monthly_Maintainance_Cost,
r.status as Room_Status,

-- Department Columns
d.department_id as Department_ID,
d.name as Department_Name,
d.total_staff as Total_Staff,

-- Satisfaction Score Columns
s.satisfaction_id as Satisfaction_ID,
s.rating as Rating,
s.feedback as Feedback,

-- Surgery Columns
sur.appointment_id as Surgery_Appointment,
sur.appointment_date as Surgery_Appointment_Date,
sur.appointment_time as Surgery_Appointment_Time,
sur.status as Surgery_Status,
sur.notes as Surgery_Notes,

-- Bills Columns
hb. room_charges,
hb. surgery_charges,
hb.medicine_charges,
hb. test_charges,
hb. doctor_fees,
hb. other_charges,
hb. total_amount,
hb. discount,
hb. paid_amount,
hb. payment_method,
hb. payment_status
from 
patient p 
left join satisfaction_score s on p.patient_id = s.patient_id
left join surgery sur on sur.patient_id = p.patient_id
left join hospital_bills hb on hb.patient_id = p.patient_id
left join beds b on b.patient_id = p.patient_id
left join rooms r on r.room_id = b.room_id
left join department d on d.department_id = r.department_id
left join (select distinct patient_id, doctor_id from appointment)a on a.patient_id = p.patient_id
left join doctor dr on dr.doctor_id = a.doctor_id;