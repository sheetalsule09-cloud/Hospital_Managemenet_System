USE hospital_management;

-- 1. View all appointments with patient and doctor names.
SELECT
    a.appointment_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    d.specialization,
    a.appointment_date,
    a.status
FROM appointments AS a
JOIN patients AS p ON a.patient_id = p.patient_id
JOIN doctors AS d ON a.doctor_id = d.doctor_id
ORDER BY a.appointment_date;

-- 2. Count appointments handled by each doctor.
SELECT
    d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    COUNT(a.appointment_id) AS total_appointments
FROM doctors AS d
LEFT JOIN appointments AS a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, doctor_name
ORDER BY total_appointments DESC;

-- 3. Calculate collected revenue and outstanding balance.
SELECT
    SUM(amount_paid) AS total_collected,
    SUM(total_amount - amount_paid) AS outstanding_balance
FROM billing;

-- 4. List unpaid or partially paid bills.
SELECT
    b.bill_id,
    b.appointment_id,
    b.total_amount,
    b.amount_paid,
    (b.total_amount - b.amount_paid) AS balance_due,
    b.payment_status
FROM billing AS b
WHERE b.payment_status IN ('Unpaid', 'Partial');

-- 5. Appointment count by status.
SELECT status, COUNT(*) AS appointment_count
FROM appointments
GROUP BY status;

-- 6. Total billed amount by doctor.
SELECT
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    SUM(b.total_amount) AS total_billed
FROM doctors AS d
JOIN appointments AS a ON d.doctor_id = a.doctor_id
JOIN billing AS b ON a.appointment_id = b.appointment_id
GROUP BY d.doctor_id, doctor_name
ORDER BY total_billed DESC;
