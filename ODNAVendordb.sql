-- Export generated 2026-05-04T16:08:14
-- Source: sqlserver-odna-eastus-dev-01.database.windows.net / ODNAVendor
SET NOCOUNT ON;
GO

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = N'db_accessadmin') EXEC(N'CREATE SCHEMA [db_accessadmin]');
GO

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = N'db_backupoperator') EXEC(N'CREATE SCHEMA [db_backupoperator]');
GO

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = N'db_datareader') EXEC(N'CREATE SCHEMA [db_datareader]');
GO

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = N'db_datawriter') EXEC(N'CREATE SCHEMA [db_datawriter]');
GO

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = N'db_ddladmin') EXEC(N'CREATE SCHEMA [db_ddladmin]');
GO

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = N'db_denydatareader') EXEC(N'CREATE SCHEMA [db_denydatareader]');
GO

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = N'db_denydatawriter') EXEC(N'CREATE SCHEMA [db_denydatawriter]');
GO

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = N'db_owner') EXEC(N'CREATE SCHEMA [db_owner]');
GO

IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = N'db_securityadmin') EXEC(N'CREATE SCHEMA [db_securityadmin]');
GO

CREATE TABLE [dbo].[__EFMigrationsHistory] (
    [MigrationId] nvarchar(150) NOT NULL,
    [ProductVersion] nvarchar(32) NOT NULL,
    CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY ([MigrationId])
);
GO

CREATE TABLE [dbo].[ApiKeys] (
    [ApiKeyId] int IDENTITY(1,1) NOT NULL,
    [TenantId] int NOT NULL,
    [ApiKeyHash] nvarchar(500) NOT NULL,
    [Description] nvarchar(100) NOT NULL,
    [IsActive] bit NOT NULL,
    [CreatedDate] datetime2(7) NOT NULL,
    [ExpiryDate] datetime2(7) NULL,
    [LastUsedDate] datetime2(7) NULL,
    CONSTRAINT [PK_ApiKeys] PRIMARY KEY ([ApiKeyId])
);
GO

CREATE NONCLUSTERED INDEX [IX_ApiKeys_TenantId] ON [dbo].[ApiKeys] ([TenantId] ASC);
GO

CREATE TABLE [dbo].[PositionUsageItems] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [SnapshotId] int NOT NULL,
    [TenantId] int NOT NULL,
    [RegistrationCode] nvarchar(50) NOT NULL,
    [PositionId] int NOT NULL,
    [PositionName] nvarchar(200) NOT NULL,
    [Active] bit NOT NULL,
    [StartDate] datetime2(7) NULL,
    [EndDate] datetime2(7) NULL,
    CONSTRAINT [PK_PositionUsageItems] PRIMARY KEY ([Id])
);
GO

CREATE UNIQUE NONCLUSTERED INDEX [IX_PositionUsageItems_SnapshotId_RegistrationCode] ON [dbo].[PositionUsageItems] ([SnapshotId] ASC, [RegistrationCode] ASC);
GO

CREATE TABLE [dbo].[PositionUsages] (
    [SnapshotId] int IDENTITY(1,1) NOT NULL,
    [TenantId] int NOT NULL,
    [RegistrationCode] nvarchar(50) NOT NULL,
    [ApiKeyId] int NOT NULL,
    [SnapshotDate] datetime2(7) NOT NULL,
    [IdempotencyKey] nvarchar(100) NOT NULL,
    [PayloadHash] nvarchar(64) NOT NULL,
    [PositionsCount] int NOT NULL,
    [SchemaVersion] int NOT NULL,
    [ReceivedAt] datetime2(7) NOT NULL,
    CONSTRAINT [PK_PositionUsages] PRIMARY KEY ([SnapshotId])
);
GO

CREATE NONCLUSTERED INDEX [IX_PositionUsages_ApiKeyId] ON [dbo].[PositionUsages] ([ApiKeyId] ASC);
GO

CREATE UNIQUE NONCLUSTERED INDEX [IX_PositionUsages_IdempotencyKey] ON [dbo].[PositionUsages] ([IdempotencyKey] ASC);
GO

CREATE UNIQUE NONCLUSTERED INDEX [IX_PositionUsages_TenantId_SnapshotDate] ON [dbo].[PositionUsages] ([TenantId] ASC, [SnapshotDate] ASC);
GO

CREATE TABLE [dbo].[Tenants] (
    [TenantId] int IDENTITY(1,1) NOT NULL,
    [TenantGuid] nvarchar(50) NOT NULL,
    [TenantName] nvarchar(100) NOT NULL,
    [RegistrationCode] nvarchar(50) NOT NULL,
    [Status] nvarchar(20) NOT NULL,
    [CreatedDate] datetime2(7) NOT NULL,
    [ModifiedDate] datetime2(7) NULL,
    CONSTRAINT [PK_Tenants] PRIMARY KEY ([TenantId])
);
GO

CREATE UNIQUE NONCLUSTERED INDEX [IX_Tenants_RegistrationCode] ON [dbo].[Tenants] ([RegistrationCode] ASC);
GO

CREATE UNIQUE NONCLUSTERED INDEX [IX_Tenants_TenantGuid] ON [dbo].[Tenants] ([TenantGuid] ASC);
GO

INSERT INTO [dbo].[__EFMigrationsHistory] ([MigrationId], [ProductVersion]) VALUES (N'20251010145148_VendorSchema_Initial', N'8.0.11');

SET IDENTITY_INSERT [dbo].[ApiKeys] ON;
GO
INSERT INTO [dbo].[ApiKeys] ([ApiKeyId], [TenantId], [ApiKeyHash], [Description], [IsActive], [CreatedDate], [ExpiryDate], [LastUsedDate]) VALUES (3, 1, N'JSyRlWxfCFf19yKie6Ae/35P/QFHwe47RsxoHDXIB6U=', N'Seeded for ClientAgent (UTF8-SHA256-Base64)', 1, '2025-11-04T03:26:29.2516577', NULL, '2025-11-04T03:27:45.9052229');
GO
SET IDENTITY_INSERT [dbo].[ApiKeys] OFF;
GO

SET IDENTITY_INSERT [dbo].[PositionUsageItems] ON;
GO
INSERT INTO [dbo].[PositionUsageItems] ([Id], [SnapshotId], [TenantId], [RegistrationCode], [PositionId], [PositionName], [Active], [StartDate], [EndDate]) VALUES (1, 1, 1, N'0', 1, N'Analyst', 1, '2025-01-01T00:00:00.0000000', '2025-12-31T00:00:00.0000000');
GO
SET IDENTITY_INSERT [dbo].[PositionUsageItems] OFF;
GO

SET IDENTITY_INSERT [dbo].[PositionUsages] ON;
GO
INSERT INTO [dbo].[PositionUsages] ([SnapshotId], [TenantId], [RegistrationCode], [ApiKeyId], [SnapshotDate], [IdempotencyKey], [PayloadHash], [PositionsCount], [SchemaVersion], [ReceivedAt]) VALUES (1, 1, N'REG-E2655E6EF782', 3, '2025-11-03T00:00:00.0000000', N'usage:a659b027-67ed-41d5-bb42-0142780d8b9e:2025-11-03', N'4B61C18866CA50C028779132FB6570E5844C910BBB46862DDC8C0D77298D6EAB', 1, 1, '2025-11-04T03:27:46.7488379');
GO
SET IDENTITY_INSERT [dbo].[PositionUsages] OFF;
GO

SET IDENTITY_INSERT [dbo].[Tenants] ON;
GO
INSERT INTO [dbo].[Tenants] ([TenantId], [TenantGuid], [TenantName], [RegistrationCode], [Status], [CreatedDate], [ModifiedDate]) VALUES (1, N'a659b027-67ed-41d5-bb42-0142780d8b9e', N'Default Customer', N'REG-E2655E6EF782', N'Active', '2025-11-04T03:11:59.3361105', '2025-11-04T03:26:29.2360324');
GO
SET IDENTITY_INSERT [dbo].[Tenants] OFF;
GO

ALTER TABLE [dbo].[ApiKeys] ADD CONSTRAINT [FK_ApiKeys_Tenants_TenantId] FOREIGN KEY ([TenantId]) REFERENCES [dbo].[Tenants] ([TenantId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[PositionUsageItems] ADD CONSTRAINT [FK_PositionUsageItems_PositionUsages_SnapshotId] FOREIGN KEY ([SnapshotId]) REFERENCES [dbo].[PositionUsages] ([SnapshotId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[PositionUsages] ADD CONSTRAINT [FK_PositionUsages_ApiKeys_ApiKeyId] FOREIGN KEY ([ApiKeyId]) REFERENCES [dbo].[ApiKeys] ([ApiKeyId]) ON DELETE CASCADE;
GO

ALTER TABLE [dbo].[PositionUsages] ADD CONSTRAINT [FK_PositionUsages_Tenants_TenantId] FOREIGN KEY ([TenantId]) REFERENCES [dbo].[Tenants] ([TenantId]);
GO

