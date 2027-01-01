# Fails if a sne.exe needs the Visual C++ runtime, which a clean Windows does not have.
#   packaging/check-windows-dlls.ps1 target/release/sne.exe
param([Parameter(Mandatory)][string]$Exe)
$ErrorActionPreference = 'Stop'

# The names of the DLLs a program needs are plain ASCII text inside it.
$text = [Text.Encoding]::ASCII.GetString([IO.File]::ReadAllBytes((Resolve-Path $Exe).Path))
if ($text -notmatch '(?i)kernel32\.dll') { throw "$Exe does not look like a Windows program" }
$found = [regex]::Matches($text, '(?i)(vcruntime|msvcp)\d+(_\d+)?\.dll|api-ms-win-crt-[a-z0-9-]+\.dll') |
  ForEach-Object { $_.Value.ToLower() } | Sort-Object -Unique
if ($found) { throw "$Exe needs the Visual C++ runtime: $($found -join ', ')" }
Write-Host "$Exe does not need the Visual C++ runtime"
