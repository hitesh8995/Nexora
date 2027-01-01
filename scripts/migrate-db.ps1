param(
    [Parameter(Mandatory=$true)] [ValidateSet('application','credit')] [string]$Service,
    [ValidateSet('migrate','info','validate')] [string]$Action = 'migrate'
)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$map = @{'application'='application-service'; 'credit'='credit-rating-service'}
$db = "${Service}_db"
$dir = Join-Path $root "backend/$($map[$Service])/src/main/resources/db/migration"
if (!(Test-Path $dir)) { throw "Migration directory not found: $dir" }
if (!(Get-Command docker -ErrorAction SilentlyContinue)) { throw 'Install and start Docker Desktop.' }
& docker info --format '{{.ServerVersion}}' | Out-Null
if ($LASTEXITCODE -ne 0) { throw 'Docker engine is not running.' }
$hostName = Read-Host 'Neon DIRECT hostname (no https://, no -pooler)'
if ($hostName -notmatch '^[a-zA-Z0-9.-]+\.neon\.tech$' -or $hostName -match '-pooler\.') { throw 'Use the direct Neon hostname.' }
$userName = Read-Host "Database owner username for $db"
$secret = Read-Host 'Database password' -AsSecureString
$ptr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secret)
try {
    $env:FLYWAY_URL = "jdbc:postgresql://${hostName}:5432/${db}?sslmode=verify-full"
    $env:FLYWAY_USER = $userName
    $env:FLYWAY_PASSWORD = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($ptr)
    $env:FLYWAY_CLEAN_DISABLED = 'true'
    $env:FLYWAY_CONNECT_RETRIES = '5'
    $abs = (Resolve-Path $dir).Path
    & docker run --rm -e FLYWAY_URL -e FLYWAY_USER -e FLYWAY_PASSWORD -e FLYWAY_CLEAN_DISABLED -e FLYWAY_CONNECT_RETRIES --mount "type=bind,source=$abs,target=/flyway/sql,readonly" flyway/flyway:11.7.2 $Action
    if ($LASTEXITCODE -ne 0) { throw "Flyway $Action failed (exit $LASTEXITCODE)." }
} finally {
    [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($ptr)
    foreach ($name in @('FLYWAY_URL','FLYWAY_USER','FLYWAY_PASSWORD','FLYWAY_CLEAN_DISABLED','FLYWAY_CONNECT_RETRIES')) { Remove-Item "Env:$name" -ErrorAction SilentlyContinue }
}
