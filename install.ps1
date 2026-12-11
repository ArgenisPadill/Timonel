# Timonel — instalador de Timonel y sus 246 skills para Windows (PowerShell).
# Instala todo: la skill timonel y las 246 skills propias, en la carpeta de
# skills de la IA elegida.
# Uso (PowerShell):
#   irm https://raw.githubusercontent.com/ArgenisPadill/Timonel/main/install.ps1 | iex
#   .\install.ps1 -Target claude-code
#   .\install.ps1 -Target all
# Destinos: Claude Code (~\.claude\skills), Codex (~\.codex\skills),
# Gemini CLI (~\.gemini\skills), Copilot (~\.copilot\skills).
# Si se ejecuta desde una copia clonada del repo, instala desde los archivos
# locales; si no, descarga el repo desde GitHub. No pide claves ni credenciales.
# Solo descarga del propio repositorio (ArgenisPadill/Timonel).
param(
  [ValidateSet("claude-code", "codex", "gemini", "copilot", "generic", "all", "auto")]
  [string]$Target = "auto",
  [string]$Dir = ""
)

$ErrorActionPreference = "Stop"
$Repo = "ArgenisPadill/Timonel"
$Branch = "main"

function Get-Dest($t) {
  switch ($t) {
    "claude-code" { return "$env:USERPROFILE\.claude\skills" }
    "codex"       { return "$env:USERPROFILE\.codex\skills" }
    "gemini"      { return "$env:USERPROFILE\.gemini\skills" }
    "copilot"     { return "$env:USERPROFILE\.copilot\skills" }
    "generic"     { return "$env:USERPROFILE\.skills" }
  }
}

if ($Target -eq "auto" -and $Dir -eq "") {
  foreach ($t in @("claude-code", "codex", "gemini", "copilot")) {
    $parent = Split-Path (Get-Dest $t) -Parent
    if (Test-Path $parent) { $Target = $t; break }
  }
  if ($Target -eq "auto") {
    $Target = "claude-code"
    Write-Host "No detecté ninguna IA instalada; instalo en la ruta estándar de Claude Code."
  }
}

$targets = if ($Target -eq "all") { @("claude-code", "codex", "gemini", "copilot", "generic") } else { @($Target) }

# Origen: copia local si estamos en el repo; si no, descarga.
$localSkill = Join-Path (Get-Location) "skills\timonel\SKILL.md"
if (Test-Path $localSkill) {
  $SkillsSrc = Join-Path (Get-Location) "skills"
  Write-Host "Origen: copia local del repositorio."
} else {
  $tmp = Join-Path $env:TEMP ("timonel-" + [guid]::NewGuid().ToString("N"))
  New-Item -ItemType Directory -Path $tmp | Out-Null
  $zip = Join-Path $tmp "timonel.zip"
  Write-Host "Descargando Timonel desde GitHub..."
  Invoke-WebRequest -Uri "https://codeload.github.com/$Repo/zip/refs/heads/$Branch" -OutFile $zip
  Expand-Archive -Path $zip -DestinationPath $tmp
  $SkillsSrc = Join-Path $tmp "Timonel-$Branch\skills"
}

foreach ($t in $targets) {
  $dest = if ($Dir -ne "") { $Dir } else { Get-Dest $t }
  New-Item -ItemType Directory -Path $dest -Force | Out-Null
  $timonelDest = Join-Path $dest "timonel"
  if (Test-Path $timonelDest) { Remove-Item -Recurse -Force $timonelDest }
  Copy-Item -Recurse (Join-Path $SkillsSrc "timonel") $timonelDest
  $n = 0
  foreach ($skill in Get-ChildItem -Directory $SkillsSrc) {
    if ($skill.Name -eq "timonel") { continue }
    $skillDest = Join-Path $dest $skill.Name
    if (Test-Path $skillDest) { Remove-Item -Recurse -Force $skillDest }
    Copy-Item -Recurse $skill.FullName $skillDest
    $n++
  }
  Write-Host "Instalado en: $dest (skill timonel + $n skills)"
}

Write-Host ""
Write-Host "Timonel instalado con sus 246 skills. Pídele a tu IA: «usa la skill timonel para desarrollar este proyecto»."
