-- Create Users table for user authentication and account management
CREATE TABLE dbo.Users (
    user_id NVARCHAR(20) NOT NULL PRIMARY KEY,
    email NVARCHAR(150) NOT NULL UNIQUE,
    password NVARCHAR(255) NOT NULL,
    role NVARCHAR(20) NOT NULL,
    status NVARCHAR(10) NOT NULL DEFAULT 'approved',
    admin_approval NVARCHAR(20) NOT NULL DEFAULT 'not approved'
);

-- Create indexes for better performance
CREATE INDEX idx_users_email ON dbo.Users(email);
CREATE INDEX idx_users_role ON dbo.Users(role);
CREATE INDEX idx_users_status ON dbo.Users(status);
CREATE INDEX idx_users_admin_approval ON dbo.Users(admin_approval);

