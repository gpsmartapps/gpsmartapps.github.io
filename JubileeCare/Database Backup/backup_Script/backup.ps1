# 1️⃣ Read PRISMA_JCG__POSTGRES_URL from .env file
$env:PG_CONN = (Get-Content .env | Where-Object { $_ -match "^PRISMA_JCG__POSTGRES_URL=" } | ForEach-Object { $_ -replace "PRISMA_JCG__POSTGRES_URL=", "" })

if (-not $env:PG_CONN) {
    Write-Error "PRISMA_JCG__POSTGRES_URL not found in .env"
    exit
}

# 2️⃣ Create backup folder on Desktop
$backupFolder = "$([Environment]::GetFolderPath('Desktop'))\JubilleCare Backup"
if (-not (Test-Path $backupFolder)) {
    New-Item -ItemType Directory -Path $backupFolder | Out-Null
}

# 3️⃣ Create timestamped backup file name
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$backupFile = "$backupFolder\backup_$timestamp.dump"

# 4️⃣ Run pg_dump
Write-Host "Creating backup at: $backupFile"
pg_dump --no-owner --no-privileges --format=custom --file="$backupFile" $env:PG_CONN

Write-Host "Backup completed and saved to: $backupFile"
