-- Create Clinic table
CREATE TABLE dbo.Clinic (
    clinic_id NVARCHAR(20) NOT NULL PRIMARY KEY,
    email NVARCHAR(150) NOT NULL,
    contact NVARCHAR(20),
    rnumber NVARCHAR(50),
    institution NVARCHAR(20),
    address NVARCHAR(255),
    status NVARCHAR(10) NOT NULL DEFAULT 'approved',
    admin_approval NVARCHAR(20) NOT NULL DEFAULT 'not approved',
    certificate NVARCHAR(255),
    user_name NVARCHAR(150)
);

-- Create indexes for better performance
CREATE INDEX idx_clinic_email ON dbo.Clinic(email);
CREATE INDEX idx_clinic_status ON dbo.Clinic(status);
CREATE INDEX idx_clinic_admin_approval ON dbo.Clinic(admin_approval);
CREATE INDEX idx_clinic_institution ON dbo.Clinic(institution);

