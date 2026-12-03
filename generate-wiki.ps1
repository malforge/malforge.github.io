# API Index Generator - Generate Script
# Generates documentation and API index for both PB and Mod APIs

param(
    # Use the game data already in the repository instead of fetching the current published data first.
    [switch] $SkipDataUpdate
)

$pbDocgenOutput = "$PSScriptRoot\input\pb"
$modDocgenOutput = "$PSScriptRoot\input\mod"
$mdkDocsInput = "$PSScriptRoot\input\mdk2"
$pbApiOutput = "$PSScriptRoot\docs\spaceengineers\pbapi"
$modApiOutput = "$PSScriptRoot\docs\spaceengineers\modapi"
$mdkDocsOutput = "$PSScriptRoot\docs\spaceengineers\mdk2"
$sprocketGuideInput = "$PSScriptRoot\input\sprocket"
$sprocketGuideOutput = "$PSScriptRoot\docs\spaceengineers\sprocket"
$sprocketDocgenOutput = "$PSScriptRoot\input\sprocketapi"
$sprocketApiOutput = "$PSScriptRoot\docs\spaceengineers\sprocket\api"
$sprocketBuild = "$PSScriptRoot\Source\SprocketModSupport\bin\docs"

# Passed to DocGen explicitly rather than relying on it finding them in the current directory, so this script
# works from anywhere.
$pbWhitelist = "$PSScriptRoot\pbwhitelist.dat"
$modWhitelist = "$PSScriptRoot\modwhitelist.dat"
$sprocketWhitelist = "$PSScriptRoot\sprocketwhitelist.dat"
$terminals = "$PSScriptRoot\terminal.dat"

if (-not $SkipDataUpdate) {
    Write-Host "Step 0: Updating game data..." -ForegroundColor Cyan
    Write-Host ""

    & "$PSScriptRoot\update-gamedata.ps1"

    if ($LASTEXITCODE -ne 0) {
        Write-Host ""
        Write-Host "Game data update failed!" -ForegroundColor Red
        exit 1
    }
    Write-Host ""
}

Write-Host "Step 1: Generating PB API documentation with DocGen..." -ForegroundColor Cyan
Write-Host "Whitelist: $pbWhitelist" -ForegroundColor Gray
Write-Host "Output:    $pbDocgenOutput" -ForegroundColor Gray
Write-Host ""

& "$PSScriptRoot\bin\DocGen\docgen.exe" api,terminals,sprites,types,json --whitelist $pbWhitelist --terminal $terminals --output $pbDocgenOutput

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "PB API DocGen failed!" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Step 2: Generating Mod API documentation with DocGen..." -ForegroundColor Cyan
Write-Host "Whitelist: $modWhitelist" -ForegroundColor Gray
Write-Host "Output:    $modDocgenOutput" -ForegroundColor Gray
Write-Host ""

& "$PSScriptRoot\bin\DocGen\docgen.exe" api,types,json --whitelist $modWhitelist --terminal $terminals --output $modDocgenOutput

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "Mod API DocGen failed!" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Step 3: Generating PB API Index..." -ForegroundColor Cyan
Write-Host "Input:  $pbDocgenOutput" -ForegroundColor Gray
Write-Host "Output: $pbApiOutput" -ForegroundColor Gray
Write-Host ""

& "$PSScriptRoot\bin\MdkApiGen.exe" --input $pbDocgenOutput --output $pbApiOutput --index-file "_pb-index.md" --api-type "pb"

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "PB API Index generation failed!" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Step 4: Generating Mod API Index..." -ForegroundColor Cyan
Write-Host "Input:  $modDocgenOutput" -ForegroundColor Gray
Write-Host "Output: $modApiOutput" -ForegroundColor Gray
Write-Host ""

& "$PSScriptRoot\bin\MdkApiGen.exe" --input $modDocgenOutput --output $modApiOutput --index-file "_mod-index.md" --api-type "mod"

if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "Mod API Index generation failed!" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Step 5: Generating MDK2 Documentation..." -ForegroundColor Cyan
Write-Host "Input:  $mdkDocsInput" -ForegroundColor Gray
Write-Host "Output: $mdkDocsOutput" -ForegroundColor Gray
Write-Host ""

& "$PSScriptRoot\bin\MdkApiGen.exe" --docs --input $mdkDocsInput --output $mdkDocsOutput --title "MDK2 Documentation"
if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "MDK2 documentation generation failed!" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Step 6: Generating the Sprocket Mod API guide..." -ForegroundColor Cyan
Write-Host "Input:  $sprocketGuideInput" -ForegroundColor Gray
Write-Host "Output: $sprocketGuideOutput" -ForegroundColor Gray
Write-Host ""

& "$PSScriptRoot\bin\MdkApiGen.exe" --docs --input $sprocketGuideInput --output $sprocketGuideOutput --title "Sprocket Mod API"
if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "Sprocket guide generation failed!" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Step 7: Generating the Sprocket Mod API reference..." -ForegroundColor Cyan
Write-Host "Output: $sprocketApiOutput" -ForegroundColor Gray
Write-Host ""

# The wrapper is one source file in mdk2-packages: compiled with its XML docs, then documented as the game's APIs are.
dotnet build "$PSScriptRoot\Source\SprocketModSupport\Sprocket.ModSupport.csproj" -c Release -o $sprocketBuild
if ($LASTEXITCODE -ne 0) {
    Write-Host ""
    Write-Host "Building the Sprocket mod support wrapper failed!" -ForegroundColor Red
    exit 1
}

& "$PSScriptRoot\bin\DocGen\docgen.exe" api --whitelist $sprocketWhitelist --terminal $terminals --output $sprocketDocgenOutput --assembly "$sprocketBuild\Sprocket.ModSupport.dll"
if ($LASTEXITCODE -ne 0) {
    exit 1
}

& "$PSScriptRoot\bin\MdkApiGen.exe" --input $sprocketDocgenOutput --output $sprocketApiOutput --index-file "_sprocket-index.md"

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "API documentation generated successfully!" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "PB API:   $pbApiOutput\index.html" -ForegroundColor Yellow
    Write-Host "Mod API:  $modApiOutput\index.html" -ForegroundColor Yellow
    Write-Host "MDK2 Docs: $mdkDocsOutput\index.html" -ForegroundColor Yellow
    Write-Host "Sprocket: $sprocketGuideOutput\index.html" -ForegroundColor Yellow
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "Sprocket API reference generation failed!" -ForegroundColor Red
    exit 1
}
