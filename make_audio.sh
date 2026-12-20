#!/bin/bash
# Запустите в папке, где лежат ваши mp3 (001_Аль_Фатиха.mp3, 002_2.mp3 ...):
#   bash make_audio.sh
# Создаст папку audio/ с файлами 001.mp3 ... 114.mp3.
# Файлы больше 90 МБ (сейчас это 002) сжимаются, чтобы влезли на GitHub (лимит 100 МБ на файл).
mkdir -p audio
for f in [0-9][0-9][0-9]*.mp3; do
  [ -e "$f" ] || continue
  n=${f:0:3}
  size=$(wc -c < "$f")
  if [ "$size" -gt 90000000 ]; then
    if command -v ffmpeg >/dev/null; then
      ffmpeg -y -loglevel error -i "$f" -vn -ac 1 -b:a 56k "audio/$n.mp3" && echo "$n  сжат   <- $f"
    else
      echo "$n  ПРОПУЩЕН (нужен ffmpeg: brew install ffmpeg) <- $f"
    fi
  else
    cp "$f" "audio/$n.mp3" && echo "$n  скопирован <- $f"
  fi
done
echo "Готово: $(ls audio | wc -l) из 114 файлов в папке audio/"
