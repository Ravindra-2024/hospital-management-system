ing recors-- Sample data for Hospital Management System
-- This script can be used to populate the database with sample data

-- Insert sample doctors
INSERT INTO doctors (name, specialization, phone_number, email, experience_years, consultation_fee) VALUES
('Dr. John Smith', 'Cardiology', '1234567890', 'john.smith@hospital.com', 15, 200.00),
('Dr. Sarah Johnson', 'Neurology', '1234567891', 'sarah.johnson@hospital.com', 12, 180.00),
('Dr. Michael Brown', 'Orthopedics', '1234567892', 'michael.brown@hospital.com', 20, 220.00),
('Dr. Emily Davis', 'Pediatrics', '1234567893', 'emily.davis@hospital.com', 8, 150.00),
('Dr. Robert Wilson', 'Dermatology', '1234567894', 'robert.wilson@hospital.com', 10, 160.00),
('Dr. Lisa Anderson', 'Gynecology', '1234567895', 'lisa.anderson@hospital.com', 14, 190.00),
('Dr. David Taylor', 'Psychiatry', '1234567896', 'david.taylor@hospital.com', 16, 170.00),
('Dr. Jennifer Martinez', 'Ophthalmology', '1234567897', 'jennifer.martinez@hospital.com', 11, 185.00);

-- Insert sample patients
INSERT INTO patients (name, phone_number, email, date_of_birth, gender, address, emergency_contact, medical_history, allergies) VALUES
('Alice Johnson', '9876543210', 'alice.johnson@email.com', '1985-03-15', 'Female', '123 Oak Street, Springfield, IL', '9876543211', 'Hypertension, Diabetes Type 2', 'Penicillin, Shellfish'),
('Bob Smith', '9876543212', 'bob.smith@email.com', '1978-07-22', 'Male', '456 Pine Avenue, Chicago, IL', '9876543213', 'High Cholesterol', 'None'),
('Carol Williams', '9876543214', 'carol.williams@email.com', '1992-11-08', 'Female', '789 Elm Drive, New York, NY', '9876543215', 'Asthma', 'Dust, Pollen'),
('David Brown', '9876543216', 'david.brown@email.com', '1980-05-30', 'Male', '321 Maple Lane, Los Angeles, CA', '9876543217', 'None', 'Latex'),
('Eva Garcia', '9876543218', 'eva.garcia@email.com', '1988-09-12', 'Female', '654 Cedar Road, Miami, FL', '9876543219', 'Migraine', 'Aspirin'),
('Frank Miller', '9876543220', 'frank.miller@email.com', '1975-12-03', 'Male', '987 Birch Street, Seattle, WA', '9876543221', 'Arthritis', 'None'),
('Grace Lee', '9876543222', 'grace.lee@email.com', '1990-01-18', 'Female', '147 Spruce Avenue, Boston, MA', '9876543223', 'Thyroid Disorder', 'Iodine'),
('Henry Clark', '9876543224', 'henry.clark@email.com', '1983-08-25', 'Male', '258 Willow Way, Denver, CO', '9876543225', 'Heart Disease', 'None');

-- Insert sample appointments
INSERT INTO appointments (doctor_id, patient_id, appointment_date_time, status, notes, prescription, diagnosis) VALUES
(1, 1, '2024-01-15 10:00:00', 'COMPLETED', 'Regular checkup', 'Lisinopril 10mg daily', 'Hypertension under control'),
(2, 2, '2024-01-16 14:30:00', 'SCHEDULED', 'Neurological examination', NULL, NULL),
(3, 3, '2024-01-17 09:15:00', 'CONFIRMED', 'Knee pain consultation', NULL, NULL),
(4, 4, '2024-01-18 11:00:00', 'SCHEDULED', 'Pediatric checkup', NULL, NULL),
(5, 5, '2024-01-19 15:45:00', 'SCHEDULED', 'Skin condition evaluation', NULL, NULL),
(6, 6, '2024-01-20 10:30:00', 'SCHEDULED', 'Annual gynecological exam', NULL, NULL),
(7, 7, '2024-01-21 13:00:00', 'SCHEDULED', 'Mental health consultation', NULL, NULL),
(8, 8, '2024-01-22 16:15:00', 'SCHEDULED', 'Eye examination', NULL, NULL),
(1, 2, '2024-01-23 09:00:00', 'SCHEDULED', 'Cardiology consultation', NULL, NULL),
(2, 3, '2024-01-24 14:00:00', 'SCHEDULED', 'Neurological follow-up', NULL, NULL);

-- Create indexes for better performance
CREATE INDEX IF NOT EXISTS idx_doctors_specialization ON doctors(specialization);
CREATE INDEX IF NOT EXISTS idx_doctors_phone ON doctors(phone_number);
CREATE INDEX IF NOT EXISTS idx_doctors_email ON doctors(email);

CREATE INDEX IF NOT EXISTS idx_patients_phone ON patients(phone_number);
CREATE INDEX IF NOT EXISTS idx_patients_email ON patients(email);
CREATE INDEX IF NOT EXISTS idx_patients_gender ON patients(gender);

CREATE INDEX IF NOT EXISTS idx_appointments_doctor ON appointments(doctor_id);
CREATE INDEX IF NOT EXISTS idx_appointments_patient ON appointments(patient_id);
CREATE INDEX IF NOT EXISTS idx_appointments_status ON appointments(status);
CREATE INDEX IF NOT EXISTS idx_appointments_date ON appointments(appointment_date_time);
CREATE INDEX IF NOT EXISTS idx_appointments_doctor_date ON appointments(doctor_id, appointment_date_time);
