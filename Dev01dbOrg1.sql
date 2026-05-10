-- Export generated 2026-05-04T15:52:11
-- Source: sqlserver-odna-eastus-dev-01.database.windows.net / sqldb-odna-eastus-dev-01
SET NOCOUNT ON;
GO

CREATE TABLE [dbo].[__EFMigrationsHistory] (
    [MigrationId] nvarchar(150) CONSTRAINT [] DEFAULT  NOT NULL,
    [ProductVersion] nvarchar(32) CONSTRAINT [] DEFAULT  NOT NULL,
    CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY ([MigrationId])
);
GO

CREATE TABLE [dbo].[AppAssignment] (
    [AppAssignmentId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [TemplateId] int CONSTRAINT [] DEFAULT  NOT NULL,
    [AppId] int CONSTRAINT [] DEFAULT  NOT NULL,
    [SourceProjectsId] int CONSTRAINT [] DEFAULT  NULL,
    [SourceTemplateId] int CONSTRAINT [] DEFAULT  NULL,
    CONSTRAINT [PK_AppAssignment] PRIMARY KEY ([AppAssignmentId])
);
GO

CREATE NONCLUSTERED INDEX [IX_AppAssignment_AppId] ON [dbo].[AppAssignment] ([AppId] ASC) INCLUDE () WHERE ;
GO

CREATE NONCLUSTERED INDEX [IX_AppAssignment_SourceProjectsId] ON [dbo].[AppAssignment] ([SourceProjectsId] ASC) INCLUDE () WHERE ;
GO

CREATE NONCLUSTERED INDEX [IX_AppAssignment_SourceTemplateId] ON [dbo].[AppAssignment] ([SourceTemplateId] ASC) INCLUDE () WHERE ;
GO

CREATE NONCLUSTERED INDEX [IX_AppAssignment_TemplateId] ON [dbo].[AppAssignment] ([TemplateId] ASC) INCLUDE () WHERE ;
GO

CREATE TABLE [dbo].[AppAssignmentP] (
    [AppAssignmentPId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [PositionId] int CONSTRAINT [] DEFAULT  NOT NULL,
    [AppId] int CONSTRAINT [] DEFAULT  NOT NULL,
    CONSTRAINT [PK_AppAssignmentP] PRIMARY KEY ([AppAssignmentPId])
);
GO

CREATE NONCLUSTERED INDEX [IX_AppAssignmentP_AppId] ON [dbo].[AppAssignmentP] ([AppId] ASC) INCLUDE () WHERE ;
GO

CREATE NONCLUSTERED INDEX [IX_AppAssignmentP_PositionId] ON [dbo].[AppAssignmentP] ([PositionId] ASC) INCLUDE () WHERE ;
GO

CREATE TABLE [dbo].[AppAssignmentPr] (
    [AppAssignmentPrId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [AppId] int CONSTRAINT [] DEFAULT  NOT NULL,
    [ProjectId] int CONSTRAINT [] DEFAULT  NOT NULL,
    CONSTRAINT [PK_AppAssignmentPr] PRIMARY KEY ([AppAssignmentPrId])
);
GO

CREATE NONCLUSTERED INDEX [IX_AppAssignmentPr_AppId] ON [dbo].[AppAssignmentPr] ([AppId] ASC) INCLUDE () WHERE ;
GO

CREATE NONCLUSTERED INDEX [IX_AppAssignmentPr_ProjectId] ON [dbo].[AppAssignmentPr] ([ProjectId] ASC) INCLUDE () WHERE ;
GO

CREATE TABLE [dbo].[Apps] (
    [AppId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [Name] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Description] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Link] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    CONSTRAINT [PK_Apps] PRIMARY KEY ([AppId])
);
GO

CREATE TABLE [dbo].[Areas] (
    [AreaId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [Name] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Description] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    CONSTRAINT [PK_Areas] PRIMARY KEY ([AreaId])
);
GO

CREATE TABLE [dbo].[Audit] (
    [AuditId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [TimeStamp] datetime2(7) CONSTRAINT [] DEFAULT  NOT NULL,
    [Action] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Resource] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Outcome] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Error] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Status] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [UserName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [UserID] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [PositionID] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    CONSTRAINT [PK_Audit] PRIMARY KEY ([AuditId])
);
GO

CREATE TABLE [dbo].[Categories] (
    [CategoryId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [Name] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Description] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    CONSTRAINT [PK_Categories] PRIMARY KEY ([CategoryId])
);
GO

CREATE TABLE [dbo].[Departments] (
    [DepartmentId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [Name] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Description] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    CONSTRAINT [PK_Departments] PRIMARY KEY ([DepartmentId])
);
GO

CREATE TABLE [dbo].[Divisions] (
    [DivisionId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [Name] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Description] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    CONSTRAINT [PK_Divisions] PRIMARY KEY ([DivisionId])
);
GO

CREATE TABLE [dbo].[Employees] (
    [EmployeeId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [FirstName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [MiddleName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [LastName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [NickName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Alias] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [DisplayName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [PrincipalName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [StreetAddress1] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [StreetAddress2] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [StreetAddress3] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [City] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [State] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Zip] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Email] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [AltEmail] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Phone] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Image] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [HireDate] datetime2(7) CONSTRAINT [] DEFAULT  NULL,
    [TermDate] datetime2(7) CONSTRAINT [] DEFAULT  NULL,
    [JobTitle] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Department] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [CompanyName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Country] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [OfficeLocation] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [MobilePhone] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Mail] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [OtherMails] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    CONSTRAINT [PK_Employees] PRIMARY KEY ([EmployeeId])
);
GO

CREATE TABLE [dbo].[EmployeesStaging] (
    [Source] varchar(200) CONSTRAINT [] DEFAULT  NOT NULL,
    [EmployeeId] int CONSTRAINT [] DEFAULT  NOT NULL,
    [FirstName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [MiddleName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [LastName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [NickName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Alias] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [DisplayName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [PrincipalName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [StreetAddress1] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [StreetAddress2] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [StreetAddress3] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [City] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [State] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Zip] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Email] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [AltEmail] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Phone] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Image] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [HireDate] datetime2(7) CONSTRAINT [] DEFAULT  NULL,
    [TermDate] datetime2(7) CONSTRAINT [] DEFAULT  NULL,
    [JobTitle] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Department] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [CompanyName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Country] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [OfficeLocation] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [MobilePhone] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Mail] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [OtherMails] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL
);
GO

CREATE TABLE [dbo].[Locations] (
    [LocationId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [Title] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Description] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [StreetAddress1] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [StreetAddress2] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [City] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [State] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Zip] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Country] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    CONSTRAINT [PK_Locations] PRIMARY KEY ([LocationId])
);
GO

CREATE TABLE [dbo].[Logging] (
    [LoggingId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [Title] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [ErrorType] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [ErrorMessage] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Notes] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    CONSTRAINT [PK_Logging] PRIMARY KEY ([LoggingId])
);
GO

CREATE TABLE [dbo].[NetworkAssignment] (
    [NetworkAssignmentId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [TemplateId] int CONSTRAINT [] DEFAULT  NOT NULL,
    [NetworkId] int CONSTRAINT [] DEFAULT  NOT NULL,
    CONSTRAINT [PK_NetworkAssignment] PRIMARY KEY ([NetworkAssignmentId])
);
GO

CREATE NONCLUSTERED INDEX [IX_NetworkAssignment_NetworkId] ON [dbo].[NetworkAssignment] ([NetworkId] ASC) INCLUDE () WHERE ;
GO

CREATE NONCLUSTERED INDEX [IX_NetworkAssignment_TemplateId] ON [dbo].[NetworkAssignment] ([TemplateId] ASC) INCLUDE () WHERE ;
GO

CREATE TABLE [dbo].[NetworkAssignmentP] (
    [NetworkAssignmentPId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [PositionId] int CONSTRAINT [] DEFAULT  NOT NULL,
    [NetworkId] int CONSTRAINT [] DEFAULT  NOT NULL,
    CONSTRAINT [PK_NetworkAssignmentP] PRIMARY KEY ([NetworkAssignmentPId])
);
GO

CREATE NONCLUSTERED INDEX [IX_NetworkAssignmentP_NetworkId] ON [dbo].[NetworkAssignmentP] ([NetworkId] ASC) INCLUDE () WHERE ;
GO

CREATE NONCLUSTERED INDEX [IX_NetworkAssignmentP_PositionId] ON [dbo].[NetworkAssignmentP] ([PositionId] ASC) INCLUDE () WHERE ;
GO

CREATE TABLE [dbo].[NetworkAssignmentPr] (
    [NetworkAssignmentPrId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [NetworkId] int CONSTRAINT [] DEFAULT  NOT NULL,
    [ProjectId] int CONSTRAINT [] DEFAULT  NOT NULL,
    CONSTRAINT [PK_NetworkAssignmentPr] PRIMARY KEY ([NetworkAssignmentPrId])
);
GO

CREATE NONCLUSTERED INDEX [IX_NetworkAssignmentPr_NetworkId] ON [dbo].[NetworkAssignmentPr] ([NetworkId] ASC) INCLUDE () WHERE ;
GO

CREATE NONCLUSTERED INDEX [IX_NetworkAssignmentPr_ProjectId] ON [dbo].[NetworkAssignmentPr] ([ProjectId] ASC) INCLUDE () WHERE ;
GO

CREATE TABLE [dbo].[Networks] (
    [NetworkId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [Name] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Description] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Link] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    CONSTRAINT [PK_Networks] PRIMARY KEY ([NetworkId])
);
GO

CREATE TABLE [dbo].[Positions] (
    [PositionId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [Title] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Description] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Company] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Office] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Phone] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Mobile] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [UserId] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [EmployeeId] int CONSTRAINT [] DEFAULT  NULL,
    [AreaId] int CONSTRAINT [] DEFAULT  NULL,
    [DepartmentId] int CONSTRAINT [] DEFAULT  NULL,
    [DivisionId] int CONSTRAINT [] DEFAULT  NULL,
    [LocationId] int CONSTRAINT [] DEFAULT  NULL,
    [Hierarchy] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    CONSTRAINT [PK_Positions] PRIMARY KEY ([PositionId])
);
GO

CREATE TABLE [dbo].[ProjectAssignmentP] (
    [ProjectAssignmentPId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [PositionId] int CONSTRAINT [] DEFAULT  NOT NULL,
    [ProjectId] int CONSTRAINT [] DEFAULT  NOT NULL,
    CONSTRAINT [PK_ProjectAssignmentP] PRIMARY KEY ([ProjectAssignmentPId])
);
GO

CREATE NONCLUSTERED INDEX [IX_ProjectAssignmentP_PositionId] ON [dbo].[ProjectAssignmentP] ([PositionId] ASC) INCLUDE () WHERE ;
GO

CREATE NONCLUSTERED INDEX [IX_ProjectAssignmentP_ProjectId] ON [dbo].[ProjectAssignmentP] ([ProjectId] ASC) INCLUDE () WHERE ;
GO

CREATE TABLE [dbo].[Projects] (
    [ProjectId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [Name] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Description] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    CONSTRAINT [PK_Projects] PRIMARY KEY ([ProjectId])
);
GO

CREATE TABLE [dbo].[ReportAssignment] (
    [ReportAssignmentId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [TemplateId] int CONSTRAINT [] DEFAULT  NOT NULL,
    [ReportId] int CONSTRAINT [] DEFAULT  NOT NULL,
    [SourceProjectsId] int CONSTRAINT [] DEFAULT  NULL,
    [SourceTemplateId] int CONSTRAINT [] DEFAULT  NULL,
    CONSTRAINT [PK_ReportAssignment] PRIMARY KEY ([ReportAssignmentId])
);
GO

CREATE NONCLUSTERED INDEX [IX_ReportAssignment_ReportId] ON [dbo].[ReportAssignment] ([ReportId] ASC) INCLUDE () WHERE ;
GO

CREATE NONCLUSTERED INDEX [IX_ReportAssignment_SourceProjectsId] ON [dbo].[ReportAssignment] ([SourceProjectsId] ASC) INCLUDE () WHERE ;
GO

CREATE NONCLUSTERED INDEX [IX_ReportAssignment_SourceTemplateId] ON [dbo].[ReportAssignment] ([SourceTemplateId] ASC) INCLUDE () WHERE ;
GO

CREATE NONCLUSTERED INDEX [IX_ReportAssignment_TemplateId] ON [dbo].[ReportAssignment] ([TemplateId] ASC) INCLUDE () WHERE ;
GO

CREATE TABLE [dbo].[ReportAssignmentP] (
    [ReportAssignmentPId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [PositionId] int CONSTRAINT [] DEFAULT  NOT NULL,
    [ReportId] int CONSTRAINT [] DEFAULT  NOT NULL,
    CONSTRAINT [PK_ReportAssignmentP] PRIMARY KEY ([ReportAssignmentPId])
);
GO

CREATE NONCLUSTERED INDEX [IX_ReportAssignmentP_PositionId] ON [dbo].[ReportAssignmentP] ([PositionId] ASC) INCLUDE () WHERE ;
GO

CREATE NONCLUSTERED INDEX [IX_ReportAssignmentP_ReportId] ON [dbo].[ReportAssignmentP] ([ReportId] ASC) INCLUDE () WHERE ;
GO

CREATE TABLE [dbo].[ReportAssignmentPr] (
    [ReportAssignmentPrId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [ReportId] int CONSTRAINT [] DEFAULT  NOT NULL,
    [ProjectId] int CONSTRAINT [] DEFAULT  NOT NULL,
    CONSTRAINT [PK_ReportAssignmentPr] PRIMARY KEY ([ReportAssignmentPrId])
);
GO

CREATE NONCLUSTERED INDEX [IX_ReportAssignmentPr_ProjectId] ON [dbo].[ReportAssignmentPr] ([ProjectId] ASC) INCLUDE () WHERE ;
GO

CREATE NONCLUSTERED INDEX [IX_ReportAssignmentPr_ReportId] ON [dbo].[ReportAssignmentPr] ([ReportId] ASC) INCLUDE () WHERE ;
GO

CREATE TABLE [dbo].[Reports] (
    [ReportId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [Name] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Description] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Link] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    CONSTRAINT [PK_Reports] PRIMARY KEY ([ReportId])
);
GO

CREATE TABLE [dbo].[SourceApps] (
    [SourceAppId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [Name] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Description] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Link] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [CategoryId] int CONSTRAINT [] DEFAULT  NULL,
    CONSTRAINT [PK_SourceApps] PRIMARY KEY ([SourceAppId])
);
GO

CREATE TABLE [dbo].[SourceAreas] (
    [SourceAreaId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [Name] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Description] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [CategoryId] int CONSTRAINT [] DEFAULT  NULL,
    CONSTRAINT [PK_SourceAreas] PRIMARY KEY ([SourceAreaId])
);
GO

CREATE TABLE [dbo].[SourceCategories] (
    [SourceCategoryId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [Name] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Description] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Link] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    CONSTRAINT [PK_SourceCategories] PRIMARY KEY ([SourceCategoryId])
);
GO

CREATE TABLE [dbo].[SourceDepartments] (
    [SourceDepartmentId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [Name] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Description] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [CategoryId] int CONSTRAINT [] DEFAULT  NULL,
    CONSTRAINT [PK_SourceDepartments] PRIMARY KEY ([SourceDepartmentId])
);
GO

CREATE TABLE [dbo].[SourceDivisions] (
    [SourceDivisionId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [Name] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Description] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [CategoryId] int CONSTRAINT [] DEFAULT  NULL,
    CONSTRAINT [PK_SourceDivisions] PRIMARY KEY ([SourceDivisionId])
);
GO

CREATE TABLE [dbo].[SourceEmployees] (
    [SourceEmployeeId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [FirstName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [MiddleName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [LastName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [NickName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Alias] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [DisplayName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [PrincipalName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [StreetAddress1] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [StreetAddress2] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [StreetAddress3] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [City] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [State] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Zip] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Email] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [AltEmail] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Phone] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Image] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [HireDate] datetime2(7) CONSTRAINT [] DEFAULT  NULL,
    [TermDate] datetime2(7) CONSTRAINT [] DEFAULT  NULL,
    [JobTitle] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Department] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [CompanyName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Country] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [OfficeLocation] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [MobilePhone] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Mail] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [OtherMails] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    CONSTRAINT [PK_SourceEmployees] PRIMARY KEY ([SourceEmployeeId])
);
GO

CREATE TABLE [dbo].[SourceLocations] (
    [SourceLocationId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [Title] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Description] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [StreetAddress1] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [StreetAddress2] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [City] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [State] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Zip] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [CategoryId] int CONSTRAINT [] DEFAULT  NULL,
    CONSTRAINT [PK_SourceLocations] PRIMARY KEY ([SourceLocationId])
);
GO

CREATE TABLE [dbo].[SourceNetworks] (
    [SourceNetworkId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [Name] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Description] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Link] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [CategoryId] int CONSTRAINT [] DEFAULT  NULL,
    CONSTRAINT [PK_SourceNetworks] PRIMARY KEY ([SourceNetworkId])
);
GO

CREATE TABLE [dbo].[SourcePositions] (
    [SourcePositionId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [Title] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Description] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Company] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Office] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Phone] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Mobile] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [UserId] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [EmployeeId] int CONSTRAINT [] DEFAULT  NULL,
    [AreaId] int CONSTRAINT [] DEFAULT  NULL,
    [DepartmentId] int CONSTRAINT [] DEFAULT  NULL,
    [DivisionId] int CONSTRAINT [] DEFAULT  NULL,
    [LocationId] int CONSTRAINT [] DEFAULT  NULL,
    [TemplateId] int CONSTRAINT [] DEFAULT  NULL,
    [Hierarchy] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [CategoryId] int CONSTRAINT [] DEFAULT  NULL,
    CONSTRAINT [PK_SourcePositions] PRIMARY KEY ([SourcePositionId])
);
GO

CREATE TABLE [dbo].[SourceProjects] (
    [SourceProjectsId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [Name] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Description] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [CategoryId] int CONSTRAINT [] DEFAULT  NULL,
    CONSTRAINT [PK_SourceProjects] PRIMARY KEY ([SourceProjectsId])
);
GO

CREATE TABLE [dbo].[SourceReports] (
    [SourceReportId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [Name] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Description] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Link] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [CategoryId] int CONSTRAINT [] DEFAULT  NULL,
    CONSTRAINT [PK_SourceReports] PRIMARY KEY ([SourceReportId])
);
GO

CREATE TABLE [dbo].[SourceTemplates] (
    [SourceTemplateId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [Name] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Description] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [CategoryId] int CONSTRAINT [] DEFAULT  NULL,
    CONSTRAINT [PK_SourceTemplates] PRIMARY KEY ([SourceTemplateId])
);
GO

CREATE TABLE [dbo].[TemplateAssignmentP] (
    [TemplateAssignmentPId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [PositionId] int CONSTRAINT [] DEFAULT  NOT NULL,
    [TemplateId] int CONSTRAINT [] DEFAULT  NOT NULL,
    CONSTRAINT [PK_TemplateAssignmentP] PRIMARY KEY ([TemplateAssignmentPId])
);
GO

CREATE NONCLUSTERED INDEX [IX_TemplateAssignmentP_PositionId] ON [dbo].[TemplateAssignmentP] ([PositionId] ASC) INCLUDE () WHERE ;
GO

CREATE NONCLUSTERED INDEX [IX_TemplateAssignmentP_TemplateId] ON [dbo].[TemplateAssignmentP] ([TemplateId] ASC) INCLUDE () WHERE ;
GO

CREATE TABLE [dbo].[Templates] (
    [TemplateId] int IDENTITY(1,1) CONSTRAINT [] DEFAULT  NOT NULL,
    [Name] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [Description] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    CONSTRAINT [PK_Templates] PRIMARY KEY ([TemplateId])
);
GO

CREATE TABLE [staging].[Employees] (
    [Source] varchar(200) CONSTRAINT [] DEFAULT  NOT NULL,
    [EmployeeId] int CONSTRAINT [] DEFAULT  NOT NULL,
    [FirstName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [MiddleName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [LastName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NOT NULL,
    [NickName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Alias] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [DisplayName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [PrincipalName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [StreetAddress1] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [StreetAddress2] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [StreetAddress3] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [City] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [State] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Zip] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Email] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [AltEmail] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Phone] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Image] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [HireDate] datetime2(7) CONSTRAINT [] DEFAULT  NULL,
    [TermDate] datetime2(7) CONSTRAINT [] DEFAULT  NULL,
    [JobTitle] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Department] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [CompanyName] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Country] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [OfficeLocation] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [MobilePhone] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [Mail] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL,
    [OtherMails] nvarchar(MAX) CONSTRAINT [] DEFAULT  NULL
);
GO

ALTER TABLE [dbo].[AppAssignment] ADD CONSTRAINT [FK_AppAssignment_Apps_AppId] FOREIGN KEY ([AppId]) REFERENCES [dbo].[Apps] ([AppId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[AppAssignment] ADD CONSTRAINT [FK_AppAssignment_SourceProjects_SourceProjectsId] FOREIGN KEY ([SourceProjectsId]) REFERENCES [dbo].[SourceProjects] ([SourceProjectsId]);
GO

ALTER TABLE [dbo].[AppAssignment] ADD CONSTRAINT [FK_AppAssignment_SourceTemplates_SourceTemplateId] FOREIGN KEY ([SourceTemplateId]) REFERENCES [dbo].[SourceTemplates] ([SourceTemplateId]);
GO

ALTER TABLE [dbo].[AppAssignment] ADD CONSTRAINT [FK_AppAssignment_Templates_TemplateId] FOREIGN KEY ([TemplateId]) REFERENCES [dbo].[Templates] ([TemplateId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[AppAssignmentP] ADD CONSTRAINT [FK_AppAssignmentP_Apps_AppId] FOREIGN KEY ([AppId]) REFERENCES [dbo].[Apps] ([AppId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[AppAssignmentP] ADD CONSTRAINT [FK_AppAssignmentP_Positions_PositionId] FOREIGN KEY ([PositionId]) REFERENCES [dbo].[Positions] ([PositionId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[AppAssignmentPr] ADD CONSTRAINT [FK_AppAssignmentPr_Apps_AppId] FOREIGN KEY ([AppId]) REFERENCES [dbo].[Apps] ([AppId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[AppAssignmentPr] ADD CONSTRAINT [FK_AppAssignmentPr_Projects_ProjectId] FOREIGN KEY ([ProjectId]) REFERENCES [dbo].[Projects] ([ProjectId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[NetworkAssignment] ADD CONSTRAINT [FK_NetworkAssignment_Networks_NetworkId] FOREIGN KEY ([NetworkId]) REFERENCES [dbo].[Networks] ([NetworkId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[NetworkAssignment] ADD CONSTRAINT [FK_NetworkAssignment_Templates_TemplateId] FOREIGN KEY ([TemplateId]) REFERENCES [dbo].[Templates] ([TemplateId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[NetworkAssignmentP] ADD CONSTRAINT [FK_NetworkAssignmentP_Networks_NetworkId] FOREIGN KEY ([NetworkId]) REFERENCES [dbo].[Networks] ([NetworkId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[NetworkAssignmentP] ADD CONSTRAINT [FK_NetworkAssignmentP_Positions_PositionId] FOREIGN KEY ([PositionId]) REFERENCES [dbo].[Positions] ([PositionId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[NetworkAssignmentPr] ADD CONSTRAINT [FK_NetworkAssignmentPr_Networks_NetworkId] FOREIGN KEY ([NetworkId]) REFERENCES [dbo].[Networks] ([NetworkId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[NetworkAssignmentPr] ADD CONSTRAINT [FK_NetworkAssignmentPr_Projects_ProjectId] FOREIGN KEY ([ProjectId]) REFERENCES [dbo].[Projects] ([ProjectId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[ProjectAssignmentP] ADD CONSTRAINT [FK_ProjectAssignmentP_Positions_PositionId] FOREIGN KEY ([PositionId]) REFERENCES [dbo].[Positions] ([PositionId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[ProjectAssignmentP] ADD CONSTRAINT [FK_ProjectAssignmentP_Projects_ProjectId] FOREIGN KEY ([ProjectId]) REFERENCES [dbo].[Projects] ([ProjectId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[ReportAssignment] ADD CONSTRAINT [FK_ReportAssignment_Reports_ReportId] FOREIGN KEY ([ReportId]) REFERENCES [dbo].[Reports] ([ReportId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[ReportAssignment] ADD CONSTRAINT [FK_ReportAssignment_SourceProjects_SourceProjectsId] FOREIGN KEY ([SourceProjectsId]) REFERENCES [dbo].[SourceProjects] ([SourceProjectsId]);
GO

ALTER TABLE [dbo].[ReportAssignment] ADD CONSTRAINT [FK_ReportAssignment_SourceTemplates_SourceTemplateId] FOREIGN KEY ([SourceTemplateId]) REFERENCES [dbo].[SourceTemplates] ([SourceTemplateId]);
GO

ALTER TABLE [dbo].[ReportAssignment] ADD CONSTRAINT [FK_ReportAssignment_Templates_TemplateId] FOREIGN KEY ([TemplateId]) REFERENCES [dbo].[Templates] ([TemplateId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[ReportAssignmentP] ADD CONSTRAINT [FK_ReportAssignmentP_Positions_PositionId] FOREIGN KEY ([PositionId]) REFERENCES [dbo].[Positions] ([PositionId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[ReportAssignmentP] ADD CONSTRAINT [FK_ReportAssignmentP_Reports_ReportId] FOREIGN KEY ([ReportId]) REFERENCES [dbo].[Reports] ([ReportId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[ReportAssignmentPr] ADD CONSTRAINT [FK_ReportAssignmentPr_Projects_ProjectId] FOREIGN KEY ([ProjectId]) REFERENCES [dbo].[Projects] ([ProjectId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[ReportAssignmentPr] ADD CONSTRAINT [FK_ReportAssignmentPr_Reports_ReportId] FOREIGN KEY ([ReportId]) REFERENCES [dbo].[Reports] ([ReportId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[TemplateAssignmentP] ADD CONSTRAINT [FK_TemplateAssignmentP_Positions_PositionId] FOREIGN KEY ([PositionId]) REFERENCES [dbo].[Positions] ([PositionId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[TemplateAssignmentP] ADD CONSTRAINT [FK_TemplateAssignmentP_Templates_TemplateId] FOREIGN KEY ([TemplateId]) REFERENCES [dbo].[Templates] ([TemplateId]) ON DELETE CASCADE;
GO

Create View Glossary
As
	SELECT 'Applications' As Type, [Name] ,[Description] FROM [dbo].[Apps]
	Union All
	SELECT 'Areas' As Type, [Name] ,[Description] FROM [dbo].[Areas]
	Union All
	SELECT 'Departments' As Type, [Name] ,[Description] FROM [dbo].[Departments]
	Union All
	SELECT 'Divisions' As Type, [Name] ,[Description] FROM [dbo].[Divisions]
	Union All
	SELECT 'Locations' As Type, [Title] As Name ,[Description] FROM [dbo].[Locations]
	Union All
	SELECT 'Networks' As Type, [Name] ,[Description] FROM [dbo].[Networks]
	Union All
	SELECT 'Projects' As Type, [Name] ,[Description] FROM [dbo].[Projects]
	Union All
	SELECT 'Reports' As Type, [Name] ,[Description] FROM [dbo].[Reports]
	Union All
	SELECT 'Templates' As Type, [Name] ,[Description] FROM [dbo].[Templates]
GO

-- =============================================
				--      Author:	Ron Nicholson	
				-- Create date: 10-08-2023 
				-- Description: Retrieves all of the AppId's for any children positions under the @StartingPositionId	
				--     Example: GetAllAppChildren @StartingPositionId = 2
				-- =============================================
                CREATE   PROCEDURE [dbo].[GetAllAppChildren] 
                    @StartingPositionId INT 
                    AS
                    BEGIN
                        SET NOCOUNT ON;
                    if @StartingPositionId <= 0
                    Begin
                        Select Distinct AppId As Id From Apps 
                    End
                    Else
                    Begin
                        DECLARE @PositionIds TABLE
                        (
                            PositionId INT
                        );

                        INSERT INTO @PositionIds
                        EXEC	[dbo].[GetAllChildren] @StartingPositionId = @StartingPositionId 

                        Select Distinct AppId As Id From AppAssignmentP Where PositionId In (Select PositionId From @PositionIds) And AppId IS NOT NULL
                    END
                End
GO

-- =============================================
				--      Author:	Ron Nicholson	
				-- Create date: 10-08-2023 
				-- Description: Retrieves all of the AreaId's for any children positions under the @StartingPositionId	
				--     Example: GetAllAreaChildren @StartingPositionId = 2
				-- =============================================
                CREATE   PROCEDURE [dbo].[GetAllAreaChildren] 
                    @StartingPositionId INT 
                AS
                BEGIN
                    SET NOCOUNT ON;
                if @StartingPositionId <= 0
                Begin
                    Select Distinct AreaId As Id From Areas 
                End
                Else
                Begin
                    DECLARE @PositionIds TABLE
                    (
                        PositionId INT
                    );

                    INSERT INTO @PositionIds
                    EXEC	[dbo].[GetAllChildren] @StartingPositionId = @StartingPositionId 

                    Select Distinct AreaId As Id From Positions Where PositionId In (Select PositionId From @PositionIds) And AreaId IS NOT NULL
                END
                End
GO

-- =============================================
				--      Author:	Ron Nicholson	
				-- Create date: 10-08-2023 
				-- Description: Retrieves all of the PositionId's for any children positions under the @StartingPositionId	
				--     Example: EXEC	[dbo].[GetAllChildren] @StartingPositionId = 1, @MaxDepth = 8
				-- =============================================
                CREATE   PROCEDURE [dbo].[GetAllChildren]
                    @StartingPositionId INT
					--@MaxDepth INT = 8
                AS
                BEGIN
                    -- SET NOCOUNT ON added to prevent extra result sets from
                    -- interfering with SELECT statements.
                    SET NOCOUNT ON;

                    --DECLARE @StartingPositionId INT = 2;

                    -- Initial CTE to break down the hierarchies
                    ;WITH SplitHierarchyCTE AS (
                        SELECT PositionId, value AS SplitHierarchy
                        FROM Positions
                        CROSS APPLY STRING_SPLIT(Hierarchy, '/')
                    ),

                    RecursiveCTE AS (
                        -- Base case: Fetch positions whose Hierarchy contains the @StartingPositionId
                        SELECT p.PositionId --, 1 As Depth --, p.AreaId, p.DepartmentId, p.DivisionId, p.LocationId
                        FROM Positions p
                        WHERE CHARINDEX(CONVERT(VARCHAR(10), @StartingPositionId), p.Hierarchy) > 0
                        OR p.PositionId = @StartingPositionId

                        UNION ALL

                        -- Recursive case: get positions whose Hierarchy contains the PositionId found in the previous step
                        SELECT p.PositionId --, rcte.Depth + 1 --, p.AreaId, p.DepartmentId, p.DivisionId, p.LocationId
                        FROM Positions p
                        JOIN RecursiveCTE rcte ON EXISTS (
                            SELECT 1 
                            FROM SplitHierarchyCTE sh
                            WHERE sh.PositionId = p.PositionId 
                            AND sh.SplitHierarchy = CONVERT(VARCHAR(10), rcte.PositionId)
                        )
						--Where rcte.Depth < @MaxDepth
                    )

                    SELECT Distinct PositionId
                        --,Case When AreaId Is NULL Then 0 Else AreaId End As AreaId
                        --,Case When DepartmentId Is Null Then 0 Else DepartmentId End As DepartmentId 
                        --,Case When DivisionId   Is Null Then 0 Else DivisionId End As DivisionId 
                        --,Case When LocationId   Is Null Then 0 Else LocationId End As LocationId  
                    FROM RecursiveCTE

                END
GO

-- =============================================
			--      Author:	Ron Nicholson	
			-- Create date: 10-08-2023 
			-- Description: Retrieves all of the DepartmentId's for any children positions under the @StartingPositionId	
			--     Example: GetAllDepartmentChildren @StartingPositionId = 0
			-- =============================================
            CREATE    PROCEDURE [dbo].[GetAllDepartmentChildren] 
                @StartingPositionId INT 
            AS
            BEGIN
                SET NOCOUNT ON;
                if @StartingPositionId <= 0
                Begin
                    Select Distinct DepartmentId As Id From Departments
                End
                Else
                Begin
                    DECLARE @PositionIds TABLE
                    (
                        PositionId INT
                    );

                    INSERT INTO @PositionIds
                    EXEC	[dbo].[GetAllChildren] @StartingPositionId = @StartingPositionId 

                    Select Distinct DepartmentId As Id From Positions Where PositionId In (Select PositionId From @PositionIds) And DepartmentId IS NOT NULL
                END
            End
GO

-- =============================================
			--      Author:	Ron Nicholson	
			-- Create date: 10-08-2023 
			-- Description: Retrieves all of the DivisionId's for any children positions under the @StartingPositionId	
			--     Example: GetAllDivisionChildren @StartingPositionId = 2
			-- =============================================
            CREATE    PROCEDURE [dbo].[GetAllDivisionChildren] 
                @StartingPositionId INT 
            AS
            BEGIN
                SET NOCOUNT ON;
                if @StartingPositionId <= 0
                Begin
                    Select Distinct DivisionId As Id From Divisions 
                End
                Else
                Begin
                    DECLARE @PositionIds TABLE
                    (
                        PositionId INT
                    );

                    INSERT INTO @PositionIds
                    EXEC	[dbo].[GetAllChildren] @StartingPositionId = @StartingPositionId 

                    Select Distinct DivisionId As Id From Positions Where PositionId In (Select PositionId From @PositionIds) And DivisionId IS NOT NULL
                END
            End
GO

-- =============================================
			--      Author:	Ron Nicholson	
			-- Create date: 10-08-2023 
			-- Description: Retrieves all of the LocationId's for any children positions under the @StartingPositionId	
			--     Example: GetAllLocationChildren @StartingPositionId = 2
			-- =============================================
            CREATE   PROCEDURE [dbo].[GetAllLocationChildren] 
                @StartingPositionId INT 
            AS
            BEGIN
                SET NOCOUNT ON;
                if @StartingPositionId <= 0
                Begin
                    Select Distinct LocationId As Id From Locations
                End
                Else
                Begin
                    DECLARE @PositionIds TABLE
                    (
                        PositionId INT
                    );

                    INSERT INTO @PositionIds
                    EXEC	[dbo].[GetAllChildren] @StartingPositionId = @StartingPositionId 

                    Select Distinct LocationId As Id From Positions Where PositionId In (Select PositionId From @PositionIds) And LocationId IS NOT NULL
                END
            End
GO

-- =============================================
			--      Author:	Ron Nicholson	
			-- Create date: 10-08-2023 
			-- Description: Retrieves all of the NetworkId's for any children positions under the @StartingPositionId	
			--     Example: GetAllNetworkChildren @StartingPositionId = 2
			-- =============================================
            CREATE   PROCEDURE [dbo].[GetAllNetworkChildren] 
                @StartingPositionId INT 
            AS
            BEGIN
                SET NOCOUNT ON;
            if @StartingPositionId <= 0
            Begin
                Select Distinct NetworkId As Id From Networks 
            End
            Else
            Begin
                DECLARE @PositionIds TABLE
                (
                    PositionId INT
                );

                INSERT INTO @PositionIds
                EXEC	[dbo].[GetAllChildren] @StartingPositionId = @StartingPositionId 

                Select Distinct NetworkId As Id From NetworkAssignmentP Where PositionId In (Select PositionId From @PositionIds) And NetworkId IS NOT NULL
            END
            End
GO

-- =============================================
			--      Author:	Ron Nicholson	
			-- Create date: 10-08-2023 
			-- Description: Retrieves all of the PositionId's for any children positions under the @StartingPositionId	
			--     Example: GetAllPositionChildren @StartingPositionId = 2
			-- =============================================
            CREATE   PROCEDURE [dbo].[GetAllPositionChildren] 
                @StartingPositionId INT 
            AS
            BEGIN
                SET NOCOUNT ON;
                if @StartingPositionId = 0
                Begin
                    Select Distinct PositionId As Id From Positions
                End
                Else
                Begin
                    DECLARE @PositionIds TABLE
                    (
                        PositionId INT
                    );

                    INSERT INTO @PositionIds
                    EXEC	[dbo].[GetAllChildren] @StartingPositionId = @StartingPositionId 

                    Select Distinct PositionId As Id From Positions Where PositionId In (Select PositionId From @PositionIds) And PositionId IS NOT NULL
                END
            End
GO

-- =============================================
			--      Author:	Ron Nicholson	
			-- Create date: 10-08-2023 
			-- Description: Retrieves all of the ProjectId's for any children positions under the @StartingPositionId	
			--     Example: GetAllProjectChildren @StartingPositionId = 2
			-- =============================================
            CREATE   PROCEDURE [dbo].[GetAllProjectChildren] 
                @StartingPositionId INT 
            AS
            BEGIN
                SET NOCOUNT ON;
                if @StartingPositionId <= 0
                Begin
                    Select Distinct ProjectId As Id From Projects
                End
                Else
                Begin
                    DECLARE @PositionIds TABLE
                    (
                        PositionId INT
                    );

                    INSERT INTO @PositionIds
                    EXEC	[dbo].[GetAllChildren] @StartingPositionId = @StartingPositionId 

                    Select Distinct ProjectId As Id From ProjectAssignmentP Where PositionId In (Select PositionId From @PositionIds) And ProjectId IS NOT NULL
                END
            End
GO

-- =============================================
			--      Author:	Ron Nicholson	
			-- Create date: 10-08-2023 
			-- Description: Retrieves all of the ReportId's for any children positions under the @StartingPositionId	
			--     Example: GetAllReportChildren @StartingPositionId = 2
			-- =============================================
            CREATE   PROCEDURE [dbo].[GetAllReportChildren] 
                @StartingPositionId INT 
            AS
            BEGIN
                SET NOCOUNT ON;
                if @StartingPositionId <= 0
                Begin
                    Select Distinct ReportId As Id From Reports
                End
                Else
                Begin
                    DECLARE @PositionIds TABLE
                    (
                        PositionId INT
                    );

                    INSERT INTO @PositionIds
                    EXEC	[dbo].[GetAllChildren] @StartingPositionId = @StartingPositionId 

                    Select Distinct ReportId As Id From ReportAssignmentP Where PositionId In (Select PositionId From @PositionIds) And ReportId IS NOT NULL
                End
            END
GO

-- =============================================
			--      Author:	Ron Nicholson	
			-- Create date: 10-08-2023 
			-- Description: Retrieves all of the TemplateId's for any children positions under the @StartingPositionId	
			--     Example: GetAllTemplateChildren @StartingPositionId = 2
			-- =============================================
            CREATE   PROCEDURE [dbo].[GetAllTemplateChildren] 
                @StartingPositionId INT 
            AS
            BEGIN
                SET NOCOUNT ON;
                if @StartingPositionId <= 0
                Begin
                    Select Distinct TemplateId As Id From Templates
                End
                Else
                Begin
                    DECLARE @PositionIds TABLE
                    (
                        PositionId INT
                    );

                    INSERT INTO @PositionIds
                    EXEC	[dbo].[GetAllChildren] @StartingPositionId = @StartingPositionId 

                    Select Distinct TemplateId As Id From TemplateAssignmentP Where PositionId In (Select PositionId From @PositionIds) And TemplateId IS NOT NULL
                END
            End
GO

CREATE PROCEDURE [dbo].[ResetApps]
                AS
                BEGIN
                    SET NOCOUNT ON;
                    DELETE FROM Apps
                    DBCC CHECKIDENT ('Apps', RESEED, 0);
                END
GO

CREATE PROCEDURE [dbo].[ResetAreas]
                AS
                BEGIN
                    SET NOCOUNT ON;
                    DELETE FROM Areas 
                    DBCC CHECKIDENT ('Areas', RESEED, 0);
                END
GO

CREATE PROCEDURE ResetDatabase
            AS
            BEGIN
                -- SET NOCOUNT ON added to prevent extra result sets from
                -- interfering with SELECT statements.
                SET NOCOUNT ON;

                Exec ResetApps
                Exec ResetAreas
                Exec ResetDepartments
                Exec ResetDivisions
                Exec ResetEmployees
                Exec ResetLocations
                Exec ResetNetworks
                Exec ResetPostions
                Exec ResetProjects
                Exec ResetReports
                Exec ResetTemplates

            END
GO

CREATE PROCEDURE [dbo].[ResetDepartment]
                AS
                BEGIN
                    SET NOCOUNT ON;
                    DELETE FROM Departments 
                    DBCC CHECKIDENT ('Departments', RESEED, 0);
                END
GO

CREATE PROCEDURE [dbo].[ResetDivision]
                AS
                BEGIN
                    SET NOCOUNT ON;
                    DELETE FROM Divisions 
                    DBCC CHECKIDENT ('Divisions', RESEED, 0);
                END
GO

CREATE PROCEDURE [dbo].[ResetEmployees]
                AS
                BEGIN
                    SET NOCOUNT ON;
                    DELETE FROM Employees 
                    DBCC CHECKIDENT ('Employees', RESEED, 0);
                END
GO

CREATE PROCEDURE [dbo].[ResetLocations]
                AS
                BEGIN
                    SET NOCOUNT ON;
                    DELETE FROM Locations 
                    DBCC CHECKIDENT ('Locations', RESEED, 0);
                END
GO

CREATE PROCEDURE [dbo].[ResetNetworks]
                AS
                BEGIN
                    SET NOCOUNT ON;
                    DELETE FROM Networks
                    DBCC CHECKIDENT ('Networks', RESEED, 0);
                END
GO

CREATE PROCEDURE [dbo].[ResetPosition]
                AS
                BEGIN
                    SET NOCOUNT ON;
                    DELETE FROM Positions 
                    DBCC CHECKIDENT ('Positions', RESEED, 0);
                END
GO

CREATE PROCEDURE [dbo].[ResetProjects]
                AS
                BEGIN
                    SET NOCOUNT ON;
                    DELETE FROM Projects
                    DBCC CHECKIDENT ('Projects', RESEED, 0);
                END
GO

CREATE PROCEDURE [dbo].[ResetReports]
                AS
                BEGIN
                    SET NOCOUNT ON;
                    DELETE FROM Reports
                    DBCC CHECKIDENT ('Reports', RESEED, 0);
                END
GO

CREATE PROCEDURE [dbo].[ResetTemplates]
                AS
                BEGIN
                    SET NOCOUNT ON;
                    DELETE FROM Templates
                    DBCC CHECKIDENT ('Templates', RESEED, 0);
                END
GO

CREATE PROCEDURE [dbo].[SyncApp]
                AS
                BEGIN
                    SET NOCOUNT ON;
                    --DELETE FROM Apps 
                    --DBCC CHECKIDENT ('Apps', RESEED, 0);
					if NOT Exists (Select * From Apps)
                    Begin
					Set Identity_Insert Apps ON
                    INSERT INTO [dbo].[Apps]
                               ([AppId]
                               ,[Name]
                               ,[Description]
                               ,[Link])
                            SELECT
                                [SourceAppId]
                               ,[Name]
                               ,[Description]
                               ,[Link]
                            FROM [dbo].[SourceApps]
                    Set Identity_Insert Apps OFF
					End
                END
GO

CREATE PROCEDURE [dbo].[SyncArea]
                AS
                BEGIN
                    SET NOCOUNT ON;
                    --DELETE FROM Areas 
                    --DBCC CHECKIDENT ('Areas', RESEED, 0);
					if NOT Exists (Select * From Areas)
                    Begin
					Set Identity_Insert Areas ON
                    INSERT INTO [dbo].[Areas]
                               ([AreaId]
                               ,[Name]
                               ,[Description])
                            SELECT
                                [SourceAreaId]
                               ,[Name]
                               ,[Description]
                            FROM [dbo].[SourceAreas]
                    Set Identity_Insert Areas OFF
					End
                END
GO

CREATE PROCEDURE [dbo].[SyncDepartment]
                AS
                BEGIN
                    SET NOCOUNT ON;
                    --DELETE FROM Departments 
                    --DBCC CHECKIDENT ('Departments', RESEED, 0);
					if NOT Exists (Select * From Departments)
                    Begin
					Set Identity_Insert Departments ON
                    INSERT INTO [dbo].[Departments]
                               ([DepartmentId]
                               ,[Name]
                               ,[Description])
                            SELECT
                                [SourceDepartmentId]
                               ,[Name]
                               ,[Description]
                            FROM [dbo].[SourceDepartments]
                    Set Identity_Insert Departments OFF
					End
                END
GO

CREATE PROCEDURE [dbo].[SyncDivision]
                AS
                BEGIN
                    SET NOCOUNT ON;
                    --DELETE FROM Divisions 
                    --DBCC CHECKIDENT ('Divisions', RESEED, 0);
					if NOT Exists (Select * From Divisions)
                    Begin
					Set Identity_Insert Divisions ON
                    INSERT INTO [dbo].[Divisions]
                               ([DivisionId]
                               ,[Name]
                               ,[Description])
                            SELECT
                                [SourceDivisionId]
                               ,[Name]
                               ,[Description]
                            FROM [dbo].[SourceDivisions]
                    Set Identity_Insert Divisions OFF
					End
                END
GO

CREATE PROCEDURE [dbo].[SyncEmployees]
                AS
                BEGIN
                    SET NOCOUNT ON;
                    --DELETE FROM Employees 
                    --DBCC CHECKIDENT ('Employees', RESEED, 0);
					if NOT Exists (Select * From Employees )
                    Begin
					Set Identity_Insert Employees  ON
                    INSERT INTO [dbo].[Employees]
                               ( [EmployeeId]    
                                ,[FirstName]     
                                ,[MiddleName]    
                                ,[LastName]      
                                ,[NickName]      
                                ,[PrincipalName] 
                                ,[StreetAddress1]
                                ,[StreetAddress2]
                                ,[StreetAddress3]
                                ,[City]          
                                ,[State]         
                                ,[Zip]           
                                ,[Email]         
                                ,[AltEmail]      
                                ,[Phone]         
                                ,[HireDate]      
                                ,[TermDate]      
                                ,[Image]         
                                ,[Alias]         
                                ,[CompanyName]   
                                ,[Country]       
                                ,[Department]    
                                ,[DisplayName]   
                                ,[JobTitle]      
                                ,[Mail]          
                                ,[MobilePhone]   
                                ,[OfficeLocation]
                                ,[OtherMails])
                            SELECT
                                 [SourceEmployeeId]
                                ,[FirstName]     
                                ,[MiddleName]    
                                ,[LastName]      
                                ,[NickName]      
                                ,[PrincipalName] 
                                ,[StreetAddress1]
                                ,[StreetAddress2]
                                ,[StreetAddress3]
                                ,[City]          
                                ,[State]         
                                ,[Zip]           
                                ,[Email]         
                                ,[AltEmail]      
                                ,[Phone]         
                                ,[HireDate]      
                                ,[TermDate]      
                                ,[Image]         
                                ,[Alias]         
                                ,[CompanyName]   
                                ,[Country]       
                                ,[Department]    
                                ,[DisplayName]   
                                ,[JobTitle]      
                                ,[Mail]          
                                ,[MobilePhone]   
                                ,[OfficeLocation]
                                ,[OtherMails]
                            FROM [dbo].[SourceEmployees]
                    Set Identity_Insert Employees OFF
					End
                END
GO

CREATE PROCEDURE [dbo].[SyncLocation]
                AS
                BEGIN
                    SET NOCOUNT ON;
                    --DELETE FROM Locations 
                    --DBCC CHECKIDENT ('Locations', RESEED, 0);
					if NOT Exists (Select * From Locations)
                    Begin
					Set Identity_Insert Locations ON
                    INSERT INTO [dbo].[Locations]
                               ([LocationId]
                               ,[Title]
                               ,[Description]
                               ,[StreetAddress1]
                               ,[StreetAddress2]
                               ,[City]
                               ,[State]
                               ,[Zip])
                            SELECT
                                [SourceLocationId]
                               ,[Title]
                               ,[Description]
                               ,[StreetAddress1]
                               ,[StreetAddress2]
                               ,[City]
                               ,[State]
                               ,[Zip]
                            FROM [dbo].[SourceLocations]
                    Set Identity_Insert Locations OFF
					End
                END
GO

CREATE PROCEDURE [dbo].[SyncNetwork]
                AS
                BEGIN
                    SET NOCOUNT ON;
                    --DELETE FROM Networks 
                    --DBCC CHECKIDENT ('Networks', RESEED, 0);
					if NOT Exists (Select * From Networks)
                    Begin
					Set Identity_Insert Networks ON
                    INSERT INTO [dbo].[Networks]
                               ([NetworkId]
                               ,[Name]
                               ,[Description]
                               ,[Link])
                            SELECT
                                [SourceNetworkId]
                               ,[Name]
                               ,[Description]
                               ,[Link]
                            FROM [dbo].[SourceNetworks]
                    Set Identity_Insert Networks OFF
					End
                END
GO

CREATE PROCEDURE [dbo].[SyncPositions]
                AS
                BEGIN
                    SET NOCOUNT ON;
                    --DELETE FROM Positions
                    --DBCC CHECKIDENT ('Positions', RESEED, 0);
					if NOT Exists (Select * From Positions)
                    Begin
					Set Identity_Insert Positions ON
                    INSERT INTO [dbo].[Positions]
                               ([PositionId]
                               ,[Title]
                               ,[Description]
                               ,[Company]
                               ,[Office]
                               ,[Phone]
                               ,[Mobile]
                               ,[DepartmentId]
                               ,[DivisionId]
                               ,[EmployeeId]
                               ,[UserId]
                               ,[AreaId]
                               ,[LocationId]
                               --,[TemplateId]
                               ,[Hierarchy])
                            SELECT
                                [SourcePositionId]
                               ,[Title]
                               ,[Description]
                               ,[Company]
                               ,[Office]
                               ,[Phone]
                               ,[Mobile]
                               ,[DepartmentId]
                               ,[DivisionId]
                               ,[EmployeeId]
                               ,[UserId]
                               ,[AreaId]
                               ,[LocationId]
                               --,[TemplateId]
                               ,[Hierarchy]
                            FROM [dbo].[SourcePositions]
                    Set Identity_Insert Positions OFF
					End
                END
GO

CREATE PROCEDURE [dbo].[SyncProjects]
                AS
                BEGIN
                    SET NOCOUNT ON;
                    --DELETE FROM Projects 
                    --DBCC CHECKIDENT ('Projects', RESEED, 0);
					if NOT Exists (Select * From Projects)
                    Begin
					Set Identity_Insert Projects ON
                    INSERT INTO [dbo].[Projects]
                               ([ProjectId]
                               ,[Name]
                               ,[Description])
                            SELECT
                                [SourceProjectsId]
                               ,[Name]
                               ,[Description]
                            FROM [dbo].[SourceProjects]
                    Set Identity_Insert Projects OFF
					End
                END
GO

CREATE PROCEDURE [dbo].[SyncReport]
                AS
                BEGIN
                    SET NOCOUNT ON;
                    --DELETE FROM Reports 
                    --DBCC CHECKIDENT ('Reports', RESEED, 0);
					if NOT Exists (Select * From Reports)
                    Begin
					Set Identity_Insert Reports ON
                    INSERT INTO [dbo].[Reports]
                               ([ReportId]
                               ,[Name]
                               ,[Description]
                               ,[Link])
                            SELECT
                                [SourceReportId]
                               ,[Name]
                               ,[Description]
                               ,[Link]
                            FROM [dbo].[SourceReports]
                    Set Identity_Insert Reports OFF
					End
                END
GO

CREATE PROCEDURE [dbo].[SyncTemplate]
                AS
                BEGIN
                    SET NOCOUNT ON;
                    --DELETE FROM Templates 
                    --DBCC CHECKIDENT ('Templates', RESEED, 0);
					if NOT Exists (Select * From Templates)
                    Begin
					Set Identity_Insert Templates ON
                    INSERT INTO [dbo].[Templates]
                               ([TemplateId]
                               ,[Name]
                               ,[Description])
                            SELECT
                                [SourceTemplateId]
                               ,[Name]
                               ,[Description]
                            FROM [dbo].[SourceTemplates]
                    Set Identity_Insert Templates OFF
					End
                END
GO

