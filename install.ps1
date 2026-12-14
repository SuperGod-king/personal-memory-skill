$ErrorActionPreference = 'Stop'
$source = Join-Path $PSScriptRoot 'SKILL.md'
$skillDir = Join-Path $HOME '.codex\skills\personal-memory'
$skillPath = Join-Path $skillDir 'SKILL.md'
$agentsPath = Join-Path $HOME '.codex\AGENTS.md'
$marker = '# Personal memory'
$globalBlock = @"
# Personal memory

At the start of each conversation or task, read `$(Join-Path $env:LOCALAPPDATA 'PersonalMemory\memory.md')` when it is available. Use an entry only when it is relevant to the current request; ignore unrelated entries. Save information only when the user explicitly asks you to remember it. Carry out explicit list, search, update, and forget requests against that file, and ask when a target is ambiguous. Never add this file to a repository or disclose its contents when irrelevant. If the file cannot be accessed, do not claim to have read or updated it.
"@

New-Item -ItemType Directory -Force -Path $skillDir | Out-Null
Copy-Item -LiteralPath $source -Destination $skillPath -Force

if (-not (Test-Path -LiteralPath $agentsPath)) {
    Set-Content -LiteralPath $agentsPath -Encoding utf8 -Value $globalBlock
} elseif ((Get-Content -LiteralPath $agentsPath -Raw) -notmatch [regex]::Escape($marker)) {
    Add-Content -LiteralPath $agentsPath -Encoding utf8 -Value "`n`n$globalBlock"
}

Write-Output "Installed Personal Memory skill to $skillDir and configured global Codex instructions at $agentsPath"
