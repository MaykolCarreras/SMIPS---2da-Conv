#!/usr/bin/env bash
# Abre un circuito en Logisim Evolution 5.0.0 con la ruta de Questa ya configurada.
# Uso: bash open.sh                  -> circuit/smips.circ
#      bash open.sh otro.circ        -> otro circuito
set -euo pipefail
dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
circ="$(realpath "${1:-$dir/circuit/smips.circ}")"
jar="${LOGISIM_JAR:-}"
if [ -z "$jar" ]; then
  for candidato in \
    /snap/logisim-evolution-snapcraft/current/jar/logisim-evolution.jar \
    /usr/share/java/logisim-evolution/logisim-evolution.jar \
    /usr/share/java/logisim-evolution.jar \
    /usr/local/share/java/logisim-evolution.jar; do
    [ -f "$candidato" ] && jar="$candidato" && break
  done
fi
[ -z "$jar" ] && { echo "No se encontro el JAR de Logisim; define LOGISIM_JAR" >&2; exit 1; }
questa="${QUESTA_BIN:-$HOME/altera/25.1std/questa_fse/bin}"
java="java"
[ -x "$HOME/.local/jdk-21/bin/java" ] && java="$HOME/.local/jdk-21/bin/java"
exec "$java" --class-path "$jar" "$dir/tools/OpenCircuit.java" "$circ" "$questa"
