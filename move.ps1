param(
    [string]$DestinationPath = "C:\Program Files (x86)\World of Warcraft\_retail_\Interface\AddOns\MetaCompletionTracker"
)

$sourcePath = $PSScriptRoot
$tocPath = Join-Path $sourcePath "MetaCompletionTracker.toc"

if (-not (Test-Path -Path $tocPath)) {
    throw "Could not find MetaCompletionTracker.toc at $tocPath"
}

$addonFiles = [System.Collections.Generic.List[string]]::new()
$addonFiles.Add("MetaCompletionTracker.toc")

foreach ($rawLine in Get-Content -Path $tocPath -Encoding UTF8) {
    $line = $rawLine.Trim()
    if ([string]::IsNullOrWhiteSpace($line) -or $line.StartsWith("#")) {
        continue
    }
    $addonFiles.Add($line)
}

if (Test-Path -Path (Join-Path $sourcePath "LICENSE")) {
    $addonFiles.Add("LICENSE")
}

if (-not (Test-Path -Path $DestinationPath)) {
    Write-Output "Destination directory does not exist. Creating it: $DestinationPath"
    New-Item -ItemType Directory -Force -Path $DestinationPath | Out-Null
}

Write-Output "Copying addon files from $sourcePath to $DestinationPath..."
foreach ($file in $addonFiles) {
    $filePath = Join-Path $sourcePath $file
    if (Test-Path -Path $filePath) {
        $targetFile = Join-Path $DestinationPath $file
        $targetDir = Split-Path -Path $targetFile -Parent
        if (-not (Test-Path -Path $targetDir)) {
            New-Item -ItemType Directory -Force -Path $targetDir | Out-Null
        }
        Copy-Item -Path $filePath -Destination $targetFile -Force
        Write-Output "  Copied: $file"
    } else {
        Write-Warning "  File not found: $filePath"
    }
}

Write-Output "Files have been copied successfully!"
