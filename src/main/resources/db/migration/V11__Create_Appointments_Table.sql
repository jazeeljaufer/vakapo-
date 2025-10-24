-- Create appointments table
CREATE TABLE dbo.appointments (
    appointment_id BIGINT IDENTITY(1,1) PRIMARY KEY,
    patientId NVARCHAR(20) NOT NULL,
    patientEmail NVARCHAR(150) NOT NULL,
    patientName NVARCHAR(150) NOT NULL,
    vaccineName NVARCHAR(150) NOT NULL,
    institutionType NVARCHAR(20) NOT NULL,
    institutionId NVARCHAR(20) NOT NULL,
    institutionName NVARCHAR(150) NOT NULL,
    doctorName NVARCHAR(150) NOT NULL,
    appointmentDate DATE NOT NULL,
    timeSlot NVARCHAR(20) NOT NULL,
    status NVARCHAR(20) NOT NULL DEFAULT 'scheduled',
    cancelledBy NVARCHAR(20),
    notes NVARCHAR(255),
    created_at DATETIME2,
    updated_at DATETIME2
);

-- Create indexes for better performance
CREATE INDEX idx_appointments_patient_id ON dbo.appointments(patientId);
CREATE INDEX idx_appointments_patient_email ON dbo.appointments(patientEmail);
CREATE INDEX idx_appointments_institution ON dbo.appointments(institutionId, institutionType);
CREATE INDEX idx_appointments_date ON dbo.appointments(appointmentDate);
CREATE INDEX idx_appointments_status ON dbo.appointments(status);
CREATE INDEX idx_appointments_doctor ON dbo.appointments(doctorName);

