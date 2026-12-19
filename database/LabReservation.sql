CREATE DATABASE LabReservation;
GO
USE LabReservation;
GO

CREATE TABLE dbo.Roles               (RoleId   INT PRIMARY KEY, Name NVARCHAR(30) NOT NULL UNIQUE);
CREATE TABLE dbo.ResourceTypes       (TypeId   INT PRIMARY KEY, Name NVARCHAR(30) NOT NULL UNIQUE);
CREATE TABLE dbo.ResourceStatuses    (StatusId INT PRIMARY KEY, Name NVARCHAR(30) NOT NULL UNIQUE);
CREATE TABLE dbo.ReservationStatuses (StatusId INT PRIMARY KEY, Name NVARCHAR(30) NOT NULL UNIQUE);

CREATE TABLE dbo.Settings
(
    SettingKey   NVARCHAR(50)  PRIMARY KEY,
    SettingValue INT           NOT NULL,
    Description  NVARCHAR(200) NOT NULL
);

CREATE TABLE dbo.Categories
(
    CategoryId INT IDENTITY(1,1) PRIMARY KEY,
    Name       NVARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE dbo.Faculties
(
    FacultyId INT IDENTITY(1,1) PRIMARY KEY,
    Name      NVARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE dbo.Departments
(
    DepartmentId INT IDENTITY(1,1) PRIMARY KEY,
    FacultyId    INT NOT NULL REFERENCES dbo.Faculties(FacultyId),
    Name         NVARCHAR(100) NOT NULL,
    UNIQUE (FacultyId, Name)
);

CREATE TABLE dbo.Users
(
    UserId       INT IDENTITY(1,1) PRIMARY KEY,
    FullName     NVARCHAR(100) NOT NULL,
    Email        NVARCHAR(150) NOT NULL,
    PasswordHash NVARCHAR(200) NOT NULL,
    UniversityId NVARCHAR(20)  NOT NULL,
    DepartmentId INT NOT NULL REFERENCES dbo.Departments(DepartmentId),
    RoleId       INT NOT NULL DEFAULT 1 REFERENCES dbo.Roles(RoleId),
    IsBlocked    BIT NOT NULL DEFAULT 0,
    IsDeleted    BIT NOT NULL DEFAULT 0
);
CREATE UNIQUE INDEX UX_Users_Email        ON dbo.Users(Email)        WHERE IsDeleted = 0;
CREATE UNIQUE INDEX UX_Users_UniversityId ON dbo.Users(UniversityId) WHERE IsDeleted = 0;

CREATE TABLE dbo.Resources
(
    ResourceId   INT IDENTITY(1,1) PRIMARY KEY,
    Name         NVARCHAR(100)  NOT NULL,
    Description  NVARCHAR(1000) NULL,
    TypeId       INT NOT NULL REFERENCES dbo.ResourceTypes(TypeId),
    CategoryId   INT NULL REFERENCES dbo.Categories(CategoryId),
    DepartmentId INT NOT NULL REFERENCES dbo.Departments(DepartmentId),
    Location     NVARCHAR(150) NOT NULL,
    Capacity     INT NULL CHECK (Capacity > 0),
    StatusId     INT NOT NULL DEFAULT 1 REFERENCES dbo.ResourceStatuses(StatusId),
    AccessLevel  INT NOT NULL CHECK (AccessLevel IN (1, 2, 3)),
    OpenTime     TIME(0) NOT NULL,
    CloseTime    TIME(0) NOT NULL,
    ImageType    NVARCHAR(30)   NULL,
    ImageData    VARBINARY(MAX) NULL CHECK (DATALENGTH(ImageData) <= 5242880),
    IsDeleted    BIT NOT NULL DEFAULT 0,
    CHECK (OpenTime < CloseTime)
);
CREATE INDEX IX_Resources_Department ON dbo.Resources(DepartmentId);

CREATE TABLE dbo.LaboratoryDetails
(
    ResourceId            INT PRIMARY KEY REFERENCES dbo.Resources(ResourceId),
    LabNumber             NVARCHAR(30)  NOT NULL,
    Supervisor            NVARCHAR(100) NOT NULL,
    AvailableWorkstations INT NULL CHECK (AvailableWorkstations >= 0),
    SupportedActivities   NVARCHAR(500) NULL
);

CREATE TABLE dbo.WorkstationDetails
(
    ResourceId        INT PRIMARY KEY REFERENCES dbo.Resources(ResourceId),
    ComputerSpecs     NVARCHAR(500) NOT NULL,
    InstalledSoftware NVARCHAR(500) NULL,
    OperatingSystem   NVARCHAR(100) NOT NULL
);

CREATE TABLE dbo.EquipmentDetails
(
    ResourceId        INT PRIMARY KEY REFERENCES dbo.Resources(ResourceId),
    EquipmentModel    NVARCHAR(100)  NOT NULL,
    SerialNumber      NVARCHAR(100)  NOT NULL,
    UsageInstructions NVARCHAR(1000) NULL,
    RequiredTraining  NVARCHAR(500)  NULL
);

CREATE TABLE dbo.MeetingRoomDetails
(
    ResourceId          INT PRIMARY KEY REFERENCES dbo.Resources(ResourceId),
    RoomNumber          NVARCHAR(30)  NOT NULL,
    SeatingCapacity     INT NOT NULL CHECK (SeatingCapacity > 0),
    AvailableFacilities NVARCHAR(500) NULL
);

CREATE TABLE dbo.Reservations
(
    ReservationId   INT IDENTITY(1,1) PRIMARY KEY,
    ResourceId      INT NOT NULL REFERENCES dbo.Resources(ResourceId),
    UserId          INT NOT NULL REFERENCES dbo.Users(UserId),
    StartAt         DATETIME2(0)  NOT NULL,
    EndAt           DATETIME2(0)  NOT NULL,
    Purpose         NVARCHAR(20)  NOT NULL CHECK (Purpose IN (N'Study', N'Research', N'Teaching')),
    StatusId        INT NOT NULL REFERENCES dbo.ReservationStatuses(StatusId),
    RejectionReason NVARCHAR(300) NULL,
    CreatedAt       DATETIME2(0)  NOT NULL DEFAULT SYSDATETIME(),
    CHECK (StartAt < EndAt)
);
CREATE INDEX IX_Reservations_Resource ON dbo.Reservations(ResourceId, StartAt, EndAt);
CREATE INDEX IX_Reservations_User     ON dbo.Reservations(UserId);

CREATE TABLE dbo.ReservationHistory
(
    HistoryId     INT IDENTITY(1,1) PRIMARY KEY,
    ReservationId INT NOT NULL REFERENCES dbo.Reservations(ReservationId),
    OldStatusId   INT NULL REFERENCES dbo.ReservationStatuses(StatusId),
    NewStatusId   INT NOT NULL REFERENCES dbo.ReservationStatuses(StatusId),
    ChangedBy     INT NOT NULL REFERENCES dbo.Users(UserId),
    ChangedAt     DATETIME2(0) NOT NULL DEFAULT SYSDATETIME()
);
CREATE INDEX IX_ReservationHistory_Reservation ON dbo.ReservationHistory(ReservationId);

CREATE TABLE dbo.Maintenance
(
    MaintenanceId INT IDENTITY(1,1) PRIMARY KEY,
    ResourceId    INT NOT NULL REFERENCES dbo.Resources(ResourceId),
    StartAt       DATETIME2(0)  NOT NULL,
    EndAt         DATETIME2(0)  NOT NULL,
    Reason        NVARCHAR(300) NOT NULL,
    CHECK (StartAt < EndAt)
);
CREATE INDEX IX_Maintenance_Resource ON dbo.Maintenance(ResourceId, StartAt, EndAt);
GO

INSERT INTO dbo.Roles VALUES (1, N'Student'), (2, N'Faculty Member'), (3, N'Laboratory Administrator'), (4, N'System Administrator');
INSERT INTO dbo.ResourceTypes VALUES (1, N'Laboratory'), (2, N'Computer Workstation'), (3, N'Scientific Equipment'), (4, N'Meeting Room');
INSERT INTO dbo.ResourceStatuses VALUES (1, N'Available'), (2, N'Unavailable'), (3, N'Under Maintenance'), (4, N'Inactive');
INSERT INTO dbo.ReservationStatuses VALUES (1, N'Pending Approval'), (2, N'Approved'), (3, N'Rejected'), (4, N'Cancelled'), (5, N'Completed');
INSERT INTO dbo.Settings VALUES (N'MaxReservationHours', 4, N'Maximum length of one reservation in hours');
INSERT INTO dbo.Faculties (Name) VALUES (N'Information Technology'), (N'Science'), (N'Engineering');
INSERT INTO dbo.Departments (FacultyId, Name) VALUES
    (1, N'Software Engineering'), (1, N'Computer Science'), (2, N'Chemistry'), (2, N'Physics'), (3, N'Civil Engineering');
INSERT INTO dbo.Categories (Name) VALUES (N'Teaching'), (N'Research');

INSERT INTO dbo.Users (FullName, Email, PasswordHash, UniversityId, DepartmentId, RoleId) VALUES
    (N'System Admin',    N'admin@uni.test',    N'bGhZodut5mx6/ciSqEHKWg==:hEHB4Rsphf9Xb/qnT/yvkiiMgsOfvh3Kt7KSx3UdU6g=', N'A0001', 1, 4),
    (N'Lina Saleh',      N'labadmin@uni.test', N'BsKvG/CPkKM2JvBIBq2dDA==:kOPzaAKYSTtIbhtt/e5X28NNjTDufJ9uvCvMR8bN9hc=', N'A0002', 1, 3),
    (N'Dr. Omar Khaled', N'faculty@uni.test',  N'QQDrBhZzqU8gmQ5lXguntA==:N5HXIxz7jM4dcx5z6WUJgPudAsqzOdzsFvfvqrFTllg=', N'F1001', 1, 2),
    (N'Ali Ahmad',       N'student@uni.test',  N'yAi3rsH0SMUXhfq4cRC2ww==:DX77faP6qLbE6auBxBW1NGzo83RCSwwUc2rWoB12lyA=', N'S2001', 1, 1);

INSERT INTO dbo.Resources (Name, Description, TypeId, CategoryId, DepartmentId, Location, Capacity, AccessLevel, OpenTime, CloseTime) VALUES
    (N'Programming Lab',  N'Lab for programming courses',       1, 1, 1, N'IT Building, Floor 1', 30,   1, '08:00', '18:00'),
    (N'AI Workstation',   N'Powerful computer for AI projects', 2, 2, 1, N'IT Building, Floor 2', 1,    2, '08:00', '18:00'),
    (N'Network Analyzer', N'Device for testing networks',       3, 2, 1, N'IT Store',             NULL, 3, '09:00', '15:00'),
    (N'Meeting Room A',   N'Room for meetings and discussions', 4, 1, 1, N'IT Building, Floor 3', 12,   1, '08:00', '20:00');

INSERT INTO dbo.LaboratoryDetails  VALUES (1, N'L101', N'Dr. Omar Khaled', 30, N'Programming courses');
INSERT INTO dbo.WorkstationDetails VALUES (2, N'32 GB RAM, RTX 4070', N'Python, MATLAB', N'Windows 11');
INSERT INTO dbo.EquipmentDetails   VALUES (3, N'NA-500', N'SN-1001', N'Read the manual before use', N'Lab safety course');
INSERT INTO dbo.MeetingRoomDetails VALUES (4, N'R301', 12, N'Projector, Whiteboard');
GO

CREATE OR ALTER FUNCTION dbo.fn_CanManage (@UserId INT, @ResourceId INT)
RETURNS BIT
AS
BEGIN
    DECLARE @RoleId INT, @UserDepartmentId INT, @ResourceDepartmentId INT;

    SELECT @RoleId = RoleId, @UserDepartmentId = DepartmentId FROM dbo.Users WHERE UserId = @UserId;
    SELECT @ResourceDepartmentId = DepartmentId FROM dbo.Resources WHERE ResourceId = @ResourceId AND IsDeleted = 0;

    IF @ResourceDepartmentId IS NULL RETURN 0;
    IF @RoleId = 4 RETURN 1;
    IF @RoleId = 3 AND @UserDepartmentId = @ResourceDepartmentId RETURN 1;
    RETURN 0;
END
GO

CREATE OR ALTER FUNCTION dbo.fn_CanSee (@UserId INT, @ResourceId INT)
RETURNS BIT
AS
BEGIN
    DECLARE @RoleId INT, @UserFacultyId INT, @ResourceFacultyId INT, @AccessLevel INT;

    IF dbo.fn_CanManage(@UserId, @ResourceId) = 1 RETURN 1;

    SELECT @RoleId = u.RoleId, @UserFacultyId = d.FacultyId
    FROM dbo.Users u
    JOIN dbo.Departments d ON d.DepartmentId = u.DepartmentId
    WHERE u.UserId = @UserId;

    SELECT @AccessLevel = r.AccessLevel, @ResourceFacultyId = d.FacultyId
    FROM dbo.Resources r
    JOIN dbo.Departments d ON d.DepartmentId = r.DepartmentId
    WHERE r.ResourceId = @ResourceId AND r.IsDeleted = 0 AND r.StatusId <> 4;

    IF @RoleId NOT IN (1, 2) RETURN 0;
    IF @AccessLevel = 1 RETURN 1;
    IF @AccessLevel = 2 AND @UserFacultyId = @ResourceFacultyId RETURN 1;
    IF @AccessLevel = 3 AND @RoleId = 2 RETURN 1;
    RETURN 0;
END
GO

CREATE OR ALTER VIEW dbo.vw_Users
AS
SELECT u.UserId, u.FullName, u.Email, u.PasswordHash, u.UniversityId, u.RoleId, u.IsBlocked,
       u.DepartmentId, d.Name AS DepartmentName, f.Name AS FacultyName
FROM dbo.Users u
JOIN dbo.Departments d ON d.DepartmentId = u.DepartmentId
JOIN dbo.Faculties f   ON f.FacultyId = d.FacultyId
WHERE u.IsDeleted = 0;
GO

CREATE OR ALTER VIEW dbo.vw_Resources
AS
SELECT r.ResourceId, r.Name, r.Description, r.TypeId, r.Location, r.Capacity, r.StatusId, r.AccessLevel, r.OpenTime, r.CloseTime,
       r.CategoryId, c.Name AS CategoryName, r.DepartmentId, d.Name AS DepartmentName, d.FacultyId, f.Name AS FacultyName,
       CASE WHEN r.ImageData IS NULL THEN 0 ELSE 1 END AS HasImage,
       CASE WHEN r.StatusId = 1 AND EXISTS (SELECT 1 FROM dbo.Maintenance m
                                            WHERE m.ResourceId = r.ResourceId AND m.StartAt <= SYSDATETIME() AND m.EndAt > SYSDATETIME())
            THEN 3 ELSE r.StatusId END AS CurrentStatusId,
       l.LabNumber, l.Supervisor, l.AvailableWorkstations, l.SupportedActivities,
       w.ComputerSpecs, w.InstalledSoftware, w.OperatingSystem,
       e.EquipmentModel, e.SerialNumber, e.UsageInstructions, e.RequiredTraining,
       m.RoomNumber, m.SeatingCapacity, m.AvailableFacilities
FROM dbo.Resources r
JOIN dbo.Departments d             ON d.DepartmentId = r.DepartmentId
JOIN dbo.Faculties f               ON f.FacultyId = d.FacultyId
LEFT JOIN dbo.Categories c         ON c.CategoryId = r.CategoryId
LEFT JOIN dbo.LaboratoryDetails l  ON l.ResourceId = r.ResourceId
LEFT JOIN dbo.WorkstationDetails w ON w.ResourceId = r.ResourceId
LEFT JOIN dbo.EquipmentDetails e   ON e.ResourceId = r.ResourceId
LEFT JOIN dbo.MeetingRoomDetails m ON m.ResourceId = r.ResourceId
WHERE r.IsDeleted = 0;
GO

CREATE OR ALTER VIEW dbo.vw_Reservations
AS
SELECT v.ReservationId, v.ResourceId, r.Name AS ResourceName, r.Location, v.UserId, u.FullName AS UserName, u.Email AS UserEmail,
       v.StartAt, v.EndAt, v.Purpose, v.StatusId, v.RejectionReason, v.CreatedAt
FROM dbo.Reservations v
JOIN dbo.Resources r ON r.ResourceId = v.ResourceId
JOIN dbo.Users u     ON u.UserId = v.UserId;
GO

CREATE OR ALTER PROCEDURE dbo.sp_Users_Register
    @FullName NVARCHAR(100), @Email NVARCHAR(150), @PasswordHash NVARCHAR(200),
    @UniversityId NVARCHAR(20), @FacultyId INT, @DepartmentId INT
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @Error NVARCHAR(200);

    IF NOT EXISTS (SELECT 1 FROM dbo.Departments WHERE DepartmentId = @DepartmentId AND FacultyId = @FacultyId)
        SET @Error = N'Please choose a valid faculty and department.';
    ELSE IF EXISTS (SELECT 1 FROM dbo.Users WHERE Email = @Email AND IsDeleted = 0)
        SET @Error = N'This email is already registered.';
    ELSE IF EXISTS (SELECT 1 FROM dbo.Users WHERE UniversityId = @UniversityId AND IsDeleted = 0)
        SET @Error = N'This university ID is already registered.';
    ELSE
        INSERT INTO dbo.Users (FullName, Email, PasswordHash, UniversityId, DepartmentId)
        VALUES (@FullName, @Email, @PasswordHash, @UniversityId, @DepartmentId);

    SELECT @Error AS Error;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Users_GetByEmail @Email NVARCHAR(150)
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM dbo.vw_Users WHERE Email = @Email;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Users_GetById @UserId INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM dbo.vw_Users WHERE UserId = @UserId;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Users_GetAll
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM dbo.vw_Users ORDER BY FullName;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Users_UpdateProfile @UserId INT, @FullName NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.Users SET FullName = @FullName WHERE UserId = @UserId;
    SELECT NULL AS Error;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Users_ChangePassword @UserId INT, @PasswordHash NVARCHAR(200)
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.Users SET PasswordHash = @PasswordHash WHERE UserId = @UserId;
    SELECT NULL AS Error;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Users_SetBlocked @UserId INT, @IsBlocked BIT
AS
BEGIN
    SET NOCOUNT ON;
    UPDATE dbo.Users SET IsBlocked = @IsBlocked WHERE UserId = @UserId;
    SELECT NULL AS Error;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Users_ChangeRole @UserId INT, @RoleId INT, @DepartmentId INT
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @Error NVARCHAR(200);

    IF NOT EXISTS (SELECT 1 FROM dbo.Roles WHERE RoleId = @RoleId)
        SET @Error = N'Please choose a valid role.';
    ELSE IF NOT EXISTS (SELECT 1 FROM dbo.Departments WHERE DepartmentId = @DepartmentId)
        SET @Error = N'Please choose a valid department.';
    ELSE
        UPDATE dbo.Users SET RoleId = @RoleId, DepartmentId = @DepartmentId WHERE UserId = @UserId;

    SELECT @Error AS Error;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Users_Delete @UserId INT, @DeletedBy INT
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @Now DATETIME2(0) = SYSDATETIME();

    BEGIN TRY
        BEGIN TRANSACTION;

        UPDATE dbo.Users SET IsDeleted = 1 WHERE UserId = @UserId;

        INSERT INTO dbo.ReservationHistory (ReservationId, OldStatusId, NewStatusId, ChangedBy)
        SELECT ReservationId, StatusId, 4, @DeletedBy
        FROM dbo.Reservations
        WHERE UserId = @UserId AND StatusId IN (1, 2) AND StartAt > @Now;

        UPDATE dbo.Reservations SET StatusId = 4
        WHERE UserId = @UserId AND StatusId IN (1, 2) AND StartAt > @Now;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH

    SELECT NULL AS Error;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Faculties_GetAll
AS
BEGIN
    SET NOCOUNT ON;
    SELECT FacultyId, Name FROM dbo.Faculties ORDER BY Name;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Faculties_Save @FacultyId INT, @Name NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @Error NVARCHAR(200);

    IF @Name IS NULL
        SET @Error = N'Name is required.';
    ELSE IF EXISTS (SELECT 1 FROM dbo.Faculties WHERE Name = @Name AND FacultyId <> @FacultyId)
        SET @Error = N'This name already exists.';
    ELSE IF @FacultyId = 0
        INSERT INTO dbo.Faculties (Name) VALUES (@Name);
    ELSE
        UPDATE dbo.Faculties SET Name = @Name WHERE FacultyId = @FacultyId;

    SELECT @Error AS Error;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Faculties_Delete @FacultyId INT
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @Error NVARCHAR(200);

    IF EXISTS (SELECT 1 FROM dbo.Departments WHERE FacultyId = @FacultyId)
        SET @Error = N'This item is used by other records and cannot be deleted.';
    ELSE
        DELETE FROM dbo.Faculties WHERE FacultyId = @FacultyId;

    SELECT @Error AS Error;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Departments_GetAll
AS
BEGIN
    SET NOCOUNT ON;
    SELECT d.DepartmentId, d.Name, d.FacultyId, f.Name AS FacultyName
    FROM dbo.Departments d
    JOIN dbo.Faculties f ON f.FacultyId = d.FacultyId
    ORDER BY f.Name, d.Name;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Departments_Save @DepartmentId INT, @FacultyId INT, @Name NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @Error NVARCHAR(200);

    IF @Name IS NULL
        SET @Error = N'Name is required.';
    ELSE IF NOT EXISTS (SELECT 1 FROM dbo.Faculties WHERE FacultyId = @FacultyId)
        SET @Error = N'Please choose a faculty.';
    ELSE IF EXISTS (SELECT 1 FROM dbo.Departments WHERE FacultyId = @FacultyId AND Name = @Name AND DepartmentId <> @DepartmentId)
        SET @Error = N'This name already exists.';
    ELSE IF @DepartmentId = 0
        INSERT INTO dbo.Departments (FacultyId, Name) VALUES (@FacultyId, @Name);
    ELSE
        UPDATE dbo.Departments SET Name = @Name WHERE DepartmentId = @DepartmentId;

    SELECT @Error AS Error;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Departments_Delete @DepartmentId INT
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @Error NVARCHAR(200);

    IF EXISTS (SELECT 1 FROM dbo.Users WHERE DepartmentId = @DepartmentId)
        OR EXISTS (SELECT 1 FROM dbo.Resources WHERE DepartmentId = @DepartmentId)
        SET @Error = N'This item is used by other records and cannot be deleted.';
    ELSE
        DELETE FROM dbo.Departments WHERE DepartmentId = @DepartmentId;

    SELECT @Error AS Error;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Categories_GetAll
AS
BEGIN
    SET NOCOUNT ON;
    SELECT CategoryId, Name FROM dbo.Categories ORDER BY Name;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Categories_Save @CategoryId INT, @Name NVARCHAR(100)
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @Error NVARCHAR(200);

    IF @Name IS NULL
        SET @Error = N'Name is required.';
    ELSE IF EXISTS (SELECT 1 FROM dbo.Categories WHERE Name = @Name AND CategoryId <> @CategoryId)
        SET @Error = N'This name already exists.';
    ELSE IF @CategoryId = 0
        INSERT INTO dbo.Categories (Name) VALUES (@Name);
    ELSE
        UPDATE dbo.Categories SET Name = @Name WHERE CategoryId = @CategoryId;

    SELECT @Error AS Error;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Categories_Delete @CategoryId INT
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @Error NVARCHAR(200);

    IF EXISTS (SELECT 1 FROM dbo.Resources WHERE CategoryId = @CategoryId)
        SET @Error = N'This item is used by other records and cannot be deleted.';
    ELSE
        DELETE FROM dbo.Categories WHERE CategoryId = @CategoryId;

    SELECT @Error AS Error;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Settings_GetAll
AS
BEGIN
    SET NOCOUNT ON;
    SELECT SettingKey, SettingValue, Description FROM dbo.Settings ORDER BY SettingKey;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Settings_Update @SettingKey NVARCHAR(50), @SettingValue INT
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @Error NVARCHAR(200);

    IF @SettingValue < 1
        SET @Error = N'The value must be a number greater than zero.';
    ELSE
        UPDATE dbo.Settings SET SettingValue = @SettingValue WHERE SettingKey = @SettingKey;

    SELECT @Error AS Error;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Resources_GetVisible @UserId INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM dbo.vw_Resources WHERE dbo.fn_CanSee(@UserId, ResourceId) = 1 ORDER BY Name;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Resources_GetManaged @UserId INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM dbo.vw_Resources WHERE dbo.fn_CanManage(@UserId, ResourceId) = 1 ORDER BY Name;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Resources_GetById @UserId INT, @ResourceId INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM dbo.vw_Resources WHERE ResourceId = @ResourceId AND dbo.fn_CanSee(@UserId, ResourceId) = 1;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Resources_GetImage @UserId INT, @ResourceId INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT ImageType, ImageData
    FROM dbo.Resources
    WHERE ResourceId = @ResourceId AND ImageData IS NOT NULL AND dbo.fn_CanSee(@UserId, ResourceId) = 1;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Resources_GetSchedule @ResourceId INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT StartAt, EndAt, CASE WHEN StatusId = 1 THEN N'Pending' ELSE N'Reserved' END AS Title
    FROM dbo.Reservations
    WHERE ResourceId = @ResourceId AND StatusId IN (1, 2) AND EndAt > SYSDATETIME()
    UNION ALL
    SELECT StartAt, EndAt, N'Maintenance'
    FROM dbo.Maintenance
    WHERE ResourceId = @ResourceId AND EndAt > SYSDATETIME()
    ORDER BY StartAt;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Resources_GetBusyIds @StartAt DATETIME2(0), @EndAt DATETIME2(0)
AS
BEGIN
    SET NOCOUNT ON;
    SELECT ResourceId FROM dbo.Reservations WHERE StatusId IN (1, 2) AND StartAt < @EndAt AND EndAt > @StartAt
    UNION
    SELECT ResourceId FROM dbo.Maintenance WHERE StartAt < @EndAt AND EndAt > @StartAt;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Resources_Save
    @UserId INT, @ResourceId INT, @TypeId INT, @Name NVARCHAR(100), @Description NVARCHAR(1000), @CategoryId INT, @DepartmentId INT,
    @Location NVARCHAR(150), @Capacity INT, @AccessLevel INT, @OpenTime TIME(0), @CloseTime TIME(0),
    @ImageType NVARCHAR(30) = NULL, @ImageData VARBINARY(MAX) = NULL,
    @LabNumber NVARCHAR(30) = NULL, @Supervisor NVARCHAR(100) = NULL, @AvailableWorkstations INT = NULL, @SupportedActivities NVARCHAR(500) = NULL,
    @ComputerSpecs NVARCHAR(500) = NULL, @InstalledSoftware NVARCHAR(500) = NULL, @OperatingSystem NVARCHAR(100) = NULL,
    @EquipmentModel NVARCHAR(100) = NULL, @SerialNumber NVARCHAR(100) = NULL, @UsageInstructions NVARCHAR(1000) = NULL, @RequiredTraining NVARCHAR(500) = NULL,
    @RoomNumber NVARCHAR(30) = NULL, @SeatingCapacity INT = NULL, @AvailableFacilities NVARCHAR(500) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @Error NVARCHAR(200);

    BEGIN TRY
        BEGIN TRANSACTION;

        IF @ResourceId <> 0 AND dbo.fn_CanManage(@UserId, @ResourceId) = 0
            SET @Error = N'You are not allowed to do this action.';
        ELSE IF @ResourceId <> 0 AND NOT EXISTS (SELECT 1 FROM dbo.Resources WHERE ResourceId = @ResourceId AND TypeId = @TypeId)
            SET @Error = N'The type of a resource cannot be changed.';
        ELSE IF NOT EXISTS (SELECT 1 FROM dbo.Departments WHERE DepartmentId = @DepartmentId)
            SET @Error = N'Please choose a valid department.';
        ELSE IF EXISTS (SELECT 1 FROM dbo.vw_Resources WHERE SerialNumber = @SerialNumber AND ResourceId <> @ResourceId)
            SET @Error = N'This serial number already exists.';
        ELSE IF @ResourceId = 0
        BEGIN
            INSERT INTO dbo.Resources (Name, Description, TypeId, CategoryId, DepartmentId, Location, Capacity, AccessLevel, OpenTime, CloseTime, ImageType, ImageData)
            VALUES (@Name, @Description, @TypeId, @CategoryId, @DepartmentId, @Location, @Capacity, @AccessLevel, @OpenTime, @CloseTime, @ImageType, @ImageData);

            SET @ResourceId = SCOPE_IDENTITY();

            IF @TypeId = 1 INSERT INTO dbo.LaboratoryDetails  VALUES (@ResourceId, @LabNumber, @Supervisor, @AvailableWorkstations, @SupportedActivities);
            IF @TypeId = 2 INSERT INTO dbo.WorkstationDetails VALUES (@ResourceId, @ComputerSpecs, @InstalledSoftware, @OperatingSystem);
            IF @TypeId = 3 INSERT INTO dbo.EquipmentDetails   VALUES (@ResourceId, @EquipmentModel, @SerialNumber, @UsageInstructions, @RequiredTraining);
            IF @TypeId = 4 INSERT INTO dbo.MeetingRoomDetails VALUES (@ResourceId, @RoomNumber, @SeatingCapacity, @AvailableFacilities);
        END
        ELSE
        BEGIN
            UPDATE dbo.Resources
            SET Name = @Name, Description = @Description, CategoryId = @CategoryId, DepartmentId = @DepartmentId, Location = @Location,
                Capacity = @Capacity, AccessLevel = @AccessLevel, OpenTime = @OpenTime, CloseTime = @CloseTime
            WHERE ResourceId = @ResourceId;

            IF @ImageData IS NOT NULL
                UPDATE dbo.Resources SET ImageType = @ImageType, ImageData = @ImageData WHERE ResourceId = @ResourceId;

            IF @TypeId = 1
                UPDATE dbo.LaboratoryDetails
                SET LabNumber = @LabNumber, Supervisor = @Supervisor, AvailableWorkstations = @AvailableWorkstations, SupportedActivities = @SupportedActivities
                WHERE ResourceId = @ResourceId;
            IF @TypeId = 2
                UPDATE dbo.WorkstationDetails
                SET ComputerSpecs = @ComputerSpecs, InstalledSoftware = @InstalledSoftware, OperatingSystem = @OperatingSystem
                WHERE ResourceId = @ResourceId;
            IF @TypeId = 3
                UPDATE dbo.EquipmentDetails
                SET EquipmentModel = @EquipmentModel, SerialNumber = @SerialNumber, UsageInstructions = @UsageInstructions, RequiredTraining = @RequiredTraining
                WHERE ResourceId = @ResourceId;
            IF @TypeId = 4
                UPDATE dbo.MeetingRoomDetails
                SET RoomNumber = @RoomNumber, SeatingCapacity = @SeatingCapacity, AvailableFacilities = @AvailableFacilities
                WHERE ResourceId = @ResourceId;
        END

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH

    SELECT @Error AS Error;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Resources_SetStatus @UserId INT, @ResourceId INT, @StatusId INT
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @Error NVARCHAR(200);

    IF dbo.fn_CanManage(@UserId, @ResourceId) = 0
        SET @Error = N'You are not allowed to do this action.';
    ELSE IF NOT EXISTS (SELECT 1 FROM dbo.ResourceStatuses WHERE StatusId = @StatusId)
        SET @Error = N'Please choose a valid status.';
    ELSE
        UPDATE dbo.Resources SET StatusId = @StatusId WHERE ResourceId = @ResourceId;

    SELECT @Error AS Error;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Resources_Delete @UserId INT, @ResourceId INT
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @Error NVARCHAR(200), @StatusId INT;

    BEGIN TRY
        BEGIN TRANSACTION;

        SELECT @StatusId = StatusId FROM dbo.Resources WITH (UPDLOCK) WHERE ResourceId = @ResourceId;

        IF dbo.fn_CanManage(@UserId, @ResourceId) = 0
            SET @Error = N'You are not allowed to do this action.';
        ELSE IF EXISTS (SELECT 1 FROM dbo.Reservations WHERE ResourceId = @ResourceId AND StatusId IN (1, 2) AND EndAt > SYSDATETIME())
            SET @Error = N'There are pending or approved reservations. Cancel or reject them first.';
        ELSE
            UPDATE dbo.Resources SET IsDeleted = 1 WHERE ResourceId = @ResourceId;

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH

    SELECT @Error AS Error;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Reservations_Create
    @UserId INT, @ResourceId INT, @StartAt DATETIME2(0), @EndAt DATETIME2(0), @Purpose NVARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @Pending INT = 1, @Approved INT = 2, @Available INT = 1;
    DECLARE @Error NVARCHAR(200), @RoleId INT, @MaxHours INT, @StatusId INT, @OpenTime TIME(0), @CloseTime TIME(0);

    SELECT @RoleId = RoleId FROM dbo.Users WHERE UserId = @UserId;
    SELECT @MaxHours = SettingValue FROM dbo.Settings WHERE SettingKey = N'MaxReservationHours';

    BEGIN TRY
        BEGIN TRANSACTION;

        SELECT @StatusId = StatusId, @OpenTime = OpenTime, @CloseTime = CloseTime
        FROM dbo.Resources WITH (UPDLOCK)
        WHERE ResourceId = @ResourceId;

        IF @RoleId NOT IN (1, 2)
            SET @Error = N'Only students and faculty members can reserve.';
        ELSE IF dbo.fn_CanSee(@UserId, @ResourceId) = 0
            SET @Error = N'The resource was not found.';
        ELSE IF @StatusId <> @Available
            SET @Error = N'This resource is not available now.';
        ELSE IF @EndAt <= @StartAt OR CAST(@StartAt AS DATE) <> CAST(@EndAt AS DATE)
            SET @Error = N'The end time must be after the start time, on the same day.';
        ELSE IF @StartAt < SYSDATETIME()
            SET @Error = N'The chosen time is in the past.';
        ELSE IF CAST(@StartAt AS TIME(0)) < @OpenTime OR CAST(@EndAt AS TIME(0)) > @CloseTime
            SET @Error = N'The chosen time is outside the operating hours of the resource.';
        ELSE IF DATEDIFF(MINUTE, @StartAt, @EndAt) > @MaxHours * 60
            SET @Error = N'The reservation is longer than the allowed number of hours.';
        ELSE IF EXISTS (SELECT 1 FROM dbo.Maintenance WHERE ResourceId = @ResourceId AND StartAt < @EndAt AND EndAt > @StartAt)
            SET @Error = N'The resource has maintenance in this period.';
        ELSE IF EXISTS (SELECT 1 FROM dbo.Reservations
                        WHERE ResourceId = @ResourceId AND StatusId IN (@Pending, @Approved) AND StartAt < @EndAt AND EndAt > @StartAt)
            SET @Error = N'This period overlaps with another reservation.';
        ELSE
        BEGIN
            INSERT INTO dbo.Reservations (ResourceId, UserId, StartAt, EndAt, Purpose, StatusId)
            VALUES (@ResourceId, @UserId, @StartAt, @EndAt, @Purpose, @Pending);

            INSERT INTO dbo.ReservationHistory (ReservationId, NewStatusId, ChangedBy)
            VALUES (SCOPE_IDENTITY(), @Pending, @UserId);
        END

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH

    SELECT @Error AS Error;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Reservations_ChangeStatus
    @UserId INT, @ReservationId INT, @NewStatusId INT, @Reason NVARCHAR(300) = NULL
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @Pending INT = 1, @Approved INT = 2, @Rejected INT = 3, @Cancelled INT = 4, @Completed INT = 5, @Available INT = 1;
    DECLARE @Error NVARCHAR(200), @Now DATETIME2(0) = SYSDATETIME();
    DECLARE @ResourceId INT, @ResourceStatusId INT, @OwnerId INT, @OldStatusId INT;
    DECLARE @StartAt DATETIME2(0), @EndAt DATETIME2(0), @IsManager BIT;

    BEGIN TRY
        BEGIN TRANSACTION;

        SELECT @ResourceId = ResourceId FROM dbo.Reservations WHERE ReservationId = @ReservationId;

        SELECT @ResourceStatusId = StatusId FROM dbo.Resources WITH (UPDLOCK) WHERE ResourceId = @ResourceId;

        SELECT @OwnerId = UserId, @OldStatusId = StatusId, @StartAt = StartAt, @EndAt = EndAt
        FROM dbo.Reservations
        WHERE ReservationId = @ReservationId;

        SET @IsManager = dbo.fn_CanManage(@UserId, @ResourceId);

        IF @OwnerId IS NULL
            SET @Error = N'The reservation was not found.';
        ELSE IF @IsManager = 0 AND @OwnerId <> @UserId
            SET @Error = N'You are not allowed to do this action.';
        ELSE IF @IsManager = 0 AND @NewStatusId <> @Cancelled
            SET @Error = N'You are not allowed to do this action.';
        ELSE IF @NewStatusId IN (@Approved, @Rejected) AND @OldStatusId <> @Pending
            SET @Error = N'This action is not possible in the current status.';
        ELSE IF @NewStatusId = @Cancelled AND @OldStatusId NOT IN (@Pending, @Approved)
            SET @Error = N'This action is not possible in the current status.';
        ELSE IF @NewStatusId = @Completed AND @OldStatusId <> @Approved
            SET @Error = N'This action is not possible in the current status.';
        ELSE IF @NewStatusId = @Cancelled AND @IsManager = 0 AND @StartAt <= @Now
            SET @Error = N'The reservation has already started.';
        ELSE IF @NewStatusId = @Completed AND @StartAt > @Now
            SET @Error = N'The reservation has not started yet.';
        ELSE IF @NewStatusId = @Rejected AND @Reason IS NULL
            SET @Error = N'Please write the rejection reason.';
        ELSE IF @NewStatusId = @Approved AND @StartAt < @Now
            SET @Error = N'The chosen time is in the past.';
        ELSE IF @NewStatusId = @Approved AND @ResourceStatusId <> @Available
            SET @Error = N'This resource is not available now.';
        ELSE IF @NewStatusId = @Approved AND EXISTS (SELECT 1 FROM dbo.Maintenance WHERE ResourceId = @ResourceId AND StartAt < @EndAt AND EndAt > @StartAt)
            SET @Error = N'The resource has maintenance in this period.';
        ELSE IF @NewStatusId = @Approved AND EXISTS (SELECT 1 FROM dbo.Reservations
                                                     WHERE ResourceId = @ResourceId AND StatusId = @Approved AND StartAt < @EndAt AND EndAt > @StartAt)
            SET @Error = N'This period overlaps with another reservation.';
        ELSE
        BEGIN
            UPDATE dbo.Reservations
            SET StatusId = @NewStatusId, RejectionReason = @Reason
            WHERE ReservationId = @ReservationId;

            INSERT INTO dbo.ReservationHistory (ReservationId, OldStatusId, NewStatusId, ChangedBy)
            VALUES (@ReservationId, @OldStatusId, @NewStatusId, @UserId);
        END

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH

    SELECT @Error AS Error;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Reservations_GetByUser @UserId INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM dbo.vw_Reservations WHERE UserId = @UserId ORDER BY StartAt DESC;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Reservations_GetManaged @UserId INT, @StatusId INT, @ResourceId INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM dbo.vw_Reservations
    WHERE dbo.fn_CanManage(@UserId, ResourceId) = 1
      AND (@StatusId IS NULL OR StatusId = @StatusId)
      AND (@ResourceId IS NULL OR ResourceId = @ResourceId)
    ORDER BY StartAt DESC;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Reservations_GetById @UserId INT, @ReservationId INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT * FROM dbo.vw_Reservations
    WHERE ReservationId = @ReservationId AND (UserId = @UserId OR dbo.fn_CanManage(@UserId, ResourceId) = 1);
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Reservations_GetHistory @ReservationId INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT h.OldStatusId, h.NewStatusId, u.FullName AS ChangedByName, h.ChangedAt
    FROM dbo.ReservationHistory h
    JOIN dbo.Users u ON u.UserId = h.ChangedBy
    WHERE h.ReservationId = @ReservationId
    ORDER BY h.HistoryId;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Maintenance_GetManaged @UserId INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT m.MaintenanceId, r.Name AS ResourceName, m.StartAt, m.EndAt, m.Reason
    FROM dbo.Maintenance m
    JOIN dbo.Resources r ON r.ResourceId = m.ResourceId
    WHERE dbo.fn_CanManage(@UserId, m.ResourceId) = 1
    ORDER BY m.StartAt DESC;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Maintenance_Create
    @UserId INT, @ResourceId INT, @StartAt DATETIME2(0), @EndAt DATETIME2(0), @Reason NVARCHAR(300)
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @Error NVARCHAR(200), @StatusId INT;

    BEGIN TRY
        BEGIN TRANSACTION;

        SELECT @StatusId = StatusId FROM dbo.Resources WITH (UPDLOCK) WHERE ResourceId = @ResourceId;

        IF dbo.fn_CanManage(@UserId, @ResourceId) = 0
            SET @Error = N'You are not allowed to do this action.';
        ELSE IF @EndAt <= @StartAt
            SET @Error = N'The end time must be after the start time.';
        ELSE IF EXISTS (SELECT 1 FROM dbo.Reservations
                        WHERE ResourceId = @ResourceId AND StatusId IN (1, 2) AND StartAt < @EndAt AND EndAt > @StartAt)
            SET @Error = N'There are pending or approved reservations. Cancel or reject them first.';
        ELSE
            INSERT INTO dbo.Maintenance (ResourceId, StartAt, EndAt, Reason) VALUES (@ResourceId, @StartAt, @EndAt, @Reason);

        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION;
        THROW;
    END CATCH

    SELECT @Error AS Error;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Maintenance_Cancel @UserId INT, @MaintenanceId INT
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @Error NVARCHAR(200);
    DECLARE @ResourceId INT = (SELECT ResourceId FROM dbo.Maintenance WHERE MaintenanceId = @MaintenanceId);

    IF dbo.fn_CanManage(@UserId, @ResourceId) = 0
        SET @Error = N'You are not allowed to do this action.';
    ELSE
        DELETE FROM dbo.Maintenance WHERE MaintenanceId = @MaintenanceId;

    SELECT @Error AS Error;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Statistics_GetManaged @UserId INT
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @Now DATETIME2(0) = SYSDATETIME();

    SELECT r.ResourceId, r.Name AS ResourceName, r.TypeId,
           COUNT(v.ReservationId) AS TotalCount,
           SUM(CASE WHEN v.StatusId = 1 THEN 1 ELSE 0 END) AS PendingCount,
           SUM(CASE WHEN v.StatusId = 2 THEN 1 ELSE 0 END) AS ApprovedCount,
           SUM(CASE WHEN v.StatusId = 3 THEN 1 ELSE 0 END) AS RejectedCount,
           SUM(CASE WHEN v.StatusId = 4 THEN 1 ELSE 0 END) AS CancelledCount,
           SUM(CASE WHEN v.StatusId = 5 THEN 1 ELSE 0 END) AS CompletedCount,
           CAST(100.0 * SUM(CASE WHEN v.StatusId IN (2, 5) AND v.StartAt BETWEEN DATEADD(DAY, -30, @Now) AND @Now
                                 THEN DATEDIFF(MINUTE, v.StartAt, v.EndAt) ELSE 0 END)
                / (30 * DATEDIFF(MINUTE, r.OpenTime, r.CloseTime)) AS DECIMAL(5, 1)) AS Utilization
    FROM dbo.Resources r
    LEFT JOIN dbo.Reservations v ON v.ResourceId = r.ResourceId
    WHERE dbo.fn_CanManage(@UserId, r.ResourceId) = 1
    GROUP BY r.ResourceId, r.Name, r.TypeId, r.OpenTime, r.CloseTime
    ORDER BY r.Name;
END
GO

CREATE OR ALTER PROCEDURE dbo.sp_Dashboard_Get @UserId INT
AS
BEGIN
    SET NOCOUNT ON;
    SELECT (SELECT COUNT(*) FROM dbo.Reservations WHERE UserId = @UserId AND StatusId = 1) AS MyPending,
           (SELECT COUNT(*) FROM dbo.Reservations WHERE UserId = @UserId AND StatusId = 2 AND EndAt > SYSDATETIME()) AS MyUpcoming,
           (SELECT COUNT(*) FROM dbo.Reservations WHERE StatusId = 1 AND dbo.fn_CanManage(@UserId, ResourceId) = 1) AS ManagedPending,
           (SELECT COUNT(*) FROM dbo.Resources WHERE dbo.fn_CanManage(@UserId, ResourceId) = 1) AS ManagedResources,
           (SELECT COUNT(*) FROM dbo.Users WHERE IsDeleted = 0) AS TotalUsers;
END
GO

PRINT N'Logins: admin@uni.test, labadmin@uni.test, faculty@uni.test, student@uni.test';
PRINT N'Password for all: Demo@123';
GO
