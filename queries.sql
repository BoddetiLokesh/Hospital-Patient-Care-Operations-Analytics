-- hospital patient care operations analytics
-- data exploration and business analysis queries
-- run database.sql first, then load the data, then run this file

use hospital;

-- 1. basic data exploration

show tables;

describe rooms;
describe patients;
describe doctors;
describe appointments;
describe treatments;

select count(*) as total_rooms from rooms;
select count(*) as total_patients from patients;
select count(*) as total_doctors from doctors;
select count(*) as total_appointments from appointments;
select count(*) as total_treatments from treatments;

select * from rooms limit 10;
select * from patients limit 10;
select * from doctors limit 10;
select * from appointments limit 10;
select * from treatments limit 10;

-- 2. sprint 3: exploratory analysis

-- patient distribution by city
select city, count(*) as total_patients
from patients
group by city
order by total_patients desc;

-- appointment volume by city
select p.city, count(a.appointment_id) as total_appointments
from patients p
join appointments a on a.patient_id = p.patient_id
group by p.city
order by total_appointments desc;

-- patient distribution by patient type
select patient_type, count(*) as total_patients
from patients
group by patient_type
order by total_patients desc;

-- appointment distribution by service type
select service_type, count(*) as total_appointments
from appointments
group by service_type
order by total_appointments desc;

-- appointment distribution by booking channel
select booking_channel, count(*) as total_appointments
from appointments
group by booking_channel
order by total_appointments desc;

-- monthly appointment trend
select
    year(appointment_date) as appointment_year,
    month(appointment_date) as appointment_month,
    count(*) as total_appointments
from appointments
group by year(appointment_date), month(appointment_date)
order by appointment_year, appointment_month;

-- patient age-group analysis
select
    case
        when age < 18 then 'under 18'
        when age between 18 and 30 then '18-30'
        when age between 31 and 45 then '31-45'
        when age between 46 and 60 then '46-60'
        else 'above 60'
    end as age_group,
    count(*) as total_patients
from patients
group by age_group
order by total_patients desc;

-- patient gender distribution
select gender, count(*) as total_patients
from patients
group by gender
order by total_patients desc;

-- 3. sprint 4: business objective analysis

-- treatment status distribution
select status, count(*) as total_treatments
from treatments
group by status
order by total_treatments desc;

-- average waiting time and treatment duration by service type
select
    a.service_type,
    round(avg(t.waiting_time_min), 2) as avg_waiting_time_min,
    round(avg(t.treatment_duration_min), 2) as avg_treatment_duration_min,
    count(t.treatment_id) as total_treatments
from appointments a
join treatments t on t.appointment_id = a.appointment_id
group by a.service_type
order by avg_waiting_time_min desc;

-- treatment status by city
select
    p.city,
    t.status,
    count(*) as total_treatments
from patients p
join appointments a on a.patient_id = p.patient_id
join treatments t on t.appointment_id = a.appointment_id
group by p.city, t.status
order by p.city, total_treatments desc;

-- priority level vs average waiting time
select
    a.priority,
    round(avg(t.waiting_time_min), 2) as avg_waiting_time_min,
    count(t.treatment_id) as total_treatments
from appointments a
join treatments t on t.appointment_id = a.appointment_id
group by a.priority
order by avg_waiting_time_min desc;

-- doctor performance
select
    d.doctor_id,
    d.doctor_name,
    d.speciality,
    d.rating,
    count(t.treatment_id) as total_treatments,
    round(avg(t.waiting_time_min), 2) as avg_waiting_time_min,
    round(avg(t.treatment_duration_min), 2) as avg_treatment_duration_min
from doctors d
left join treatments t on t.doctor_id = d.doctor_id
group by d.doctor_id, d.doctor_name, d.speciality, d.rating
order by total_treatments desc;

-- active doctor count
select count(*) as active_doctors
from doctors
where lower(is_active) = 'yes';

-- room utilization by room
select
    r.room_id,
    r.room_type,
    r.equipment_type,
    count(t.treatment_id) as total_treatments
from rooms r
left join treatments t on t.room_id = r.room_id
group by r.room_id, r.room_type, r.equipment_type
order by total_treatments desc;

-- service type by room equipment
select
    a.service_type,
    r.equipment_type,
    count(t.treatment_id) as total_treatments
from appointments a
join treatments t on t.appointment_id = a.appointment_id
join rooms r on r.room_id = t.room_id
group by a.service_type, r.equipment_type
order by a.service_type, total_treatments desc;

-- treatment performance over time
select
    year(actual_treatment_date) as treatment_year,
    month(actual_treatment_date) as treatment_month,
    count(*) as total_treatments,
    round(avg(waiting_time_min), 2) as avg_waiting_time_min,
    round(avg(treatment_duration_min), 2) as avg_treatment_duration_min
from treatments
group by year(actual_treatment_date), month(actual_treatment_date)
order by treatment_year, treatment_month;

-- appointments requiring multiple treatment attempts
select
    appointment_id,
    max(treatment_attempt) as max_treatment_attempt,
    count(*) as treatment_records
from treatments
group by appointment_id
having max(treatment_attempt) > 1
order by max_treatment_attempt desc;

-- 4. data quality checks

-- appointments with missing or invalid patient references
select a.*
from appointments a
left join patients p on p.patient_id = a.patient_id
where p.patient_id is null;

-- appointments with missing or invalid doctor references
select a.*
from appointments a
left join doctors d on d.doctor_id = a.doctor_id
where d.doctor_id is null;

-- treatments with missing or invalid appointment references
select t.*
from treatments t
left join appointments a on a.appointment_id = t.appointment_id
where a.appointment_id is null;

-- treatments with missing or invalid doctor references
select t.*
from treatments t
left join doctors d on d.doctor_id = t.doctor_id
where d.doctor_id is null;

-- treatments with missing or invalid room references
select t.*
from treatments t
left join rooms r on r.room_id = t.room_id
where r.room_id is null;

-- rooms due for maintenance (older than one year)
select *
from rooms
where last_maintenance_date < date_sub(curdate(), interval 1 year);

-- 5. additional operational analysis

-- estimated appointment cost vs actual treatment cost
-- aggregate treatment costs first to avoid duplicating estimated costs
select
    sum(a.estimated_cost) as total_estimated_cost,
    sum(coalesce(x.total_actual_cost, 0)) as total_actual_treatment_cost,
    sum(coalesce(x.total_actual_cost, 0)) - sum(a.estimated_cost) as cost_difference
from appointments a
left join (
    select appointment_id, sum(treatment_cost) as total_actual_cost
    from treatments
    group by appointment_id
) x on x.appointment_id = a.appointment_id;

-- average waiting time by patient type
select
    p.patient_type,
    round(avg(t.waiting_time_min), 2) as avg_waiting_time_min,
    count(t.treatment_id) as total_treatments
from patients p
join appointments a on a.patient_id = p.patient_id
join treatments t on t.appointment_id = a.appointment_id
group by p.patient_type
order by avg_waiting_time_min desc;

-- doctor workload by speciality
select
    d.speciality,
    count(t.treatment_id) as total_treatments,
    count(distinct d.doctor_id) as total_doctors
from doctors d
left join treatments t on t.doctor_id = d.doctor_id
group by d.speciality
order by total_treatments desc;

-- room availability summary
select is_available, count(*) as total_rooms
from rooms
group by is_available
order by total_rooms desc;
