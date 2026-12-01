# Build the Linux binary and zip it (with Makefile and lang.txt if present) into dist\project10.zip
$ErrorActionPreference = 'Stop'
Push-Location $PSScriptRoot
try {
    cargo build --release --target x86_64-unknown-linux-musl
    if ($LASTEXITCODE -ne 0) { throw 'cargo build failed' }

    New-Item -ItemType Directory -Force dist | Out-Null
    Remove-Item dist\project10.zip -ErrorAction Ignore
    Copy-Item target\x86_64-unknown-linux-musl\release\analyzer dist\JackAnalyzer
    [IO.File]::WriteAllText("$PSScriptRoot\dist\Makefile", "all:`n`tchmod +x JackAnalyzer`n`nclean:`n`t@true`n")

    $files = @('Makefile', 'JackAnalyzer')
    if (Test-Path dist\lang.txt) { $files += 'lang.txt' }
    tar.exe -a -cf dist\project10.zip -C dist @files
    if ($LASTEXITCODE -ne 0) { throw 'zip failed' }
    Write-Host 'Ready: dist\project10.zip'
} finally {
    Pop-Location
}
