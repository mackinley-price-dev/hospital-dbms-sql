/*
Group 4
select_scripts.sql
28 November 2026
INFT 2101
*/

/*
READ ME
These are demo scripts to show valid outputs, once implemented into a 
working application, validation and error handling would be necessary to ensure 
data privacy and safety. Additionally, these scripts may be modified and 
for effectiveness in the demo application. 
*/
--Room Utilization Queries 
--Overall Occupancy by rooms 
SELECT 
    r.room_number,
    r.room_type,
    COUNT(ba.allocation_id) AS current_occupants,
    --proposed total_beds column to show how many beds there are in the room 
    --this will allow users to quickly see what rooms are completely occupied 
    rt.max_beds AS total_beds
FROM room r
LEFT JOIN bed b 
    ON r.room_number = b.room_number
LEFT JOIN bed_allocation ba 
    ON b.location_id = ba.location_id 
    AND ba.end_date IS NULL
JOIN room_type rt 
    ON rt.room_type = r.room_type
GROUP BY r.room_number, r.room_type, rt.max_beds
ORDER BY r.room_number;
--Overall Occupancy by beds 
SELECT 
    CONCAT(b.location_id, b.bed_letter) AS bed_code,
    --proposed adding room number as well to help distinguish between bed locations
    b.room_number,
    COUNT(ba.allocation_id) AS current_occupants
FROM bed b
LEFT JOIN bed_allocation ba 
    ON b.location_id = ba.location_id 
    AND ba.end_date IS NULL
GROUP BY b.location_id, b.bed_letter, b.room_number
ORDER BY b.location_id;
--Occupancy by room type
SELECT 
    rt.room_type,
    --proposed total_beds column to show how many beds there are in the room 
    --this will allow users to quickly see what roomtypes are running about of availability 
    COUNT(b.location_id) AS total_beds,
    COUNT(ba.allocation_id) AS current_occupants
FROM room_type rt
LEFT JOIN room r 
    ON rt.room_type = r.room_type
LEFT JOIN bed b 
    ON r.room_number = b.room_number
LEFT JOIN bed_allocation ba 
    ON b.location_id = ba.location_id 
    AND (ba.end_date IS NULL 
    OR ba.end_date > CAST(GETDATE() AS DATE))
GROUP BY rt.room_type
ORDER BY rt.room_type;
--# of beds discharging patients today 
SELECT 
    COUNT(b.location_id) AS total_beds_discharging_today
FROM bed b
JOIN bed_allocation ba 
    ON b.location_id = ba.location_id
WHERE ba.end_date = CAST(GETDATE() AS DATE);
    --proposed variation/additional script that shows bed names 
    --that are being discharged from for a more clear output of data 
    SELECT 
        CONCAT(b.location_id, b.bed_letter) AS beds_being_discharged
    FROM bed b
    JOIN bed_allocation ba 
        ON b.location_id = ba.location_id
    WHERE ba.end_date = CAST(GETDATE() AS DATE)
    GROUP BY CONCAT(b.location_id, b.bed_letter); 
--# of empty rooms by room type 
SELECT 
    r.room_type,
    COUNT(r.room_number) AS empty_rooms
FROM room r
WHERE r.room_number NOT IN (
    SELECT b.room_number
    FROM bed b
    JOIN bed_allocation ba 
        ON b.location_id = ba.location_id
    WHERE ba.end_date IS NULL 
       OR ba.end_date > CAST(GETDATE() AS DATE))
GROUP BY r.room_type;
    --proposed variation//additional script to break down the 
    --data by room number for clearer data output
    SELECT 
        r.room_type,
        r.room_number
    FROM room r
    WHERE r.room_number NOT IN (
        SELECT b.room_number
        FROM bed b
        JOIN bed_allocation ba 
            ON b.location_id = ba.location_id
        WHERE ba.end_date IS NULL 
        OR ba.end_date > CAST(GETDATE() AS DATE))
    ORDER BY r.room_type;
--PHYSICIAN-PATIENT DETAILS 
--THE PHYSICIAN'S PATIENTS CURRENT IN THE HOSPITAL 
SELECT 
    ph.physician_id,
    CONCAT('Dr. ', ph.last_name) AS physician_name,
    p.patient_id,
    CONCAT(p.last_name, ', ', p.first_name) AS patient_name,
    CONCAT(b.room_number, b.bed_letter) AS location,
    a.date_admitted
FROM admission a
JOIN patient p 
    ON a.patient_id = p.patient_id
JOIN physician ph 
    ON a.referring_physician_id = ph.physician_id
JOIN bed_allocation ba 
    ON a.admission_id = ba.admission_id
JOIN bed b 
    ON ba.location_id = b.location_id
WHERE (a.date_discharged IS NULL 
    OR a.date_discharged > CAST(GETDATE() AS DATE))
    AND (ba.end_date IS NULL 
    OR ba.end_date > CAST(GETDATE() AS DATE))
    AND ph.physician_id IS NOT NULL -- change to 'AND ph.physician_id = *actual physicianid*;' to see a specific physicians admitted patients 
ORDER BY ph.physician_id; -- remove order by clause if only one physicianid 
--PATIENT DETAILS 
SELECT 
    p.patient_id,
    p.first_name,
    p.last_name,
    p.address,
    p.city,
    p.province,
    p.postal_code,
    p.phone_number,
    p.sex,
    p.hcn
FROM patient p
WHERE p.patient_id IS NOT NULL; --Change to 'WHERE p.patient_id = *actual patientid*' to see a specific patient info 
--PATIENT PAST, UPCOMING, & TOTAL APPOINTMENTS
SELECT 
    p.patient_id,
    CONCAT('Dr. ', ph.last_name) AS physician,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    COUNT(app.appointment_id) AS total_appointments,
    --proposed data for past vs upcoming appointments
    SUM(CASE WHEN app.date < CAST(GETDATE() AS DATE) THEN 1 ELSE 0 END) AS past_appointments,
    SUM(CASE WHEN app.date >= CAST(GETDATE() AS DATE) THEN 1 ELSE 0 END) AS upcoming_appointments
FROM patient p
LEFT JOIN appointment app 
    ON p.patient_id = app.patient_id
JOIN physician ph
    ON ph.physician_id = app.physician_id
WHERE p.patient_id IS NOT NULL -- Change to 'WHERE p.patient_id = *patientID*' to see a specific patient's info
    AND ph.physician_id IS NOT NULL -- Change to 'AND ph.physician_id = *physicianID*' to see a specific physicians patient appointment history 
GROUP BY 
    p.patient_id, ph.physician_id, ph.last_name, p.first_name, p.last_name
ORDER BY 
    ph.physician_id;
--PATIENT TREATMENTS & DETAILS
SELECT 
    t.treatment_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    CONCAT('Dr. ', ph.last_name) AS physician_name,
    t.description,
    t.date,
    t.time,
    t.status,
    t.notes
FROM treatment t
JOIN patient p 
    ON t.patient_id = p.patient_id
JOIN physician ph 
    ON t.physician_id = ph.physician_id
WHERE t.patient_id IS NOT NULL -- Change to 'WHERE t.patient_id = *actual patientid*' to see a specific patient info 
ORDER BY t.date, t.time;
