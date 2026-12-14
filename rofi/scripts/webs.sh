#!/bin/bash

declare -A sites=(
	[" Whatsapp"]="https://web.whatsapp.com/"
	[" Facebook"]="https://www.facebook.com"
	[" Instagram"]="https://www.instagram.com/"
	[" YouTube"]="https://www.youtube.com"
	["Bilibili china"]="https://www.bilibili.com/"
	["Bilibili world"]="https://www.bilibili.tv/en"
	["Discoard"]="https://discord.com/channels/@me"
	["Twitch"]="https://www.twitch.tv/"
	["Kick"]="https://kick.com/"
	["TikTok"]="https://www.tiktok.com/es-419/"
	["Unixporn"]="https://www.reddit.com/r/unixporn/"
	["Duolingo"]="https://es.duolingo.com/learn"
	["Gato"]="https://www.tiktok.com/@ghoshtv?_r=1&_t=ZS-99Pgkvj68rB"
	[" GitHub"]="https://github.com/juanest2025"
	["nop 51Hub china"]="https://51hub.com/"
	["La.movie"]="https://lamovie.org/"
	["Tioplus.app"]="https://tioplus.app/"
	["luminamovie.netlify.app"]="https://luminamovie.netlify.app/"
	["soap2day"]="https://ww25.soap2day.day/"
	["How to use vim 2027"]="https://www.youtube.com/watch?v=Td3lvTs7d7k"
	["Cuevana 1"]="https://cuevana8.net/"
	["Cuevana 2"]="https://lacuevana.org/"
	["Cuevana 3"]="https://cuevanapro.org/"
	["Goojara"]="https://ww1.goojara.to/ejdWP7"
	["Flathub"]="https://flathub.org/es"
	["stealth master"]="https://www.youtube.com/playables/UgkxAa2Gygx3bQRx4kOraVwUFW_3mO1tH0h5"
	["Weak hero class kdrama"]="https://doramasflix.in/doramas-online/weak-hero-class-1"
	["Academia Militar de Arsenal c-drama"]="https://www.doramasyt.com/dorama/academia-militar-de-arsenal-sub-espanol"
	["kimcartoon"]="https://kimcartoon.com.co/"
	["Global chinese learning platform"]="https://global.chinese-learning.cn/#/web"
	["Rice quickshell in wayland"]="https://www.youtube.com/watch?v=MRQxAxJ_APw&t=10s"
	["Aprende quickshell tony"]="https://tonybtw.com/tutorial/quickshell/"
	["Miraculos.to"]="https://miraculous.to/en/"
	["Ladyblognews"]="https://ladyblognews.com/"
	["Claude AI"]="https://claude.ai/new"
	["ChatGPT"]="https://chatgpt.com/"
	["Mistral AI"]="https://chat.mistral.ai/work"
	["DeepSeek"]="https://chat.deepseek.com/"
	["Kimi K3"]="https://www.kimi.ai/"
	["Qwen AI"]="https://chat.qwen.ai/"
	["Yunbao AI"]="https://yuanbao.tencent.com/chat"
	["Grok AI"]="https://grok.com/"
	["Gemini"]="https://gemini.google.com/app"
	["NotebookLM"]="https://notebook.google.com/?icid=home_maincta&pli=1"
	["Dola AI"]="https://www.dola.com/chat"
	["Duck AI"]="https://duck.ai/chat?ia=chat&duckai=1"
	["Meta.AI"]="https://meta.ai/"
	["Copilot AI"]="https://copilot.com/chat?fromcode=cmmlf487uwy&es=Click&redirfrom=userTypeCookie&redirfrom=cosmicRingCookie"
	["Sesame"]="https://app.sesame.com"
	["Temu"]="https://www.temu.com/"
	["Tioanime"]="https://tioanime.com/"
	["Tiohentai"]="https://tiohentai.com/"
	["anime-jl"]="https://www.anime-jl.net/"
	["AnimeAV1"]="https://animeav1.com/"
	["latanime"]="https://latanime.org/"
	["Hentaila"]="https://hentaila.com/hub"
	["hentai-jl"]="https://hentaijl.com/"
	["hentaidbs"]="https://hentaidbs.com/"
	["la presencia pelicula de aliens"]="https://cuevana8.net/pelicula/proximity"
	["Second brain bakcup nube"]="https://drive.google.com/drive/folders/16F0-RuzyvwSxC-80KTyN0l26viPgR3W"
	["uncensoredhentai"]="https://uncensoredhentai.xxx/"
	["Latinohentai.vip"]="https://latinohentai.vip/"
	["JKanimes"]="https://jkanime.net/"
	["hentaiJK"]="https://hentaijk.com/"
	["Pro bono kdrama sordos"]="https://doramasflix.in/doramas-online/pro-bono"
	["Escuadron letal - Jackie Chan"]="https://lacuevana.org/pelicula/escuadron-letal-pOO4aN"
	["Plan en familia 1"]="https://cine-calidad.mx/pelicula/plan-en-familia/"
	["Plan en familia 2"]="https://cine-calidad.mx/pelicula/plan-en-familia-2/"
	["Comando kill"]="https://lamovie.org/peliculas/comando-kill-2016/"
	["Bancolombia"]="https://svpersonas.apps.bancolombia.com/autenticacion"
	["Search Pirate"]="https://search.brave.com/"
	["Google"]="https://www.google.com/"
	["Perplexity"]="https://www.perplexity.ai/"
	["󰊫 Gmail"]="https://mail.google.com"
	["Google Photos"]="http://photos.google.com/"
	["Correo UdeA"]="https://mail.google.com/mail/u/0/#inbox"
	["Ude@"]="https://udearroba.udea.edu.co/internos/login/index.php"
	["Ingeni@"]="https://virtualingenieriaudea.co/"
	["UdeA Drive"]="https://drive.google.com/drive/my-drive"
	["Music drive"]="https://drive.google.com/drive/folders/16nFllZtMlWUqhhrhAHc3fo7fZKWPWxIk"
	["Drive"]="https://drive.google.com/drive/my-drive"
	["Scrips backup"]="https://drive.google.com/drive/folders/1ZQNW6ZgKXnub-Us-pOPACplnM5SbDhPB"
	["fedora configs"]="https://drive.google.com/drive/folders/1xFRmIXrg7feNLjVAxdFB-JyCPc2kB1wo"
	["Carpeta Motivational letter"]="https://drive.google.com/drive/folders/1rpgzlln3ltxtsXz3OfXqvy-9sHPrl46A?usp=sharing"
	["Motivational letter"]="https://docs.google.com/document/d/1_MNQVCIHd5s1tKJvONOyUB1UQkkzL_RaIPIouIBShGI/edit?usp=sharing"
	["Calendar"]="https://calendar.google.com/calendar/u/0/r"
	["Meet.google"]="https://meet.google.com/landing"
	["Monkeytype"]="https://monkeytype.com/"
	["Google Maps"]="https://maps.google.com/"
	["Google earth"]="https://earth.google.com/web/@0,0,0a,22251752.77375655d,35y,0h,0t,0r/data=CgRCAggBOgMKATBCAggASg0I____________ARAA"
	["cinecalidad.mx"]="https://cine-calidad.mx/"
	["sabuesos serie"]="https://lamovie.org/series/sabuesos-2023/"
	["Percy jackson y los dioses del olimpo"]="https://lamovie.org/series/percy-jackson-y-los-dioses-del-olimpo-2023/"
	["vampire serie: eternally yours"]="https://9jarocks.net/videodownload/eternally-yours-season-1-id413552.html"
	["Registo clases Universidad"]="https://docs.google.com/spreadsheets/d/1FC7W_-hErSNBsY0piSoW-PuWROAZ5RvRkxc0qjY10fc/edit?usp=sharing"
	["History of Engineering"]="https://docs.google.com/document/d/1w2sU__RWZxfhUSgmX_0MkIvpuQ_umPmc1IF8DyURcHo/edit?tab=t.0"
	["Love Next Door 1"]="https://www.doramasyt.com/dorama/amor-en-la-puerta-de-al-lado-latino-sub-espanol"
	["Love Next Door 2"]="https://doramasflix.in/doramas-online/love-next-door"
	["Entre pasos: en busca de un sueño kdrama"]="https://doramasflix.in/doramas-online/between-steps"
	["Love in disguise"]="https://doramasflix.in/doramas-online/love-in-disguise"
	["Extraordinary Attorney Woo"]="https://doramasflix.in/doramas-online/extraordinary-attorney-woo"
	["My lovely liar"]="https://www.doramasyt.com/dorama/my-lovely-liar-sub-espanol"
	["It's ok not to be ok"]="https://www.doramasyt.com/dorama/its-okay-to-not-be-okay-sub-espanol"
	["King the land"]="https://www.doramasyt.com/dorama/king-the-land-latino-sub-espanol"
	["La reina de las lagrimas"]="https://www.doramasyt.com/dorama/la-reina-de-las-lagrimas-latino-sub-espanol"
	["Twenty-Five, Twenty-One"]="https://www.doramasyt.com/dorama/twenty-five-twenty-one-sub-espanol"
	["Amor entre lineas"]="https://www.doramasyt.com/dorama/amor-entre-lineas-latino-sub-espanol"
	["Un novio por suscripcion"]="https://www.doramasyt.com/dorama/un-novio-por-suscripcion-latino-sub-espanol"
	["Bon appetit mangestad"]="https://www.doramasyt.com/dorama/bon-appetit-majestad-latino-sub-espanol"
	["Queen of Divorce"]="https://www.doramasyt.com/dorama/queen-of-divorce-sub-espanol"
	["Nos vemos en la oficina"]="https://www.doramasyt.com/dorama/nos-vemos-en-la-oficina-latino-sub-espanol"
	["Cashman"]="https://tioplus.app/serie/cashman"
	["Muertos de amor"]="https://doramasflix.in/doramas-online/spooky-in-love"
	["Amor en el laboratorio"]="https://www.doramasyt.com/dorama/amor-en-el-laboratorio-latino-sub-espanol"
	["Tastefully Yours/el sabor de lo nuesto"]="https://doramasflix.in/doramas-online/tastefully-yours"
	["Acaramelados/our stiky love fav 1"]="https://www.doramasyt.com/dorama/acaramelados-latino-sub-espanol"
	["Acaramelados/our stiky love fav 2"]="https://doramasflix.in/doramas-online/our-sticky-love"
	["Perfect marrige revenge fav kdrama baby "]="https://doramasflix.in/doramas-online/our-sticky-love"
	["Un amor tan hermoso fav kdrama "]="https://www.doramasyt.com/dorama/un-amor-tan-hermoso-latino-sub-espanol"
	["Love is sweet fav"]="https://www.doramasyt.com/dorama/love-is-sweet-sub-espanol"
	["Love song in winter fav"]="https://www.doramasyt.com/dorama/love-song-in-winter-sub-espanol"
	["El encuantro fav"]="https://www.doramasyt.com/dorama/encounter-latino-sub-espanol"
	["Steven Universe"]="https://myflixerz.day/episodes/steven-universe-season-1-episode-1/"
	["Dragon striker"]="https://lamovie.org/series/dragon-striker-2026/"
	["Seven heveans a-vatar"]="https://lamovie.org/series/avatar-los-siete-refugios-2026/"
	["Big hero 6 series"]="https://myflixerz.day/episodes/big-hero-6-the-series-season-2-episode-2/"
	["El genio y los deseos"]="https://www.doramasyt.com/dorama/el-genio-y-los-deseos-genie-make-a-wish-latino-sub-espanol"
	["La reina de la confianza"]="https://tioplus.app/serie/la-reina-de-la-confianza"
	["Lovely runner"]="https://www.doramasyt.com/dorama/corredora-encantadora-latino-sub-espanol"
	["Ski into love"]="https://www.doramasyt.com/dorama/ski-into-love-sub-espanol"
	["Love Reset fav"]="https://www.doramasyt.com/dorama/love-reset-sub-espanol"
	["XVideos"]="https://www.xvideos.com/"
	["Pornhub"]="https://es.pornhub.com/"
	["My with superman S3"]="https://myflixerz.day/series/my-adventures-with-superman-eurbg/"
	["Google Docs"]="https://docs.new"
	["Google slides"]="https://slides.new"
	["veranimenija"]="https://veranime.ninja/"
	["Sway Dotfiles"]="https://github.com/juanest2025/Fedora_sway"
	["japanese subjav nop"]="https://supjav.com/category/maker/switch?sort=views"
	["Modelgalore nop"]="https://www.modelgalore.com/?t=1000&utm_source=code.21wiz.com"
	["Love scenery"]="https://www.doramasyt.com/dorama/love-scenery-sub-espanol"
	["Fireworks of my heart"]="https://www.doramasyt.com/dorama/fireworks-of-my-heart-sub-espanol"
	["Los 4 fantasticos 2025"]="https://lamovie.org/peliculas/los-4-fantasticos-primeros-pasos-2025/"
	["My mini mart"]="https://www.youtube.com/playables/Ugkxto-OwJZo4rm8Xl2Nj3K403nHlYThf-sr"
	["Aquarium Land"]="https://www.youtube.com/playables/UgkxwgDLkWx1arqo3OTf3msG3XHtU9JTIf1k"
	["Decor life"]="https://www.youtube.com/playables/UgkxW0zdrtok4czk5IE1sj4MTiaFk45aHfwF"
	["Simulacion de evolucion"]="https://www.youtube.com/playables/UgkxxJFnJx0jogPkEtc1bICU4EL2rbUW8kE5"
	["Mi adorable demonio"]="https://www.doramasyt.com/dorama/mi-adorable-demonio-latino-sub-espanol"
	["Amor de mentira Fav"]="https://www.doramasyt.com/dorama/amor-de-mentira-latino-sub-espanol"
	["Monthly Magazine Home Fav"]="https://www.doramasyt.com/dorama/monthly-magazine-home-sub-espanol"
	["La Sonrisa Se Ha Ido De Tus Ojos Fav"]="https://www.doramasyt.com/dorama/la-sonrisa-se-ha-ido-de-tus-ojos-latino-sub-espanol"
	["Love Reset Fav"]="https://www.doramasyt.com/dorama/love-reset-sub-espanol"
	["Teach you a lesson"]="https://doramasflix.in/doramas-online/teach-you-a-lesson"
	["Beso dinamita"]="https://www.doramasyt.com/dorama/beso-dinamita-latino-sub-espanol"
	["Belleza verdadera"]="https://www.doramasyt.com/dorama/true-beauty-sub-espanol"
	["El amor es como un chachacha"]="https://www.doramasyt.com/dorama/el-amor-es-como-el-chachacha-sub-espanol"
	["W-hats wrong with sercretary kim"]="https://www.doramasyt.com/dorama/whats-wrong-with-secretary-kim-sub-espanol"
	["Mi nemesis con aires de grandeza"]="https://www.doramasyt.com/dorama/mi-nemesis-con-aires-de-realeza-latino-sub-espanol"
	["Propuesta laboral fav romance"]="https://www.doramasyt.com/dorama/propuesta-laboral-a-business-proposal-latino-sub-espanol"
	["House of the dragon"]="https://lamovie.org/series/house-of-the-dragon-2022/"
	["Word"]="https://word.cloud.microsoft/"
	["El mentalista"]="https://tioplus.app/serie/el-mentalista"
	["Power Point"]="https://powerpoint.cloud.microsoft/"
	["Base Datos Profesoes Materias"]="https://ayudame2.udea.edu.co/php_mares/do.php?app=pub_cuposprog"
	["Oferta academica"]="https://matricula.udea.edu.co/index.php"
	["Matricula"]="https://matricula.udea.edu.co/index.php"
	["Cambiar autentificacion udea email"]="https://www.udea.edu.co/wps/portal/udea/web/generales/interna/asSomosUdeA/empleados/asContenidos/asListado/Doble-Autenticacion?utm_source=brevo&utm_medium=email&utm_campaign=Ser%20Estudiante%20UdeA%20-%20Pregrado%20%20Ed%20144&utm_id=1853"
	["Jurassic World Chaos Theory english"]="https://myflixerz.day/series/jurassic-world-chaos-theory-28pgm/"
	["Ilovepdf"]="https://www.ilovepdf.com/es"
	["Zoom - Algebra lineal"]="https://udearroba.zoom.us/j/94451769492?uname=JUAN%20ESTEBAN%20VELEZ%20HINCAPIE#success"
	["Zoom - Calculo integral"]="https://udearroba.zoom.us/j/95441635988?uname=JUAN%20ESTEBAN%20VELEZ%20HINCAPIE#success"
	["Zoom - Fisica Mecanica"]="https://udearroba.zoom.us/j/99982358988?uname=JUAN%20ESTEBAN%20VELEZ%20HINCAPIE#success"
	["Zoom - Ingles V"]="https://udea.zoom.us/j/97057341996#success"
	["Zendokai"]="https://www.youtube.com/@SendokaiChampions/playlists"
	["Sirens la serie fav"]="https://lamovie.org/series/siren-2018/"
	["full"]=""
)

selection=$(printf "%s\n" "${!sites[@]}" | sort |
    rofi -dmenu -i -p "Sitios:")

if [ -n "$selection" ]; then

    # 1. SITIOS GUARDADOS --app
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

    # 2. ABRIR URL DIRECTA COMO APLICACION --app
    elif [[ "$selection" =~ ^https?:// ]]; then

        brave-browser --new-window --app="$selection" &

    # 3. BUSQUEDA AUTOMATICA EN GOOGLE --app
    else

        query=$(python3 -c \
            'import sys, urllib.parse; print(urllib.parse.quote_plus(sys.argv[1]))' \
            "$selection")

        search_url="https://www.google.com/search?q=$query"

        brave-browser --new-window --app="$search_url" &
    fi

fi

