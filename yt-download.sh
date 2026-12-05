#!/bin/bash

# Función mostrar opciones
mostrar_formatos() {
  echo "Mostrando los formatos de vídeo/audio disponibles..."
  yt-dlp --no-playlist --list-formats "$enlace_youtube"
}

# Función para descargar el video con parámetros
descargar_video() {
  parametros="${parametro1}+${parametro2}"
  echo "Descargando el vídeo con el formato: $parametros"
  yt-dlp --no-playlist -f "$parametros" "$enlace_youtube"
  exit 0
}

# Función para descargar el video con subtítulos
descargar_video_sub() {
  parametros="${parametro1}+${parametro2}"
  echo "Descargando el vídeo con subtítulos y el formato: $parametros"
  yt-dlp --no-playlist --write-subs --write-auto-subs --sub-lang en -f "$parametros" "$enlace_youtube"
  exit 0
}

# Función para mostrar las opciones
mostrar_opciones() {
  echo "Opciones:"
  echo "1. Parámetros de descarga de vídeo"
  echo "2. Descarga de vídeo"
  echo "3. Descarga de vídeo con subtítulos"
  echo "4. Salir"
  read -p "Selecciona una opción: " opcion
}

# Función principal
main() {
  read -p "Introduce el enlace de YouTube: " enlace_youtube

  while true; do
    mostrar_opciones
    case $opcion in
      1)
        mostrar_formatos
        ;;
      2)
        read -p "Introduce el primer parámetro para la descarga de vídeo: " parametro1
        read -p "Introduce el segundo parámetro para la descarga de vídeo: " parametro2
        descargar_video
        ;;
      3)
        read -p "Introduce el primer parámetro para la descarga de vídeo: " parametro1
        read -p "Introduce el segundo parámetro para la descarga de vídeo: " parametro2
        descargar_video_sub
        ;;
      4)
        exit 0
        ;;
      *)
        echo "Opción no válida."
        ;;
    esac
  done
}

# Ejecutar la función principal
main
