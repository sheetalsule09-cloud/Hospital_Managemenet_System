USE hospital_management;

INSERT INTO patients (first_name, last_name, date_of_birth, gender, phone, email) VALUES
('Aarav', 'Sharma', '1995-04-12', 'Male', '9000000001', 'aarav.sharma@example.com'),
('Anaya', 'Patil', '2001-09-23', 'Female', '9000000002', 'anaya.patil@example.com'),
('Rohan', 'Deshmukh', '1988-01-05', 'Male', '9000000003', 'rohan.deshmukh@example.com'),
('Meera', 'Joshi', '1992-07-17', 'Female', '9000000004', 'meera.joshi@example.com'),
('Ishita', 'Kulkarni', '2003-11-30', 'Female', '9000000005', 'ishita.kulkarni@example.com');

INSERT INTO doctors (first_name, last_name, specialization, phone, email) VALUES
('Neha', 'Mehta', 'Cardiology', '9111111111', 'neha.mehta@hospital.example'),
('Amit', 'Rao', 'Orthopedics', '9222222222', 'amit.rao@hospital.example'),
('Kavita', 'Shah', 'Dermatology', '9333333333', 'kavita.shah@hospital.example');

INSERT INTO appointments (patient_id, doctor_id, appointment_date, reason, status) VALUES
(1, 1, '2026-11-20 10:00:00', 'Routine heart check-up', 'Completed'),
(2, 3, '2026-11-21 11:30:00', 'Skin consultation', 'Completed'),
(3, 2, '2026-11-22 14:00:00', 'Knee pain', 'Scheduled'),
(4, 1, '2026-11-23 09:30:00', 'Follow-up consultation', 'Completed'),
(5, 3, '2026-11-24 16:00:00', 'Acne consultation', 'Cancelled'),
(1, 2, '2026-11-25 12:00:00', 'Back pain', 'Scheduled');

INSERT INTO billing (appointment_id, bill_date, total_amount, amount_paid, payment_status) VALUES
(1, '2026-11-20', 1500.00, 1500.00, 'Paid'),
(2, '2026-11-21', 800.00, 800.00, 'Paid'),
(3, '2026-11-22', 1200.00, 500.00, 'Partial'),
(4, '2026-11-23', 1000.00, 1000.00, 'Paid'),
(5, '2026-11-24', 700.00, 0.00, 'Unpaid');
