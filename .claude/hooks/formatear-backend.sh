#!/usr/bin/env bash
# Formatea con Prettier el fichero de código del backend recién editado.
set -e

# Claude Code pasa los datos de la herramienta en JSON por stdin
file=$(node -pe 'JSON.parse(fs.readFileSync(0)).tool_input.file_path')
file=${file//\\//} # barras de Windows a barras normales

# Solo código del backend
case "$file" in
  */backend/*.ts | */backend/*.js) ;;
  *) exit 0 ;;
esac

# Desde backend/ para usar su Prettier, su configuración y su .prettierignore
cd "$CLAUDE_PROJECT_DIR/backend"
npx prettier --write "$file"
