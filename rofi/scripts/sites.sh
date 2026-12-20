#!/bin/bash

#0.CARGAR LA BASE DE DATOS
source "$HOME/.config/rofi/scripts/base_datos.sh"

selection=$(printf "%s\n" "${!sites[@]}" | sort |
	rofi -dmenu -i -p "Sitios:")

if [ -n "$selection" ]; then

	# 1. SITIOS GUARDADOS
	if [[ -v "sites[$selection]" ]]; then

		case "$selection" in
		"Correo UdeA" | "Ude@" | "Matricula" | "UdeA Drive" | "Ingeni@" | "Zoom - Algebra lineal" | "Zoom - Calculo integral" | "Zoom - Fisica Mecanica" | "Zoom - Ingles V")
			google-chrome-stable "${sites[$selection]}" &
			;;

		"XVideos" | "Pornhub")
			brave-browser --tor "${sites[$selection]}" &
			;;

		*)
			xdg-open "${sites[$selection]}" &
			;;
		esac

	# 2. ABRIR URL DIRECTA
	elif [[ "$selection" =~ ^https?:// ]]; then

		xdg-open "$selection" &

	# 3. BUSQUEDA AUTOMATICA EN GOOGLE
	else

		query=$(python3 -c \
			'import sys, urllib.parse; print(urllib.parse.quote_plus(sys.argv[1]))' \
			"$selection")

		xdg-open "https://www.google.com/search?q=$query" &
	fi
fi
