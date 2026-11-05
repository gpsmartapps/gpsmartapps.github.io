# 1️⃣ Read PRISMA_JCG__POSTGRES_URL from .env file
$env:PG_CONN = (Get-Content .env | Where-Object { $_ -match "^PRISMA_JCG__POSTGRES_URL=" } | ForEach-Object { $_ -replace "PRISMA_JCG__POSTGRES_URL=", "" })

if (-not $env:PG_CONN) {
    Write-Error "PRISMA_JCG__POSTGRES_URL not found in .env"
    exit
}

# 2️⃣ Ask for the backup file path to restore
$backupFile = Read-Host "Enter full path to backup file (.dump) to restore"

if (-not (Test-Path $backupFile)) {
    Write-Error "Backup file not found: $backupFile"
    exit
}

# 3️⃣ Restore the backup
Write-Host "Restoring backup from: $backupFile"
pg_restore --no-owner --no-privileges --clean --if-exists --dbname=$env:PG_CONN "$backupFile"

Write-Host "Restore completed successfully."
