-- Create vaccination_schedule table
CREATE TABLE dbo.vaccination_schedule (
    schedule_id BIGINT IDENTITY(1,1) PRIMARY KEY,
    doctorName NVARCHAR(100) NOT NULL,
    vaccineName NVARCHAR(100) NOT NULL,
    institutionType NVARCHAR(20) NOT NULL,
    institutionId NVARCHAR(20) NOT NULL,
    timeFrom NVARCHAR(10) NOT NULL,
    timeTo NVARCHAR(10) NOT NULL,
    days NVARCHAR(100) NOT NULL,
    status NVARCHAR(20) NOT NULL DEFAULT 'scheduled',
    notes NVARCHAR(255),
    created_at DATETIME2,
    updated_at DATETIME2
);

-- Create indexes for better performance
CREATE INDEX idx_vaccination_schedule_doctor ON dbo.vaccination_schedule(doctorName);
CREATE INDEX idx_vaccination_schedule_vaccine ON dbo.vaccination_schedule(vaccineName);
CREATE INDEX idx_vaccination_schedule_institution ON dbo.vaccination_schedule(institutionId, institutionType);
CREATE INDEX idx_vaccination_schedule_status ON dbo.vaccination_schedule(status);

