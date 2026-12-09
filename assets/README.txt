Poné acá los dos archivos del recorrido:
- recorrido.mp4        (version de escritorio, 1920px de ancho)
- recorrido-mobile.mp4 (version liviana para mobile, 1280px de ancho)

Comandos de ffmpeg sugeridos (sin audio, un keyframe por cuadro para que el scroll scrubee sin saltos):

ffmpeg -i ORIGINAL.mov -vf "scale=1920:-2" -an -g 1 -pix_fmt yuv420p -c:v libx264 -crf 20 -preset slow -movflags +faststart assets/recorrido.mp4

ffmpeg -i ORIGINAL.mov -vf "scale=1280:-2" -an -g 1 -pix_fmt yuv420p -c:v libx264 -crf 23 -preset slow -movflags +faststart assets/recorrido-mobile.mp4

Si el archivo de escritorio queda muy pesado, bajar resolucion (1600px) o acortar duracion antes de volver a exportar.
