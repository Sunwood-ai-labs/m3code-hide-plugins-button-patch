[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$RepoPath,

    [switch]$SkipBuild,
    [switch]$Revert
)

$ErrorActionPreference = "Stop"

$patchFile = Join-Path $PSScriptRoot "patches\hide-plugins-button.patch"
if (-not (Test-Path -LiteralPath $patchFile)) {
    throw "Patch file not found: $patchFile"
}

$resolvedRepo = (Resolve-Path -LiteralPath $RepoPath).Path
$targetFile = Join-Path $resolvedRepo "apps\web\src\components\M3PluginSlotHost.tsx"
if (-not (Test-Path -LiteralPath $targetFile)) {
    throw "Target file not found in repo: $targetFile"
}

function Test-GitApply {
    param(
        [string]$Repo,
        [string[]]$GitArgs
    )
    $prev = $ErrorActionPreference
    $ErrorActionPreference = "Continue"
    try {
        & git -C $Repo @GitArgs 2>$null | Out-Null
        return ($LASTEXITCODE -eq 0)
    } finally {
        $ErrorActionPreference = $prev
    }
}

if ($Revert) {
    if (-not (Test-GitApply -Repo $resolvedRepo -GitArgs @("apply", "--reverse", "--check", $patchFile))) {
        throw "Patch cannot be reverted cleanly (it may not be applied)."
    }
    git -C $resolvedRepo apply --reverse $patchFile
    if ($LASTEXITCODE -ne 0) {
        throw "git apply --reverse failed."
    }
    Write-Host "Reverted patch in $resolvedRepo"
} else {
    if (Test-GitApply -Repo $resolvedRepo -GitArgs @("apply", "--check", $patchFile)) {
        git -C $resolvedRepo apply $patchFile
        if ($LASTEXITCODE -ne 0) {
            throw "git apply failed."
        }
        Write-Host "Applied patch to $resolvedRepo"
    } elseif (Test-GitApply -Repo $resolvedRepo -GitArgs @("apply", "--reverse", "--check", $patchFile)) {
        Write-Host "Patch is already applied in $resolvedRepo"
    } else {
        throw "Patch does not apply cleanly to $resolvedRepo"
    }
}

if ($SkipBuild) {
    Write-Host "Skipped web build (-SkipBuild)."
    exit 0
}

$webDir = Join-Path $resolvedRepo "apps\web"
$vpCmd = Join-Path $webDir "node_modules\.bin\vp.cmd"
if (-not (Test-Path -LiteralPath $vpCmd)) {
    $vpCmd = Join-Path $resolvedRepo "node_modules\.bin\vp.cmd"
}
if (-not (Test-Path -LiteralPath $vpCmd)) {
    throw "vp.cmd not found under apps\web\node_modules\.bin or node_modules\.bin. Run with -SkipBuild and build manually."
}

Push-Location $webDir
try {
    Write-Host "Building apps/web..."
    & $vpCmd build
    if ($LASTEXITCODE -ne 0) {
        throw "vp build failed with exit code $LASTEXITCODE"
    }
} finally {
    Pop-Location
}

$webDist = Join-Path $webDir "dist"
$serverClient = Join-Path $resolvedRepo "apps\server\dist\client"
if ((Test-Path -LiteralPath $webDist) -and (Test-Path -LiteralPath $serverClient)) {
    Write-Host "Syncing apps/web/dist -> apps/server/dist/client..."
    robocopy $webDist $serverClient /E /NFL /NDL /NJH /NJS | Out-Null
    if ($LASTEXITCODE -ge 8) {
        throw "robocopy failed with exit code $LASTEXITCODE"
    }
    Write-Host "Synced successfully. Reload the browser / M3 Code window to see the change."
} else {
    Write-Host "Build finished in $webDist (apps/server/dist/client not present, skipping copy)."
}
