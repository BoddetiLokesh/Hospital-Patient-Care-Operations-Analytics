-- hospital patient care operations analytics
-- database and table creation script
-- run this file first

create database hospital;
use hospital;

create table rooms (
    room_id int primary key,
    room_type varchar(50),
    floor int,
    equipment_type varchar(100),
    capacity int,
    last_maintenance_date date,
    is_available varchar(3)
);

create table patients (
    patient_id int primary key,
    patient_name varchar(100),
    age int,
    gender varchar(20),
    city varchar(100),
    patient_type varchar(50),
    preferred_time_slot varchar(50),
    registration_date date
);

create table doctors (
    doctor_id int primary key,
    doctor_name varchar(100),
    speciality varchar(100),
    hire_date date,
    rating decimal(3,2),
    employment_type varchar(50),
    is_active varchar(3)
);

create table appointments (
    appointment_id int primary key,
    patient_id int,
    appointment_date date,
    doctor_id int,
    service_type varchar(100),
    priority varchar(50),
    estimated_cost decimal(10,2),
    booking_channel varchar(50),
    constraint fk_appointments_patient
        foreign key (patient_id) references patients(patient_id),
    constraint fk_appointments_doctor
        foreign key (doctor_id) references doctors(doctor_id)
);

create table treatments (
    treatment_id int primary key,
    appointment_id int,
    doctor_id int,
    room_id int,
    actual_treatment_date date,
    status varchar(50),
    treatment_attempt int,
    treatment_duration_min int,
    waiting_time_min int,
    treatment_cost decimal(10,2),
    constraint fk_treatments_appointment
        foreign key (appointment_id) references appointments(appointment_id),
    constraint fk_treatments_doctor
        foreign key (doctor_id) references doctors(doctor_id),
    constraint fk_treatments_room
        foreign key (room_id) references rooms(room_id)
);

-- load your csv data into the tables after creating the schema.
