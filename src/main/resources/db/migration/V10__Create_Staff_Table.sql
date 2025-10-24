-- Create Staff table
CREATE TABLE dbo.Staff (
    staff_id BIGINT IDENTITY(1,1) PRIMARY KEY,
    email NVARCHAR(150) NOT NULL,
    name NVARCHAR(100) NOT NULL,
    contact NVARCHAR(20),
    role NVARCHAR(50) NOT NULL,
    qualifications NVARCHAR(100),
    specialization NVARCHAR(50),
    institutionType NVARCHAR(20) NOT NULL,
    institutionId NVARCHAR(20) NOT NULL,
    invitationAccepted NVARCHAR(20) NOT NULL DEFAULT 'not approved',
    invitation_token NVARCHAR(255),
    invitation_sent_at DATETIME2,
    invitation_accepted_at DATETIME2,
    created_at DATETIME2,
    updated_at DATETIME2
);

-- Create indexes for better performance
CREATE INDEX idx_staff_email ON dbo.Staff(email);
CREATE INDEX idx_staff_role ON dbo.Staff(role);
CREATE INDEX idx_staff_institution ON dbo.Staff(institutionId, institutionType);
CREATE INDEX idx_staff_invitation_accepted ON dbo.Staff(invitationAccepted);

