$ErrorActionPreference = "Stop"

$root = $PSScriptRoot
$sourcePath = Join-Path $root "index.html"
$distPath = Join-Path $root "dist"
$tempScriptPath = Join-Path $distPath ".publish.js"
$minifiedScriptPath = Join-Path $distPath ".publish.min.js"
$outputPath = Join-Path $distPath "index.html"

$html = [System.IO.File]::ReadAllText($sourcePath)
$scriptMatch = [regex]::Match($html, "(?s)<script>(.*?)</script>")
if (-not $scriptMatch.Success) {
	throw "index.html does not contain an inline <script> block."
}

New-Item -ItemType Directory -Force -Path $distPath | Out-Null
[System.IO.File]::WriteAllText($tempScriptPath, $scriptMatch.Groups[1].Value, [System.Text.UTF8Encoding]::new($false))

& npx.cmd -y terser $tempScriptPath --compress --mangle --output $minifiedScriptPath
if ($LASTEXITCODE -ne 0) {
	throw "JavaScript minification failed with exit code $LASTEXITCODE."
}

$minifiedScript = [System.IO.File]::ReadAllText($minifiedScriptPath)
$publishedHtml = $html.Substring(0, $scriptMatch.Index) + "<script>" + $minifiedScript.Trim() + "</script>" + $html.Substring($scriptMatch.Index + $scriptMatch.Length)
[System.IO.File]::WriteAllText($outputPath, $publishedHtml, [System.Text.UTF8Encoding]::new($false))

Remove-Item -LiteralPath $tempScriptPath, $minifiedScriptPath -Force
Write-Host "Published minified website to $outputPath"
