#!/bin/bash
# Remove o Foca: curl -fsSL https://raw.githubusercontent.com/rafaelcesartec/foca-releases/main/uninstall.sh | bash
# Para testar: FOCA_APPS_DIR=<pasta> e FOCA_BIN_DIR=<pasta>.
set -euo pipefail

apps=${FOCA_APPS_DIR:-/Applications}
bin=${FOCA_BIN_DIR:-$HOME/.local/bin}

if pgrep -f "Foca.app/Contents/MacOS/Foca" >/dev/null; then
  osascript -e 'quit app "Foca"' >/dev/null 2>&1 || true
  sleep 2
fi

# Sem barra no fim: se for o link do Homebrew, só o link some.
rm -rf "$apps/Foca.app" "$HOME/Applications/Foca.app" "$bin/foca"
echo "Foca removed."

# Lê do terminal, porque via curl | bash a entrada padrão é o próprio script.
if [ -d "$HOME/Movies/Foca" ]; then
  read -r -p "Also delete your recordings in ~/Movies/Foca? [y/N] " answer </dev/tty || answer=n
  if [ "$answer" = y ]; then rm -rf "$HOME/Movies/Foca"; echo "Recordings deleted."; else echo "Recordings kept."; fi
fi
