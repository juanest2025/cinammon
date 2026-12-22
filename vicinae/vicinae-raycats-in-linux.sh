#!/usr/bin/env bash

set -euo pipefail

URL="https://vicinae.com/install"

echo "=== Gestor de Vicinae ==="
echo "1) Instalar o actualizar Vicinae"
echo "2) Desinstalar Vicinae"
echo "3) Salir"
echo ""
read -rp "Elige una opción [1-3]: " opcion

case "$opcion" in
1)
	echo "Ejecutando instalación..."
	curl -fsSL "$URL" | bash
	;;
2)
	echo "Ejecutando desinstalación..."
	curl -fsSL "$URL" | bash -s -- --uninstall
	;;
3)
	echo "Saliendo."
	exit 0
	;;
*)
	echo "Opción no válida."
	exit 1
	;;
esac
