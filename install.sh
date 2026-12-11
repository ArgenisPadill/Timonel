#!/usr/bin/env bash
# Timonel — instalador de Timonel y sus 246 skills para cualquier IA con skills.
# Instala todo: la skill timonel y las 246 skills propias, en la carpeta de
# skills de la IA detectada en el equipo.
# Uso:
#   curl -fsSL https://raw.githubusercontent.com/ArgenisPadill/Timonel/main/install.sh | bash
#   curl -fsSL https://raw.githubusercontent.com/ArgenisPadill/Timonel/main/install.sh | bash -s -- --codex
#   ./install.sh [--claude-code|--codex|--gemini|--copilot|--generic|--all] [--dir RUTA]
# Si se ejecuta desde una copia clonada del repo, instala desde los archivos
# locales; si no, descarga el repo desde GitHub. No pide claves ni credenciales.
# Solo descarga del propio repositorio (ArgenisPadill/Timonel).
set -euo pipefail

REPO="ArgenisPadill/Timonel"
BRANCH="main"
TARGETS=""
DEST_DIR=""

while [ $# -gt 0 ]; do
  case "$1" in
    --claude-code) TARGETS="$TARGETS claude-code" ;;
    --codex) TARGETS="$TARGETS codex" ;;
    --gemini) TARGETS="$TARGETS gemini" ;;
    --copilot) TARGETS="$TARGETS copilot" ;;
    --generic) TARGETS="$TARGETS generic" ;;
    --all) TARGETS=" claude-code codex gemini copilot generic" ;;
    --dir) DEST_DIR="$2"; shift ;;
    --dir=*) DEST_DIR="${1#--dir=}" ;;
    -h|--help)
      echo "Uso: install.sh [--claude-code|--codex|--gemini|--copilot|--generic|--all] [--dir RUTA]"
      echo "Sin opciones, detecta la primera IA instalada en este equipo."
      echo "Instala la skill timonel y las 246 skills en la carpeta de skills de la IA."
      echo "Con --dir RUTA, instala todo en RUTA (carpeta de skills)."
      exit 0 ;;
    *) echo "Opción desconocida: $1" >&2; exit 1 ;;
  esac
  shift
done

# Carpeta de skills de cada IA (estándar Agent Skills).
dest_for() {
  case "$1" in
    claude-code) echo "$HOME/.claude/skills" ;;
    codex) echo "$HOME/.codex/skills" ;;
    gemini) echo "$HOME/.gemini/skills" ;;
    copilot) echo "$HOME/.copilot/skills" ;;
    generic) echo "$HOME/.skills" ;;
  esac
}

# Detección automática cuando el usuario no eligió destino.
if [ -z "$TARGETS" ] && [ -z "$DEST_DIR" ]; then
  for t in claude-code codex gemini copilot; do
    base="$(dest_for "$t")"
    parent="$(dirname "$base")"
    if [ -d "$parent" ] || command -v "${t%%-*}" >/dev/null 2>&1; then
      TARGETS="$t"
      break
    fi
  done
  if [ -z "$TARGETS" ]; then
    TARGETS="claude-code"
    echo "No detecté ninguna IA instalada; instalo en la ruta estándar de Claude Code."
    echo "Puedes repetir con --codex, --gemini, --copilot, --generic o --all."
  fi
fi

# Origen: copia local del repo si estamos dentro de él; si no, descarga.
TMPDIR=""
if [ -d "skills/timonel" ]; then
  SKILLS_SRC="skills"
  echo "Origen: copia local del repositorio."
else
  TMPDIR="$(mktemp -d)"
  trap 'rm -rf "$TMPDIR"' EXIT
  echo "Descargando Timonel desde GitHub..."
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL "https://codeload.github.com/$REPO/tar.gz/refs/heads/$BRANCH" -o "$TMPDIR/timonel.tar.gz"
  elif command -v wget >/dev/null 2>&1; then
    wget -qO "$TMPDIR/timonel.tar.gz" "https://codeload.github.com/$REPO/tar.gz/refs/heads/$BRANCH"
  else
    echo "Necesitas curl o wget para descargar el repo." >&2
    exit 1
  fi
  tar -xzf "$TMPDIR/timonel.tar.gz" -C "$TMPDIR"
  SKILLS_SRC="$TMPDIR/Timonel-$BRANCH/skills"
fi

install_one() {
  local base="$1"
  mkdir -p "$base"
  rm -rf "$base/timonel"
  cp -r "$SKILLS_SRC/timonel" "$base/timonel"
  local n=0
  local d name
  for d in "$SKILLS_SRC"/*/; do
    name="$(basename "$d")"
    [ "$name" = "timonel" ] && continue
    rm -rf "$base/$name"
    cp -r "$d" "$base/$name"
    n=$((n + 1))
  done
  echo "Instalado en: $base (skill timonel + $n skills)"
}

if [ -n "$DEST_DIR" ]; then
  install_one "$DEST_DIR"
else
  for t in $TARGETS; do
    install_one "$(dest_for "$t")"
  done
fi

echo ""
echo "Timonel instalado con sus 246 skills. Pídele a tu IA: «usa la skill timonel para desarrollar este proyecto»."
echo "Primero define el objetivo, el alcance y los criterios de aceptación; Timonel hace el resto."
