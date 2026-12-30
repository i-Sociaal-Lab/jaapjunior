# Zet de nieuwste versie van GitHub (branch main) op de TESTOMGEVING.
# Raakt live niet aan. Uitleg: zie TESTOMGEVING.md
#
# Gebruik:  powershell -ExecutionPolicy Bypass -File .\deploy-test.ps1
#
# De API wordt altijd bijgewerkt. De frontend alleen als die is gewijzigd.
# Toch allebei bijwerken: voeg -Alles toe.

param(
    [string]$Branch = "main",
    [switch]$Alles
)

$Repo          = "i-Sociaal-Lab/jaapjunior"
$ResourceGroup = "chatbot_jaapjunior_rg"
$Registry      = "jaapjuniorregistry"
$ApiApp        = "jaapjunior-api-test"
$FrontendApp   = "jaapjunior-test"

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$ProgressPreference = "SilentlyContinue"

function Stop-Script([string]$Message) {
    Write-Host ""
    Write-Host "GESTOPT: $Message" -ForegroundColor Red
    exit 1
}

function Get-RepoFile([string]$Sha, [string]$Path) {
    try {
        $r = Invoke-WebRequest -UseBasicParsing -Uri "https://raw.githubusercontent.com/$Repo/$Sha/$Path"
        return [string]$r.Content
    } catch {
        Stop-Script "Bestand '$Path' ontbreekt in branch '$Branch' of GitHub is niet bereikbaar."
    }
}

# Vingerafdruk van alles waar de frontend-image uit wordt gebouwd.
function Get-FrontendFingerprint([string]$Commit) {
    $base = "https://api.github.com/repos/$Repo"
    $c = Invoke-RestMethod -UseBasicParsing -Uri "$base/commits/$Commit"
    $root = (Invoke-RestMethod -UseBasicParsing -Uri "$base/git/trees/$($c.commit.tree.sha)").tree
    $packages = (Invoke-RestMethod -UseBasicParsing -Uri "$base/git/trees/$(($root | Where-Object { $_.path -eq 'packages' }).sha)").tree
    $apiTree = (Invoke-RestMethod -UseBasicParsing -Uri "$base/git/trees/$(($packages | Where-Object { $_.path -eq 'api' }).sha)").tree
    $frontend = ($packages | Where-Object { $_.path -eq 'frontend' }).sha
    if (-not $frontend) { throw "Map packages/frontend niet gevonden." }
    $parts = @($frontend)
    foreach ($f in @('package.json', 'bun.lock', '.dockerignore')) {
        $parts += "$f=" + ($root | Where-Object { $_.path -eq $f }).sha
    }
    $parts += "api/package.json=" + ($apiTree | Where-Object { $_.path -eq 'package.json' }).sha
    return ($parts -join ';')
}

# Beveiliging: dit script mag alleen testapps bijwerken.
if ($ApiApp -notlike "*-test" -or $FrontendApp -notlike "*-test") {
    Stop-Script "De app-namen moeten eindigen op -test."
}

Write-Host "1/5 Code op GitHub controleren..."
try {
    $commit = Invoke-RestMethod -UseBasicParsing -Uri "https://api.github.com/repos/$Repo/commits/$Branch"
} catch {
    Stop-Script "Branch '$Branch' niet gevonden of GitHub is niet bereikbaar."
}
$sha = [string]$commit.sha
if ($sha.Length -lt 7) { Stop-Script "Geen geldige versie van GitHub ontvangen." }
$short = $sha.Substring(0, 7)

$api = Get-RepoFile $sha "packages/api/src/api.ts"
if ($api -match "(?m)^\s*except\(") {
    Stop-Script "Er staat een OUDE api.ts in '$Branch' (met login). Zet eerst de goede versie terug, zie TESTOMGEVING.md."
}
$app = Get-RepoFile $sha "packages/frontend/src/App.vue"
if ($app -match "TheAuthDialog") {
    Stop-Script "Er staat een OUDE frontend in '$Branch' (met inlogscherm). Zie TESTOMGEVING.md."
}
$pkg = Get-RepoFile $sha "packages/api/package.json"
if ($pkg -notmatch "@llamaindex/qdrant") {
    Stop-Script "Er staat een OUDE package.json in '$Branch' (pakket @llamaindex/qdrant ontbreekt)."
}
foreach ($f in @("packages/api/Dockerfile", "packages/api/start.sh", "packages/api/src/markdown-loader.ts", "packages/frontend/Dockerfile", "packages/frontend/entrypoint.sh", "packages/frontend/nginx.conf.template")) {
    $null = Get-RepoFile $sha $f
}
Write-Host "    In orde. Versie: $short - $(($commit.commit.message -split "`n")[0])"

Write-Host "2/5 Azure controleren..."
$oldApi = az containerapp show -n $ApiApp -g $ResourceGroup --query "properties.template.containers[0].image" -o tsv
if ($LASTEXITCODE -ne 0 -or -not $oldApi) { Stop-Script "Kan '$ApiApp' niet lezen. Voer eerst 'az login' uit." }
$oldFrontend = az containerapp show -n $FrontendApp -g $ResourceGroup --query "properties.template.containers[0].image" -o tsv
if ($LASTEXITCODE -ne 0 -or -not $oldFrontend) { Stop-Script "Kan '$FrontendApp' niet lezen." }
$backend = az containerapp show -n $FrontendApp -g $ResourceGroup --query "properties.template.containers[0].env[?name=='API_BACKEND_URL'].value" -o tsv
if ("$backend" -notlike "*$ApiApp*") {
    Stop-Script "De testfrontend verwijst niet naar '$ApiApp' (API_BACKEND_URL = '$backend'). Er is niets gewijzigd."
}
$fqdn = az containerapp show -n $FrontendApp -g $ResourceGroup --query "properties.configuration.ingress.fqdn" -o tsv
if ($LASTEXITCODE -ne 0 -or -not $fqdn) { Stop-Script "Kan het adres van '$FrontendApp' niet lezen." }

# Is de frontend gewijzigd sinds de versie die nu op test staat?
$buildFrontend = $true
if (-not $Alles -and $oldFrontend -match "/jaapjunior-frontend:test-\d{8}-\d{6}-([0-9a-f]{7})$") {
    try {
        $buildFrontend = (Get-FrontendFingerprint $Matches[1]) -ne (Get-FrontendFingerprint $sha)
    } catch {
        Write-Host "    Kan de frontend niet vergelijken; die wordt voor de zekerheid ook bijgewerkt."
    }
}
if ($buildFrontend) { Write-Host "    Bijwerken: API en frontend." }
else { Write-Host "    Bijwerken: alleen de API. De frontend is niet gewijzigd." }

$tag    = "test-" + (Get-Date -Format "yyyyMMdd-HHmmss") + "-$short"
$source = "https://github.com/$Repo.git#$Branch"

Write-Host "3/5 Bouwen vanaf GitHub (duurt enkele minuten)..."
az acr build --registry $Registry --image "jaapjunior-api:$tag" --file packages/api/Dockerfile --platform linux/amd64 --no-logs --output none $source
if ($LASTEXITCODE -ne 0) { Stop-Script "Bouwen van de API is mislukt. De testomgeving is niet gewijzigd." }
if ($buildFrontend) {
    az acr build --registry $Registry --image "jaapjunior-frontend:$tag" --file packages/frontend/Dockerfile --build-arg VITE_TEST_ENV=true --platform linux/amd64 --no-logs --output none $source
    if ($LASTEXITCODE -ne 0) { Stop-Script "Bouwen van de frontend is mislukt. De testomgeving is niet gewijzigd." }
}

function Show-Rollback {
    Write-Host ""
    Write-Host "Terug naar de vorige versie:"
    Write-Host "  az containerapp update -n $ApiApp -g $ResourceGroup --image `"$oldApi`" --output none"
    if ($buildFrontend) {
        Write-Host "  az containerapp update -n $FrontendApp -g $ResourceGroup --image `"$oldFrontend`" --output none"
    }
}

Write-Host "4/5 Testomgeving bijwerken..."
az containerapp update -n $ApiApp -g $ResourceGroup --image "$Registry.azurecr.io/jaapjunior-api:$tag" --output none
if ($LASTEXITCODE -ne 0) { Show-Rollback; Stop-Script "Bijwerken van de API is mislukt." }
if ($buildFrontend) {
    az containerapp update -n $FrontendApp -g $ResourceGroup --image "$Registry.azurecr.io/jaapjunior-frontend:$tag" --output none
    if ($LASTEXITCODE -ne 0) { Show-Rollback; Stop-Script "Bijwerken van de frontend is mislukt." }
}

Write-Host "5/5 Testen of een gesprek gestart kan worden..."
$ok = $false
for ($i = 1; $i -le 12; $i++) {
    Start-Sleep -Seconds 15
    try {
        $c = Invoke-RestMethod -UseBasicParsing -Method Post -Uri "https://$fqdn/api/v1/conversations" -TimeoutSec 60
        if ($c.id) { $ok = $true; break }
    } catch {
        Write-Host "    Nog niet klaar ($i/12): $($_.Exception.Message)"
    }
}

Show-Rollback
if (-not $ok) { Stop-Script "De deploy is uitgevoerd, maar de chat start niet. Gebruik de opdrachten hierboven om terug te gaan." }

Write-Host ""
Write-Host "KLAAR: versie $short staat op https://$fqdn" -ForegroundColor Green
Write-Host "Stel nog zelf een vraag aan JW, WMO en CS-WMO."
