-- Create Patient table
CREATE TABLE dbo.Patient (
    patient_id NVARCHAR(20) NOT NULL PRIMARY KEY,
    email NVARCHAR(150) NOT NULL,
    contact NVARCHAR(20),
    address NVARCHAR(255),
    status NVARCHAR(10) NOT NULL DEFAULT 'approved',
    user_name NVARCHAR(150),
    patient_name NVARCHAR(150),
    date_of_birth DATE,
    guardian_name NVARCHAR(150),
    gender NVARCHAR(10),
    nic NVARCHAR(20)
);

-- Create indexes for better performance
CREATE INDEX idx_patient_email ON dbo.Patient(email);
CREATE INDEX idx_patient_status ON dbo.Patient(status);
CREATE INDEX idx_patient_nic ON dbo.Patient(nic);

