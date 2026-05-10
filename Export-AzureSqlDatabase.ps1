param(
    [Parameter(Mandatory = $true)]
    [string]$ServerName,

    [Parameter(Mandatory = $true)]
    [string]$DatabaseName,

    [Parameter(Mandatory = $true)]
    [string]$Username,

    [Parameter(Mandatory = $true)]
    [string]$Password,

    [string]$OutputFile,

    [ValidateSet('SchemaOnly', 'DataOnly', 'SchemaAndData')]
    [string]$Mode = 'SchemaAndData',

    [string[]]$Schemas,

    [string[]]$ExcludeTables,

    [switch]$IncludeDropStatements
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if ($PSVersionTable.PSVersion.Major -lt 7) {
    throw "This version of the script targets PowerShell 7+."
}

function New-SqlConnection {
    $builder = New-Object System.Data.SqlClient.SqlConnectionStringBuilder
    $builder['Data Source'] = $ServerName
    $builder['Initial Catalog'] = $DatabaseName
    $builder['User ID'] = $Username
    $builder['Password'] = $Password
    $builder['Encrypt'] = $true
    $builder['TrustServerCertificate'] = $false
    $builder['Connect Timeout'] = 120
    $builder['Application Name'] = 'AzureDbExportScript'

    $lastError = $null
    for ($attempt = 1; $attempt -le 3; $attempt++) {
        $connection = New-Object System.Data.SqlClient.SqlConnection $builder.ConnectionString

        try {
            $connection.Open()
            return $connection
        }
        catch {
            $lastError = $_
            $connection.Dispose()

            if ($attempt -lt 3) {
                Start-Sleep -Seconds (5 * $attempt)
            }
        }
    }

    throw "Unable to connect to $ServerName / $DatabaseName after 3 attempts. Last error: $($lastError.Exception.Message)"
}

function Invoke-Query {
    param(
        [System.Data.SqlClient.SqlConnection]$Connection,
        [string]$Sql
    )

    $command = $Connection.CreateCommand()
    $command.CommandText = $Sql
    $command.CommandTimeout = 0

    $adapter = New-Object System.Data.SqlClient.SqlDataAdapter $command
    $table = New-Object System.Data.DataTable
    [void]$adapter.Fill($table)
    return (, $table)
}

function Invoke-Reader {
    param(
        [System.Data.SqlClient.SqlConnection]$Connection,
        [string]$Sql
    )

    $command = $Connection.CreateCommand()
    $command.CommandText = $Sql
    $command.CommandTimeout = 0
    return (, $command.ExecuteReader())
}

function Quote-SqlName {
    param([string]$Name)
    return '[' + $Name.Replace(']', ']]') + ']'
}

function Quote-SqlString {
    param([string]$Value)
    return $Value.Replace("'", "''")
}

function Test-HasSqlValue {
    param($Value)

    return $null -ne $Value -and $Value -isnot [System.DBNull] -and [string]::IsNullOrWhiteSpace([string]$Value) -eq $false
}

function Get-ByteArrayHexLiteral {
    param([byte[]]$Bytes)

    $hex = [System.BitConverter]::ToString($Bytes).Replace('-', '')
    return "0x$hex"
}

function Get-TypeDeclaration {
    param($Column)

    if ($Column.is_computed -eq 1) {
        return $null
    }

    $typeName = $Column.type_name
    $maxLength = [int]$Column.max_length
    $precision = [int]$Column.precision
    $scale = [int]$Column.scale

    switch ($typeName) {
        { $_ -in @('varchar', 'char', 'varbinary', 'binary') } {
            if ($maxLength -eq -1) {
                return "$typeName(MAX)"
            }

            return "$typeName($maxLength)"
        }
        { $_ -in @('nvarchar', 'nchar') } {
            if ($maxLength -eq -1) {
                return "$typeName(MAX)"
            }

            return "$typeName($($maxLength / 2))"
        }
        { $_ -in @('decimal', 'numeric') } {
            return "$typeName($precision,$scale)"
        }
        { $_ -in @('datetime2', 'datetimeoffset', 'time') } {
            return "$typeName($scale)"
        }
        default {
            return $typeName
        }
    }
}

function Format-SqlLiteral {
    param(
        $Value,
        [string]$TypeName
    )

    if ($null -eq $Value -or $Value -is [System.DBNull]) {
        return 'NULL'
    }

    switch ($TypeName) {
        'bit' {
            return $(if ([bool]$Value) { '1' } else { '0' })
        }
        { $_ -in @('tinyint', 'smallint', 'int', 'bigint') } {
            return [string]$Value
        }
        { $_ -in @('decimal', 'numeric', 'money', 'smallmoney') } {
            return ([System.Convert]::ToDecimal($Value)).ToString([System.Globalization.CultureInfo]::InvariantCulture)
        }
        { $_ -in @('float', 'real') } {
            return ([System.Convert]::ToDouble($Value)).ToString('R', [System.Globalization.CultureInfo]::InvariantCulture)
        }
        { $_ -in @('date') } {
            return "'" + ([datetime]$Value).ToString('yyyy-MM-dd', [System.Globalization.CultureInfo]::InvariantCulture) + "'"
        }
        { $_ -in @('datetime', 'smalldatetime') } {
            return "'" + ([datetime]$Value).ToString('yyyy-MM-ddTHH:mm:ss.fff', [System.Globalization.CultureInfo]::InvariantCulture) + "'"
        }
        'datetime2' {
            return "'" + ([datetime]$Value).ToString('yyyy-MM-ddTHH:mm:ss.fffffff', [System.Globalization.CultureInfo]::InvariantCulture) + "'"
        }
        'datetimeoffset' {
            if ($Value -is [datetimeoffset]) {
                return "'" + $Value.ToString('o', [System.Globalization.CultureInfo]::InvariantCulture) + "'"
            }

            return "'" + ([datetimeoffset]$Value).ToString('o', [System.Globalization.CultureInfo]::InvariantCulture) + "'"
        }
        'time' {
            if ($Value -is [timespan]) {
                return "'" + $Value.ToString("c", [System.Globalization.CultureInfo]::InvariantCulture) + "'"
            }

            return "'" + ([timespan]$Value).ToString("c", [System.Globalization.CultureInfo]::InvariantCulture) + "'"
        }
        'uniqueidentifier' {
            return "'" + [string]$Value + "'"
        }
        { $_ -in @('binary', 'varbinary', 'image', 'rowversion', 'timestamp') } {
            return Get-ByteArrayHexLiteral -Bytes ([byte[]]$Value)
        }
        { $_ -in @('varchar', 'char', 'text') } {
            return "'" + (Quote-SqlString ([string]$Value)) + "'"
        }
        { $_ -in @('nvarchar', 'nchar', 'ntext', 'xml') } {
            return "N'" + (Quote-SqlString ([string]$Value)) + "'"
        }
        default {
            if ($Value -is [byte[]]) {
                return Get-ByteArrayHexLiteral -Bytes $Value
            }

            if ($Value -is [string]) {
                return "N'" + (Quote-SqlString $Value) + "'"
            }

            return "N'" + (Quote-SqlString ([string]$Value)) + "'"
        }
    }
}

function Get-TableFilterClause {
    $filters = @(
        "t.is_ms_shipped = 0"
    )

    if ($Schemas -and $Schemas.Count -gt 0) {
        $schemaList = $Schemas | ForEach-Object { "'" + (Quote-SqlString $_) + "'" }
        $filters += "s.name IN ($($schemaList -join ', '))"
    }

    if ($ExcludeTables -and $ExcludeTables.Count -gt 0) {
        $exactNames = @()
        $twoPartNames = @()

        foreach ($item in $ExcludeTables) {
            if ($item -like '*.*') {
                $twoPartNames += "'" + (Quote-SqlString $item) + "'"
            }
            else {
                $exactNames += "'" + (Quote-SqlString $item) + "'"
            }
        }

        if ($exactNames.Count -gt 0) {
            $filters += "t.name NOT IN ($($exactNames -join ', '))"
        }

        if ($twoPartNames.Count -gt 0) {
            $filters += "(s.name + '.' + t.name) NOT IN ($($twoPartNames -join ', '))"
        }
    }

    return ($filters -join " AND ")
}

function Get-UserTables {
    param([System.Data.SqlClient.SqlConnection]$Connection)

    $sql = @"
SELECT
    t.object_id,
    s.name AS schema_name,
    t.name AS table_name
FROM sys.tables t
INNER JOIN sys.schemas s ON s.schema_id = t.schema_id
WHERE $(Get-TableFilterClause)
ORDER BY s.name, t.name;
"@

    return Invoke-Query -Connection $Connection -Sql $sql
}

function Get-UserSchemas {
    param([System.Data.SqlClient.SqlConnection]$Connection)

    $filters = @(
        "s.name NOT IN ('dbo', 'guest', 'sys', 'INFORMATION_SCHEMA')"
    )

    if ($Schemas -and $Schemas.Count -gt 0) {
        $schemaList = $Schemas | ForEach-Object { "'" + (Quote-SqlString $_) + "'" }
        $filters += "s.name IN ($($schemaList -join ', '))"
    }

    $sql = @"
SELECT s.name AS schema_name
FROM sys.schemas s
WHERE $($filters -join ' AND ')
ORDER BY s.name;
"@

    return Invoke-Query -Connection $Connection -Sql $sql
}

function Get-ColumnMetadata {
    param(
        [System.Data.SqlClient.SqlConnection]$Connection,
        [int]$ObjectId
    )

    $sql = @"
SELECT
    c.column_id,
    c.name AS column_name,
    ty.name AS type_name,
    c.max_length,
    c.precision,
    c.scale,
    c.is_nullable,
    c.is_identity,
    c.is_computed,
    ic.seed_value,
    ic.increment_value,
    dc.name AS default_name,
    dc.definition AS default_definition,
    cc.definition AS computed_definition
FROM sys.columns c
INNER JOIN sys.types ty
    ON ty.user_type_id = c.user_type_id
LEFT JOIN sys.identity_columns ic
    ON ic.object_id = c.object_id
    AND ic.column_id = c.column_id
LEFT JOIN sys.default_constraints dc
    ON dc.parent_object_id = c.object_id
    AND dc.parent_column_id = c.column_id
LEFT JOIN sys.computed_columns cc
    ON cc.object_id = c.object_id
    AND cc.column_id = c.column_id
WHERE c.object_id = $ObjectId
ORDER BY c.column_id;
"@

    return Invoke-Query -Connection $Connection -Sql $sql
}

function Get-KeyConstraints {
    param(
        [System.Data.SqlClient.SqlConnection]$Connection,
        [int]$ObjectId
    )

    $sql = @"
SELECT
    kc.name AS constraint_name,
    kc.type AS constraint_type,
    STRING_AGG(QUOTENAME(c.name), ', ') WITHIN GROUP (ORDER BY ic.key_ordinal) AS column_list
FROM sys.key_constraints kc
INNER JOIN sys.index_columns ic
    ON ic.object_id = kc.parent_object_id
    AND ic.index_id = kc.unique_index_id
INNER JOIN sys.columns c
    ON c.object_id = ic.object_id
    AND c.column_id = ic.column_id
WHERE kc.parent_object_id = $ObjectId
GROUP BY kc.name, kc.type
ORDER BY kc.type DESC, kc.name;
"@

    return Invoke-Query -Connection $Connection -Sql $sql
}

function Get-CheckConstraints {
    param(
        [System.Data.SqlClient.SqlConnection]$Connection,
        [int]$ObjectId
    )

    $sql = @"
SELECT
    cc.name AS constraint_name,
    cc.definition
FROM sys.check_constraints cc
WHERE cc.parent_object_id = $ObjectId
ORDER BY cc.name;
"@

    return Invoke-Query -Connection $Connection -Sql $sql
}

function Get-ForeignKeys {
    param(
        [System.Data.SqlClient.SqlConnection]$Connection,
        [int]$ObjectId
    )

    $sql = @"
WITH fk_cols AS (
    SELECT
        fk.object_id,
        fk.name AS fk_name,
        sch_parent.name AS parent_schema,
        tab_parent.name AS parent_table,
        sch_ref.name AS ref_schema,
        tab_ref.name AS ref_table,
        fkc.constraint_column_id,
        QUOTENAME(col_parent.name) AS parent_column,
        QUOTENAME(col_ref.name) AS ref_column,
        fk.delete_referential_action_desc,
        fk.update_referential_action_desc
    FROM sys.foreign_keys fk
    INNER JOIN sys.foreign_key_columns fkc
        ON fkc.constraint_object_id = fk.object_id
    INNER JOIN sys.tables tab_parent
        ON tab_parent.object_id = fk.parent_object_id
    INNER JOIN sys.schemas sch_parent
        ON sch_parent.schema_id = tab_parent.schema_id
    INNER JOIN sys.columns col_parent
        ON col_parent.object_id = fkc.parent_object_id
        AND col_parent.column_id = fkc.parent_column_id
    INNER JOIN sys.tables tab_ref
        ON tab_ref.object_id = fk.referenced_object_id
    INNER JOIN sys.schemas sch_ref
        ON sch_ref.schema_id = tab_ref.schema_id
    INNER JOIN sys.columns col_ref
        ON col_ref.object_id = fkc.referenced_object_id
        AND col_ref.column_id = fkc.referenced_column_id
    WHERE fk.parent_object_id = $ObjectId
)
SELECT
    fk_name,
    parent_schema,
    parent_table,
    ref_schema,
    ref_table,
    STRING_AGG(parent_column, ', ') WITHIN GROUP (ORDER BY constraint_column_id) AS parent_columns,
    STRING_AGG(ref_column, ', ') WITHIN GROUP (ORDER BY constraint_column_id) AS ref_columns,
    delete_referential_action_desc,
    update_referential_action_desc
FROM fk_cols
GROUP BY
    fk_name,
    parent_schema,
    parent_table,
    ref_schema,
    ref_table,
    delete_referential_action_desc,
    update_referential_action_desc
ORDER BY fk_name;
"@

    return Invoke-Query -Connection $Connection -Sql $sql
}

function Get-NonConstraintIndexes {
    param(
        [System.Data.SqlClient.SqlConnection]$Connection,
        [int]$ObjectId
    )

    $sql = @"
SELECT
    i.name AS index_name,
    i.type_desc,
    i.is_unique,
    i.filter_definition,
    key_cols.key_columns,
    include_cols.included_columns
FROM sys.indexes i
OUTER APPLY (
    SELECT STRING_AGG(
        QUOTENAME(c.name) + CASE WHEN ic.is_descending_key = 1 THEN ' DESC' ELSE ' ASC' END,
        ', '
    ) WITHIN GROUP (ORDER BY ic.key_ordinal) AS key_columns
    FROM sys.index_columns ic
    INNER JOIN sys.columns c
        ON c.object_id = ic.object_id
        AND c.column_id = ic.column_id
    WHERE ic.object_id = i.object_id
      AND ic.index_id = i.index_id
      AND ic.is_included_column = 0
) key_cols
OUTER APPLY (
    SELECT STRING_AGG(
        QUOTENAME(c.name),
        ', '
    ) WITHIN GROUP (ORDER BY c.name) AS included_columns
    FROM sys.index_columns ic
    INNER JOIN sys.columns c
        ON c.object_id = ic.object_id
        AND c.column_id = ic.column_id
    WHERE ic.object_id = i.object_id
      AND ic.index_id = i.index_id
      AND ic.is_included_column = 1
) include_cols
WHERE i.object_id = $ObjectId
  AND i.is_primary_key = 0
  AND i.is_unique_constraint = 0
  AND i.type_desc <> 'HEAP'
ORDER BY i.name;
"@

    return Invoke-Query -Connection $Connection -Sql $sql
}

function Get-Views {
    param([System.Data.SqlClient.SqlConnection]$Connection)

    $filters = @(
        "v.is_ms_shipped = 0"
    )

    if ($Schemas -and $Schemas.Count -gt 0) {
        $schemaList = $Schemas | ForEach-Object { "'" + (Quote-SqlString $_) + "'" }
        $filters += "s.name IN ($($schemaList -join ', '))"
    }

    $sql = @"
SELECT
    v.object_id,
    s.name AS schema_name,
    v.name AS object_name,
    m.definition
FROM sys.views v
INNER JOIN sys.schemas s ON s.schema_id = v.schema_id
INNER JOIN sys.sql_modules m ON m.object_id = v.object_id
WHERE $($filters -join ' AND ')
ORDER BY s.name, v.name;
"@

    return Invoke-Query -Connection $Connection -Sql $sql
}

function Get-StoredProcedures {
    param([System.Data.SqlClient.SqlConnection]$Connection)

    $filters = @(
        "p.is_ms_shipped = 0"
    )

    if ($Schemas -and $Schemas.Count -gt 0) {
        $schemaList = $Schemas | ForEach-Object { "'" + (Quote-SqlString $_) + "'" }
        $filters += "s.name IN ($($schemaList -join ', '))"
    }

    $sql = @"
SELECT
    p.object_id,
    s.name AS schema_name,
    p.name AS object_name,
    m.definition
FROM sys.procedures p
INNER JOIN sys.schemas s ON s.schema_id = p.schema_id
INNER JOIN sys.sql_modules m ON m.object_id = p.object_id
WHERE $($filters -join ' AND ')
ORDER BY s.name, p.name;
"@

    return Invoke-Query -Connection $Connection -Sql $sql
}

function Write-ScriptLine {
    param(
        [System.IO.StreamWriter]$Writer,
        [string]$Text = ''
    )

    $Writer.WriteLine($Text)
}

function Write-Schemas {
    param(
        [System.IO.StreamWriter]$Writer,
        [System.Data.DataTable]$SchemaTable
    )

    foreach ($schema in $SchemaTable.Rows) {
        $schemaName = [string]$schema.schema_name
        if (-not (Test-HasSqlValue $schemaName)) {
            continue
        }

        $quotedSchema = Quote-SqlName $schemaName
        Write-ScriptLine -Writer $Writer -Text "IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = N'$(Quote-SqlString $schemaName)') EXEC(N'CREATE SCHEMA $quotedSchema');"
        Write-ScriptLine -Writer $Writer -Text "GO"
        Write-ScriptLine -Writer $Writer
    }
}

function Write-ProgrammableObject {
    param(
        [System.IO.StreamWriter]$Writer,
        $ObjectRow,
        [string]$ObjectType
    )

    $schemaName = [string]$ObjectRow.schema_name
    $objectName = [string]$ObjectRow.object_name
    $fullName = "$(Quote-SqlName $schemaName).$(Quote-SqlName $objectName)"
    $dropType = if ($ObjectType -eq 'VIEW') { 'VIEW' } else { 'PROCEDURE' }

    if ($IncludeDropStatements) {
        Write-ScriptLine -Writer $Writer -Text "IF OBJECT_ID(N'$schemaName.$objectName', N'$($ObjectType.Substring(0,1))') IS NOT NULL DROP $dropType $fullName;"
        Write-ScriptLine -Writer $Writer -Text "GO"
    }

    Write-ScriptLine -Writer $Writer -Text ([string]$ObjectRow.definition).TrimEnd()
    Write-ScriptLine -Writer $Writer -Text "GO"
    Write-ScriptLine -Writer $Writer
}

function Write-TableSchema {
    param(
        [System.IO.StreamWriter]$Writer,
        [System.Data.SqlClient.SqlConnection]$Connection,
        $Table
    )

    $schemaName = [string]$Table.schema_name
    $tableName = [string]$Table.table_name
    $objectId = [int]$Table.object_id
    $fullName = "$(Quote-SqlName $schemaName).$(Quote-SqlName $tableName)"

    $columns = Get-ColumnMetadata -Connection $Connection -ObjectId $objectId
    $keys = Get-KeyConstraints -Connection $Connection -ObjectId $objectId
    $checks = Get-CheckConstraints -Connection $Connection -ObjectId $objectId
    $indexes = Get-NonConstraintIndexes -Connection $Connection -ObjectId $objectId

    if ($IncludeDropStatements) {
        Write-ScriptLine -Writer $Writer -Text "IF OBJECT_ID(N'$schemaName.$tableName', N'U') IS NOT NULL DROP TABLE $fullName;"
        Write-ScriptLine -Writer $Writer -Text "GO"
        Write-ScriptLine -Writer $Writer
    }

    Write-ScriptLine -Writer $Writer -Text "CREATE TABLE $fullName ("

    $definitions = New-Object System.Collections.Generic.List[string]
    foreach ($column in $columns.Rows) {
        $columnName = Quote-SqlName ([string]$column.column_name)

        if ([int]$column.is_computed -eq 1) {
            $definitions.Add("    $columnName AS $($column.computed_definition)")
            continue
        }

        $line = "    $columnName $(Get-TypeDeclaration -Column $column)"

        if ([int]$column.is_identity -eq 1) {
            $seed = [string]$column.seed_value
            $increment = [string]$column.increment_value
            $line += " IDENTITY($seed,$increment)"
        }

        if ((Test-HasSqlValue $column.default_definition) -and (Test-HasSqlValue $column.default_name)) {
            $defaultName = Quote-SqlName ([string]$column.default_name)
            $line += " CONSTRAINT $defaultName DEFAULT $($column.default_definition)"
        }

        $line += $(if ([int]$column.is_nullable -eq 1) { ' NULL' } else { ' NOT NULL' })
        $definitions.Add($line)
    }

    foreach ($key in $keys.Rows) {
        $constraintName = Quote-SqlName ([string]$key.constraint_name)
        if ($key.constraint_type -eq 'PK') {
            $definitions.Add("    CONSTRAINT $constraintName PRIMARY KEY ($($key.column_list))")
        }
        elseif ($key.constraint_type -eq 'UQ') {
            $definitions.Add("    CONSTRAINT $constraintName UNIQUE ($($key.column_list))")
        }
    }

    foreach ($check in $checks.Rows) {
        $constraintName = Quote-SqlName ([string]$check.constraint_name)
        $definitions.Add("    CONSTRAINT $constraintName CHECK $($check.definition)")
    }

    for ($i = 0; $i -lt $definitions.Count; $i++) {
        $suffix = $(if ($i -lt ($definitions.Count - 1)) { ',' } else { '' })
        Write-ScriptLine -Writer $Writer -Text ($definitions[$i] + $suffix)
    }

    Write-ScriptLine -Writer $Writer -Text ");"
    Write-ScriptLine -Writer $Writer -Text "GO"
    Write-ScriptLine -Writer $Writer

    foreach ($index in $indexes.Rows) {
        $uniqueKeyword = $(if ([bool]$index.is_unique) { 'UNIQUE ' } else { '' })
        $indexName = Quote-SqlName ([string]$index.index_name)
        $statement = "CREATE ${uniqueKeyword}$($index.type_desc.Replace('_', ' ')) INDEX $indexName ON $fullName ($($index.key_columns))"

        if (Test-HasSqlValue $index.included_columns) {
            $statement += " INCLUDE ($($index.included_columns))"
        }

        if (Test-HasSqlValue $index.filter_definition) {
            $statement += " WHERE $($index.filter_definition)"
        }

        $statement += ";"
        Write-ScriptLine -Writer $Writer -Text $statement
        Write-ScriptLine -Writer $Writer -Text "GO"
        Write-ScriptLine -Writer $Writer
    }
}

function Write-ForeignKeys {
    param(
        [System.IO.StreamWriter]$Writer,
        [System.Data.SqlClient.SqlConnection]$Connection,
        [System.Data.DataTable]$Tables
    )

    foreach ($table in $Tables.Rows) {
        $foreignKeys = Get-ForeignKeys -Connection $Connection -ObjectId ([int]$table.object_id)
        foreach ($fk in $foreignKeys.Rows) {
            $parentFullName = "$(Quote-SqlName ([string]$fk.parent_schema)).$(Quote-SqlName ([string]$fk.parent_table))"
            $refFullName = "$(Quote-SqlName ([string]$fk.ref_schema)).$(Quote-SqlName ([string]$fk.ref_table))"
            $constraintName = Quote-SqlName ([string]$fk.fk_name)

            $statement = "ALTER TABLE $parentFullName ADD CONSTRAINT $constraintName FOREIGN KEY ($($fk.parent_columns)) REFERENCES $refFullName ($($fk.ref_columns))"

            if ($fk.delete_referential_action_desc -and $fk.delete_referential_action_desc -ne 'NO_ACTION') {
                $statement += " ON DELETE $($fk.delete_referential_action_desc.Replace('_', ' '))"
            }

            if ($fk.update_referential_action_desc -and $fk.update_referential_action_desc -ne 'NO_ACTION') {
                $statement += " ON UPDATE $($fk.update_referential_action_desc.Replace('_', ' '))"
            }

            $statement += ";"
            Write-ScriptLine -Writer $Writer -Text $statement
            Write-ScriptLine -Writer $Writer -Text "GO"
            Write-ScriptLine -Writer $Writer
        }
    }
}

function Write-TableData {
    param(
        [System.IO.StreamWriter]$Writer,
        [System.Data.SqlClient.SqlConnection]$Connection,
        $Table
    )

    $schemaName = [string]$Table.schema_name
    $tableName = [string]$Table.table_name
    $objectId = [int]$Table.object_id
    $fullName = "$(Quote-SqlName $schemaName).$(Quote-SqlName $tableName)"
    $columns = @(
        (Get-ColumnMetadata -Connection $Connection -ObjectId $objectId).Rows |
            Where-Object {
                [int]$_.is_computed -eq 0 -and
                $_.type_name -notin @('rowversion', 'timestamp')
            }
    )

    if ($columns.Count -eq 0) {
        return
    }

    $columnList = ($columns | ForEach-Object { Quote-SqlName ([string]$_.column_name) }) -join ', '
    $selectList = ($columns | ForEach-Object { Quote-SqlName ([string]$_.column_name) }) -join ', '
    $identityColumns = @($columns | Where-Object { [int]$_.is_identity -eq 1 })

    if ($identityColumns.Count -gt 0) {
        Write-ScriptLine -Writer $Writer -Text "SET IDENTITY_INSERT $fullName ON;"
        Write-ScriptLine -Writer $Writer -Text "GO"
    }

    $reader = Invoke-Reader -Connection $Connection -Sql "SELECT $selectList FROM $fullName;"
    try {
        while ($reader.Read()) {
            $values = New-Object System.Collections.Generic.List[string]
            for ($i = 0; $i -lt $reader.FieldCount; $i++) {
                $value = $reader.GetValue($i)
                $typeName = [string]$columns[$i].type_name
                $values.Add((Format-SqlLiteral -Value $value -TypeName $typeName))
            }

            Write-ScriptLine -Writer $Writer -Text "INSERT INTO $fullName ($columnList) VALUES ($($values -join ', '));"
        }
    }
    finally {
        $reader.Close()
    }

    if ($identityColumns.Count -gt 0) {
        Write-ScriptLine -Writer $Writer -Text "GO"
        Write-ScriptLine -Writer $Writer -Text "SET IDENTITY_INSERT $fullName OFF;"
        Write-ScriptLine -Writer $Writer -Text "GO"
    }

    Write-ScriptLine -Writer $Writer
}

if (-not (Test-HasSqlValue $OutputFile)) {
    $OutputFile = "$DatabaseName.sql"
}

$resolvedOutputFile = [System.IO.Path]::GetFullPath($OutputFile)
$outputDirectory = [System.IO.Path]::GetDirectoryName($resolvedOutputFile)
if ($outputDirectory -and -not (Test-Path -LiteralPath $outputDirectory)) {
    New-Item -ItemType Directory -Path $outputDirectory | Out-Null
}

$connection = New-SqlConnection
try {
    $userSchemas = Get-UserSchemas -Connection $connection
    $tables = Get-UserTables -Connection $connection
    $views = Get-Views -Connection $connection
    $procedures = Get-StoredProcedures -Connection $connection

    $writer = [System.IO.StreamWriter]::new($resolvedOutputFile, $false, [System.Text.UTF8Encoding]::new($false))
    try {
        Write-ScriptLine -Writer $writer -Text "-- Export generated $(Get-Date -Format s)"
        Write-ScriptLine -Writer $writer -Text "-- Source: $ServerName / $DatabaseName"
        Write-ScriptLine -Writer $writer -Text "SET NOCOUNT ON;"
        Write-ScriptLine -Writer $writer -Text "GO"
        Write-ScriptLine -Writer $writer

        if ($Mode -ne 'DataOnly') {
            Write-Schemas -Writer $writer -SchemaTable $userSchemas

            foreach ($table in $tables.Rows) {
                Write-TableSchema -Writer $writer -Connection $connection -Table $table
            }
        }

        if ($Mode -ne 'SchemaOnly') {
            foreach ($table in $tables.Rows) {
                Write-TableData -Writer $writer -Connection $connection -Table $table
            }
        }

        if ($Mode -ne 'DataOnly') {
            Write-ForeignKeys -Writer $writer -Connection $connection -Tables $tables

            foreach ($view in $views.Rows) {
                Write-ProgrammableObject -Writer $writer -ObjectRow $view -ObjectType 'VIEW'
            }

            foreach ($procedure in $procedures.Rows) {
                Write-ProgrammableObject -Writer $writer -ObjectRow $procedure -ObjectType 'PROCEDURE'
            }
        }
    }
    finally {
        $writer.Dispose()
    }
}
finally {
    $connection.Dispose()
}

Write-Host "Export complete: $resolvedOutputFile"
