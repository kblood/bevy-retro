# Checks sheets of people for the C64, fine ones (48 x 42) and those in wide dots (24 x 42), against docs/work/C64-FIGURE-SPEC.md, with the program that makes the cartridge.
# Usage: pwsh tools/c64figcheck.ps1 [-To folder] art/c64/people/ida [...]     (folders with sheet.json and sheet.png)
param([Parameter(Mandatory, Position = 0, ValueFromRemainingArguments)][string[]]$Folders, [string]$To)
$full = @($Folders | ForEach-Object { (Resolve-Path $_).Path })
$more = if ($To) { '--to', $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($To) } else { @() }
# From the folder of its own workspace, as the outer one does not know this program.
Push-Location (Join-Path $PSScriptRoot '../c64')
try { cargo run -q -p c64-pack -- figure check @full @more; $code = $LASTEXITCODE } finally { Pop-Location }
exit $code
