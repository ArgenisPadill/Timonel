# Timonel — instalador de la skill para Windows (PowerShell).
# Uso (PowerShell):
#   irm https://raw.githubusercontent.com/ArgenisPadill/Timonel/main/install.ps1 | iex
#   .\install.ps1 -Target claude-code
#   .\install.ps1 -Target all
# Destinos: Claude Code (~\.claude\skills\timonel), Codex (~\.codex\skills\timonel),
# Gemini CLI (~\.gemini\skills\timonel), Copilot (~\.copilot\skills\timonel).
# Si se ejecuta desde una copia clonada del repo, instala desde los archivos
# locales; si no, descarga el repo desde GitHub. No pide claves ni credenciales.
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
    "claude-code" { return "$env:USERPROFILE\.claude\skills\timonel" }
    "codex"       { return "$env:USERPROFILE\.codex\skills\timonel" }
    "gemini"      { return "$env:USERPROFILE\.gemini\skills\timonel" }
    "copilot"     { return "$env:USERPROFILE\.copilot\skills\timonel" }
    "generic"     { return "$env:USERPROFILE\.skills\timonel" }
  }
}

if ($Target -eq "auto" -and $Dir -eq "") {
  foreach ($t in @("claude-code", "codex", "gemini", "copilot")) {
    $parent = Split-Path (Split-Path (Get-Dest $t) -Parent) -Parent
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
  $Src = Join-Path (Get-Location) "skills\timonel"
  $AgentsSrc = Join-Path (Get-Location) "agents"
  Write-Host "Origen: copia local del repositorio."
} else {
  $tmp = Join-Path $env:TEMP ("timonel-" + [guid]::NewGuid().ToString("N"))
  New-Item -ItemType Directory -Path $tmp | Out-Null
  $zip = Join-Path $tmp "timonel.zip"
  Write-Host "Descargando Timonel desde GitHub..."
  Invoke-WebRequest -Uri "https://codeload.github.com/$Repo/zip/refs/heads/$Branch" -OutFile $zip
  Expand-Archive -Path $zip -DestinationPath $tmp
  $Src = Join-Path $tmp "Timonel-$Branch\skills\timonel"
  $AgentsSrc = Join-Path $tmp "Timonel-$Branch\agents"
}

foreach ($t in $targets) {
  $dest = if ($Dir -ne "") { $Dir } else { Get-Dest $t }
  if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
  Copy-Item -Recurse $Src $dest
  New-Item -ItemType Directory -Path (Join-Path $dest "agents") -Force | Out-Null
  Copy-Item (Join-Path $AgentsSrc "*.yaml") (Join-Path $dest "agents")
  Write-Host "Instalado en: $dest"
}

Write-Host ""
Write-Host "Timonel instalado. Pídele a tu IA: «usa la skill timonel para dirigir este proyecto»."
