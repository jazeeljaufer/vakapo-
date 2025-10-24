-- Create Hospital table
CREATE TABLE dbo.Hospital (
    hospital_id NVARCHAR(20) NOT NULL PRIMARY KEY,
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
CREATE INDEX idx_hospital_email ON dbo.Hospital(email);
CREATE INDEX idx_hospital_status ON dbo.Hospital(status);
CREATE INDEX idx_hospital_admin_approval ON dbo.Hospital(admin_approval);
CREATE INDEX idx_hospital_institution ON dbo.Hospital(institution);

