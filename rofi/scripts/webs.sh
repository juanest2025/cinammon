#!/bin/bash

#0. CARGAR LA BASE DE DATOS
DB_FILE="$HOME/.config/rofi/scripts/base_datos.sh"
source "$DB_FILE"

#1. MOSTRAR SITIOS
selection=$(
	{
		printf "%s\n" "${!sites[@]}" | sort
		printf "%s\n" "+ Add new site "
		printf "%s\n" "- Delete sites"
	} | rofi -dmenu -i -p "Sitios:"
)

if [ -n "$selection" ]; then

	#2. SITIOS GUARDADOS --app
	if [[ -v "sites[$selection]" ]]; then

		case "$selection" in
		"Correo UdeA" | "Ude@" | "Matricula" | "UdeA Drive" | "Ingeni@" | "Zoom - Algebra lineal" | "Zoom - Calculo integral" | "Zoom - Fisica Mecanica" | "Zoom - Ingles V")
			google-chrome-stable --app="${sites[$selection]}" &
			;;

		"XVideos" | "Pornhub")
			brave-browser --tor "${sites[$selection]}" &
			;;

		*)
			brave-browser --app="${sites[$selection]}" &
			;;
		esac

	#3. ABRIR URL DIRECTA COMO APLICACION --app
	elif [[ "$selection" =~ ^https?:// ]]; then

		brave-browser --new-window --app="$selection" &

	#4. BUSQUEDA AUTOMATICA EN GOOGLE --app
	elif [[ "$selection" != "+ Add new site " && "$selection" != "- Delete sites" ]]; then

		query=$(python3 -c '
import sys
from urllib.parse import urlencode
print(urlencode({"q": sys.argv[1]}))
' "$selection")

		search_url="https://www.google.com/search?$query"

		brave-browser --new-window --app="$search_url" &

	fi
fi

#5. AÑADIR NUEVO SITIO A LA BASE DE DATOS
if [[ "$selection" == "+ Add new site " ]]; then

	name=$(printf '\n' | rofi -dmenu -p "Nombre:")

	if [[ -z "$name" ]]; then
		exit 0
	fi

	url=$(printf '\n' | rofi -dmenu -p "URL:")

	if [[ -z "$url" ]]; then
		exit 0
	fi

	#VALIDAR URL
	if [[ ! "$url" =~ ^https?:// ]]; then
		notify-send "Error" "URL no válida"
		exit 1
	fi

	#EVITAR DUPLICADOS
	if [[ -v "sites[$name]" ]]; then
		notify-send "Error" "El sitio ya existe"
		exit 1
	fi

	#GUARDAR EN BASE DE DATOS
	python3 - "$DB_FILE" "$name" "$url" <<'PY'
import sys
import re

file, name, url = sys.argv[1:]

with open(file, "r", encoding="utf-8") as f:
    content = f.read()

entry = f'\t["{name}"]="{url}"\n'

content = re.sub(
    r'(?m)^[ \t]*\)',
    lambda m: entry + m.group(),
    content,
    count=1
)

with open(file, "w", encoding="utf-8") as f:
    f.write(content)
PY

	#NOTIFICACIÓN
	notify-send "Sitio añadido" "$name guardado correctamente."

fi

#6. ELIMINAR SITIO DE LA BASE DE DATOS
if [[ "$selection" == "- Delete sites" ]]; then

	site_to_delete=$(
		printf "%s\n" "${!sites[@]}" | sort |
			rofi -dmenu -i -p "Eliminar sitio:"
	)

	if [[ -n "$site_to_delete" ]]; then

		confirmation=$(
			printf "No\nYes\n" |
				rofi -dmenu -i -p "¿Eliminar $site_to_delete?"
		)

		if [[ "$confirmation" == "Yes" ]]; then

			python3 - "$DB_FILE" "$site_to_delete" <<'PY'
import sys

file, name = sys.argv[1:]

with open(file, "r", encoding="utf-8") as f:
    lines = f.readlines()

prefix = f'["{name}"]='

new_lines = [
    line for line in lines
    if not line.lstrip().startswith(prefix)
]

with open(file, "w", encoding="utf-8") as f:
    f.writelines(new_lines)
PY

			notify-send "Sitio eliminado" "$site_to_delete eliminado correctamente."

		fi
	fi
fi
