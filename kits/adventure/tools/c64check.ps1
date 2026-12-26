# Checks a C64 room picture against docs/work/C64-ART-SPEC.md. Usage: pwsh tools/c64check.ps1 picture.png [...]
param([Parameter(Mandatory, ValueFromRemainingArguments)][string[]]$Paths)
Add-Type -AssemblyName System.Drawing
$table = '000000 FFFFFF 813338 75CEC8 8E3C97 56AC4D 2E2C9B EDF171 8E5029 553800 C46C71 4A4A4A 7B7B7B A9FF9F 706DEB B2B2B2' -split ' '
$failed = 0
foreach ($path in $Paths) {
    $full = (Resolve-Path $path).Path
    $pic = [System.Drawing.Bitmap]::new($full)
    $wide = $pic.Width
    if ($wide -lt 160 -or $wide % 4 -or $pic.Height -ne 144) {
        "FAIL $path : size is $($pic.Width)x$($pic.Height), must be 160 or more (in steps of 4) x 144"; $pic.Dispose(); $failed++; continue
    }
    # A state picture: where it is transparent, base.png beside it is seen.
    $basePath = Join-Path (Split-Path $full) 'base.png'
    $under = $null
    if ((Split-Path $full -Leaf) -ne 'base.png' -and (Test-Path $basePath)) { $under = [System.Drawing.Bitmap]::new($basePath) }
    $dots = [int[, ]]::new($wide, 144); $wrong = @{}
    for ($y = 0; $y -lt 144; $y++) {
        for ($x = 0; $x -lt $wide; $x++) {
            $c = $pic.GetPixel($x, $y)
            if ($c.A -eq 0 -and $under) { $c = $under.GetPixel($x, $y) }
            $hex = '{0:X2}{1:X2}{2:X2}' -f $c.R, $c.G, $c.B
            $i = [array]::IndexOf($table, $hex)
            if ($i -lt 0 -or $c.A -ne 255) { $wrong[$hex] = 1 + $wrong[$hex] }
            $dots[$x, $y] = $i
        }
    }
    $pic.Dispose(); if ($under) { $under.Dispose() }
    if ($wrong.Count) {
        $some = ($wrong.Keys | Select-Object -First 6 | ForEach-Object { "#$_" }) -join ' '
        "FAIL $path : $($wrong.Count) colours outside the table, e.g. $some"; $failed++; continue
    }
    $cells = foreach ($cy in 0..17) {
        foreach ($cx in 0..($wide / 4 - 1)) {
            $set = [System.Collections.Generic.HashSet[int]]::new()
            foreach ($y in 0..7) { foreach ($x in 0..3) { [void]$set.Add($dots[($cx * 4 + $x), ($cy * 8 + $y)]) } }
            [pscustomobject]@{ X = $cx; Y = $cy; Colours = $set }
        }
    }
    # The ground colour that breaks the fewest blocks.
    $best = 0..15 | ForEach-Object {
        $g = $_
        $bad = @($cells | Where-Object { $_.Colours.Count - [int]$_.Colours.Contains($g) -gt 3 })
        [pscustomobject]@{ Ground = $g; Bad = $bad }
    } | Sort-Object { $_.Bad.Count } | Select-Object -First 1

    $view = [System.Drawing.Bitmap]::new($wide * 8, 576)
    $draw = [System.Drawing.Graphics]::FromImage($view)
    $brushes = $table | ForEach-Object { [System.Drawing.SolidBrush]::new([System.Drawing.ColorTranslator]::FromHtml("#$_")) }
    for ($y = 0; $y -lt 144; $y++) { for ($x = 0; $x -lt $wide; $x++) { $draw.FillRectangle($brushes[$dots[$x, $y]], $x * 8, $y * 4, 8, 4) } }
    $pen = [System.Drawing.Pen]::new([System.Drawing.Color]::Magenta, 2)
    foreach ($cell in $best.Bad) { $draw.DrawRectangle($pen, $cell.X * 32, $cell.Y * 32, 31, 31) }
    $out = Join-Path ([System.IO.Path]::GetTempPath()) ('c64check-' + (Split-Path (Split-Path (Split-Path $full)) -Leaf) + '-' + ((Split-Path $full -Leaf) -replace '\.png$', '-check.png'))
    $view.Save($out); $draw.Dispose(); $view.Dispose()

    if ($best.Bad.Count) {
        $where = ($best.Bad | Select-Object -First 8 | ForEach-Object { "($($_.X * 4),$($_.Y * 8))" }) -join ' '
        "FAIL $path : $($best.Bad.Count) blocks break the rule (ground colour $($best.Ground)), at dots $where ; see $out"; $failed++
    } else {
        "PASS $path : ground colour $($best.Ground) ; look at $out"
    }
}
exit $failed
