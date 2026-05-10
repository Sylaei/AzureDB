# Azure SQL Script Export

`Export-AzureSqlDatabase.ps1` connects to an Azure SQL Database and scripts:

- schema only
- data only
- schema and data

The output is a `.sql` file intended to be run against another Azure SQL Database.

## Requirements

- PowerShell 7+

No SMO or SSMS dependency is required.

## Current Schema Scope

The script currently exports user tables plus the most important table-level schema objects:

- columns
- identity properties
- defaults
- primary keys
- unique constraints
- check constraints
- non-constraint indexes
- foreign keys
- views
- stored procedures

It does not currently script functions, triggers, users, permissions, or other server/database-level objects.

## Examples

Schema and data:

```powershell
.\Export-AzureSqlDatabase.ps1 `
  -ServerName "myserver.database.windows.net" `
  -DatabaseName "SourceDb" `
  -Username "my_login" `
  -Password "my_password" `
  -Mode SchemaAndData
```

This writes `.\SourceDb.sql` by default.

Schema only:

```powershell
.\Export-AzureSqlDatabase.ps1 `
  -ServerName "myserver.database.windows.net" `
  -DatabaseName "SourceDb" `
  -Username "my_login" `
  -Password "my_password" `
  -Mode SchemaOnly
```

Data only:

```powershell
.\Export-AzureSqlDatabase.ps1 `
  -ServerName "myserver.database.windows.net" `
  -DatabaseName "SourceDb" `
  -Username "my_login" `
  -Password "my_password" `
  -Mode DataOnly
```

Exclude large tables:

```powershell
.\Export-AzureSqlDatabase.ps1 `
  -ServerName "myserver.database.windows.net" `
  -DatabaseName "SourceDb" `
  -Username "my_login" `
  -Password "my_password" `
  -OutputFile ".\out\SourceDb_NoAudit.sql" `
  -Mode SchemaAndData `
  -ExcludeTables "dbo.AuditLog","dbo.EventLog"
```

## Notes

- The target database should already exist.
- For large databases, the output file can become very large and export can take a while.
- Azure-specific security objects and some environment-specific settings are intentionally not included.
- If you use `-Schemas` or `-ExcludeTables`, the filtering is applied to table exports. Full-database scripting is the default path.
- `rowversion` / `timestamp` columns are created in schema output but skipped in data inserts because SQL Server does not allow explicit inserts into them.
- The data exporter is optimized for standard scalar SQL types. If your schema uses more specialized types such as `geography`, `geometry`, or `hierarchyid`, the script may need another pass.
- Views and procedures are scripted from their current T-SQL definitions in `sys.sql_modules`.
- If a view or procedure depends on a function that is not present in the target database, creation will fail until that dependency is added.
