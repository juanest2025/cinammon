
#!/bin/bash

# ==========================================
# BASE DE DATOS
# ==========================================

declare -A sites=(
    ["Ude@"]="https://udearroba.udea.edu.co/internos/my/"
    ["Ingeni@"]="https://virtualingenieriaudea.co/my/"
    ["Calculo integral"]="https://udearroba.udea.edu.co/internos/course/view.php?id=26948"
    ["Fisica Mecanica"]="https://udearroba.udea.edu.co/internos/course/view.php?id=26186"
    ["Ingles V"]="https://virtualingenieriaudea.co/course/view.php?id=4969"
    ["Algebra lineal"]="https://udearroba.udea.edu.co/internos/course/view.php?id=27000"
    ["Classroom Fisica"]="https://classroom.google.com/c/ODc0MzgwMTMwMTMy"
    ["Drive Ingles"]="https://udeaeduco-my.sharepoint.com/shared?listurl=https%3A%2F%2Fudeaeduco%2Dmy%2Esharepoint%2Ecom%2Fpersonal%2Faracelly%5Fospina%5Fudea%5Fedu%5Fco%2FDocuments&e=5%3Abb3aac9a086840b9859382a8c185882f&sharingv2=true&fromShare=true&at=9&id=%2Fpersonal%2Faracelly%5Fospina%5Fudea%5Fedu%5Fco%2FDocuments%2F2026%2D2%20EforE%20students%2FEnglish%20V%2FGroup%2018%20%2D%202026%2D2&FolderCTID=0x012000A5F08FC96EEC3B468C71B876883C6992"
    ["OneDrive Ingles"]="https://udeaeduco-my.sharepoint.com/"
    ["Carpeta Presentacion Profesional profile"]="https://drive.google.com/drive/folders/1udqOb8UD6zzgAKWqZV-OOza8nkxCr39B?usp=sharing"
    ["Presentacion Profesional profile"]="https://drive.google.com/file/d/1mQsNVn0c3d04YML9xMvHisWvMjEqgGh3/view?usp=sharing"
    ["Carpeta Motivational letter"]="https://drive.google.com/drive/folders/1rpgzlln3ltxtsXz3OfXqvy-9sHPrl46A?usp=sharing"
    ["Motivational letter"]="https://docs.google.com/document/d/1_MNQVCIHd5s1tKJvONOyUB1UQkkzL_RaIPIouIBShGI/edit?usp=sharing"
    ["Quiz4bono alg-lineal"]="https://udearroba.udea.edu.co/internos/mod/quiz/view.php?id=2815290"
    ["Quiz4 fisica"]="https://classroom.google.com/c/ODc0MzgwMTMwMTMy"
    ["Parcial ingles reading"]="https://virtualingenieriaudea.co/mod/quiz/view.php?id=877209"
    ["Quiz4 calc-integral"]="https://udearroba.udea.edu.co/internos/course/view.php?id=26948&section=21#tabs-tree-start"
    ["notas academicas"]="https://www.udea.edu.co/wps/myportal/udea/web/inicio/somos-udea/estudiantes/vida-academica/Contenido/asMenuLateral/notas-academicas#Z7_NQ5E12C0LORV00AMM9F770HFC1"
    ["Cambiar autentificacion udea email"]="https://www.udea.edu.co/wps/portal/udea/web/generales/interna/asSomosUdeA/empleados/asContenidos/asListado/Doble-Autenticacion?utm_source=brevo&utm_medium=email&utm_campaign=Ser%20Estudiante%20UdeA%20-%20Pregrado%20%20Ed%20144&utm_id=1853"
    ["Correo UdeA"]="https://mail.google.com/mail/u/0/#inbox"
)

# ==========================================
# ABRIR TODAS LAS PÁGINAS
# ==========================================

open_all() {
    google-chrome-stable \
        "https://mail.google.com/mail/u/0/#inbox" \
        "${sites[Ude@]}" \
        "${sites[Algebra lineal]}" \
        "${sites[Calculo integral]}" \
        "${sites[Fisica Mecanica]}" \
        "${sites[Classroom Fisica]}" \
        "${sites[Ingles V]}" \
        "https://www.udea.edu.co/wps/portal/udea/web/inicio" \
        "${sites[Grabaciones ingles]}" \
        "https://udeaeduco-my.sharepoint.com/shared?id=%2Fpersonal%2Faracelly%5Fospina%5Fudea%5Fedu%5Fco%2FDocuments%2F2026%2D2%20EforE%20students%2FEnglish%20V%2FGroup%2018%20%2D%202026%2D2%2FUnit%201%20%2D%20Modules%20and%20Audios&listurl=%2Fpersonal%2Faracelly%5Fospina%5Fudea%5Fedu%5Fco%2FDocuments&viewid=0a05c85d%2D8d6b%2D469e%2Daefa%2D33b93e49ce4e&sharingv2=true&fromShare=true&at=9&FolderCTID=0x012000A5F08FC96EEC3B468C71B876883C6992" &
}

# ==========================================
# MOSTRAR MENÚ
# ==========================================

selection=$(
    {
        printf "%s\n" "${!sites[@]}" | sort
        printf "%s\n" "All subjects UdeA"
        printf "%s\n" " add new site"
        printf "%s\n" " delete sites"
        printf "%s\n" " edit site"
    } | rofi -dmenu -p "Materias: "
)

# ==========================================
# ABRIR SITIOS
# ==========================================

if [[ -n "$selection" ]]; then

    if [[ "$selection" == "All subjects UdeA" ]]; then

        open_all

    elif [[ -v "sites[$selection]" ]]; then

        google-chrome-stable "${sites[$selection]}" &

    fi
fi

# ==========================================
# AÑADIR NUEVO SITIO
# ==========================================

if [[ "$selection" == " add new site" ]]; then

    name=$(printf '\n' | rofi -dmenu -p "Nombre: ")

    if [[ -z "$name" ]]; then
        exit 0
    fi

    url=$(printf '\n' | rofi -dmenu -p "URL: ")

    if [[ -z "$url" ]]; then
        exit 0
    fi

    # VALIDAR URL
    if [[ ! "$url" =~ ^https?:// ]]; then
        notify-send "Error" "URL no válida"
        exit 1
    fi

    # EVITAR DUPLICADOS
    if [[ -v "sites[$name]" ]]; then
        notify-send "Error" "El sitio ya existe"
        exit 1
    fi

    # GUARDAR EN EL MISMO ARCHIVO
    python3 - "$0" "$name" "$url" <<'PY'
import sys
import re

file, name, url = sys.argv[1:]

with open(file, "r", encoding="utf-8") as f:
    content = f.read()

entry = f'    ["{name}"]="{url}"\n'

content = re.sub(
    r'(?m)^[ \t]*\)',
    lambda m: entry + m.group(),
    content,
    count=1
)

with open(file, "w", encoding="utf-8") as f:
    f.write(content)
PY

    notify-send "Sitio añadido" "$name guardado correctamente."

fi

# ==========================================
# ELIMINAR SITIO
# ==========================================

if [[ "$selection" == " delete sites" ]]; then

    site_to_delete=$(
        printf "%s\n" "${!sites[@]}" | sort |
            rofi -dmenu -p "Eliminar sitio: "
    )

    if [[ -n "$site_to_delete" ]]; then

        confirmation=$(
            printf "No\nYes\n" |
                rofi -dmenu -p "¿Eliminar $site_to_delete? "
        )

        if [[ "$confirmation" == "Yes" ]]; then

            python3 - "$0" "$site_to_delete" <<'PY'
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

# ==========================================
# EDITAR SITIO
# ==========================================

if [[ "$selection" == " edit site" ]]; then

    site_to_edit=$(
        printf "%s\n" "${!sites[@]}" | sort |
            rofi -dmenu -p "Editar sitio: "
    )

    if [[ -n "$site_to_edit" ]]; then

        current_url="${sites[$site_to_edit]}"

        edit_option=$(
            printf "Rename\nEdit URL\n" |
                rofi -dmenu -p "Edit: "
        )

        case "$edit_option" in

        "Rename")

            new_name=$(
                printf '%s\n' "$site_to_edit" |
                    rofi -dmenu -p "New name: "
            )

            if [[ -n "$new_name" ]]; then

                if [[ "$new_name" != "$site_to_edit" && -v "sites[$new_name]" ]]; then
                    notify-send "Error" "Ese nombre ya existe"
                    exit 1
                fi

                confirmation=$(
                    printf "No\nYes\n" |
                        rofi -dmenu -p "¿Guardar nuevo nombre? "
                )

                if [[ "$confirmation" == "Yes" ]]; then

                    python3 - "$0" "$site_to_edit" "$new_name" <<'PY'
import sys
import re

file, old_name, new_name = sys.argv[1:]

with open(file, "r", encoding="utf-8") as f:
    content = f.read()

pattern = r'^([ \t]*)\["' + re.escape(old_name) + r'"\](=)'
replacement = lambda m: m.group(1) + '["' + new_name + '"]' + m.group(2)

content = re.sub(
    pattern,
    replacement,
    content,
    count=1,
    flags=re.MULTILINE
)

with open(file, "w", encoding="utf-8") as f:
    f.write(content)
PY

                    notify-send "Sitio editado" "$site_to_edit ahora se llama $new_name"

                fi
            fi
            ;;

        "Edit URL")

            new_url=$(
                printf '%s\n' "$current_url" |
                    rofi -dmenu -p "New URL: "
            )

            if [[ -n "$new_url" ]]; then

                if [[ ! "$new_url" =~ ^https?:// ]]; then
                    notify-send "Error" "URL no válida"
                    exit 1
                fi

                confirmation=$(
                    printf "No\nYes\n" |
                        rofi -dmenu -p "¿Guardar nueva URL? "
                )

                if [[ "$confirmation" == "Yes" ]]; then

                    python3 - "$0" "$site_to_edit" "$new_url" <<'PY'
import sys
import re

file, name, url = sys.argv[1:]

with open(file, "r", encoding="utf-8") as f:
    content = f.read()

pattern = r'^([ \t]*\["' + re.escape(name) + r'"\]=")[^"]*(")'
replacement = lambda m: m.group(1) + url + m.group(2)

content = re.sub(
    pattern,
    replacement,
    content,
    count=1,
    flags=re.MULTILINE
)

with open(file, "w", encoding="utf-8") as f:
    f.write(content)
PY

                    notify-send "URL actualizada" "$site_to_edit"

                fi
            fi
            ;;

        esac
    fi
fi

