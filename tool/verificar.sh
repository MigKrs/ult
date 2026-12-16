#!/usr/bin/env bash
# Verificación local del kit de arranque: dependencias, análisis y pruebas.
#
# Uso:
#   ./tool/verificar.sh
#
# Requiere Flutter 3.41.1 / Dart 3.11 en el PATH. Si el SDK está en otra ruta,
# define la variable FLUTTER (por ejemplo, FLUTTER=/ruta/a/flutter/bin/flutter).
# No necesita google-services.json ni conexión a Firebase: las pruebas son
# smoke tests sin Firebase.
set -euo pipefail

FLUTTER="${FLUTTER:-flutter}"
cd "$(dirname "$0")/.."

echo "==> SDK"
"$FLUTTER" --version --no-version-check 2>/dev/null | head -n 1 || true

echo "==> 1/3 flutter pub get"
"$FLUTTER" pub get

echo "==> 2/3 flutter analyze"
"$FLUTTER" analyze

echo "==> 3/3 flutter test"
"$FLUTTER" test

echo "Verificación completada: análisis sin observaciones y pruebas en verde."
