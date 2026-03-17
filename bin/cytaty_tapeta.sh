#!/bin/bash

# Zapewnienie dostępu do sesji D-Bus dla Crona
export DBUS_SESSION_BUS_ADDRESS="unix:path=/run/user/$(id -u)/bus"

# Konfiguracja (używamy pełnych ścieżek)
CYTATY_FILE="/home/deck/bin/cytaty.txt"
BG_IMAGE="/home/deck/Pictures/LOGA/Valve-SteamOS.jpg"
FONT="JetBrainsMono Nerd Font"
TIMESTAMP=$(date +%s)
OUT_FILE="/home/deck/Pictures/wallpaper_cytat_${TIMESTAMP}.jpg"
TMP_EN="/tmp/cytat_en.txt"
TMP_PL="/tmp/cytat_pl.txt"
TMP_AU="/tmp/cytat_au.txt"

# Czyścimy pliki tymczasowe przed startem
rm "$TMP_EN" "$TMP_PL" "$TMP_AU" 2>/dev/null
# Usuwanie starych tapet
rm /home/deck/Pictures/wallpaper_cytat_*.jpg 2>/dev/null

# Losowanie cytatu (używamy shuf z pełną ścieżką)
RANDOM_LINE=$(/usr/bin/shuf -n 1 "$CYTATY_FILE")
EN=$(echo "$RANDOM_LINE" | cut -d'|' -f1)
PL=$(echo "$RANDOM_LINE" | cut -d'|' -f2)
AUTHOR=$(echo "$RANDOM_LINE" | cut -d'|' -f3)

# Zapisywanie do plików tymczasowych
echo "$EN" > "$TMP_EN"
echo "$PL" > "$TMP_PL"

# Budowanie filtrów ffmpeg (zmniejszone czcionki i odstępy)
FF_FILTERS="drawtext=font='$FONT':text='󰭖 ':fontcolor=cyan:fontsize=50:x=50:y=160, \
drawtext=font='$FONT':textfile='$TMP_EN':fontcolor=white:fontsize=35:x=120:y=170:shadowcolor=black:shadowx=2:shadowy=2, \
drawtext=font='$FONT':text='󱠄 ':fontcolor=yellow:fontsize=35:x=50:y=215, \
drawtext=font='$FONT':textfile='$TMP_PL':fontcolor=gray:fontsize=25:x=120:y=220:shadowcolor=black:shadowx=1:shadowy=1"

# Dodanie autora jeśli istnieje
if [ ! -z "$AUTHOR" ]; then
    echo "$AUTHOR" > "$TMP_AU"
    FF_FILTERS+=", drawtext=font='$FONT':textfile='$TMP_AU':fontcolor=white:fontsize=20:x=120:y=260:shadowcolor=black:shadowx=1:shadowy=1"
fi

# Użycie ffmpeg do nałożenia tekstu
/usr/bin/ffmpeg -i "$BG_IMAGE" -vf "$FF_FILTERS" -vframes 1 -update 1 -y "$OUT_FILE"

# Aktualizacja tapety w KDE przez dbus-send
/usr/bin/dbus-send --session --dest=org.kde.plasmashell --type=method_call /PlasmaShell org.kde.PlasmaShell.evaluateScript "string:
var allDesktops = desktops();
for (var i = 0; i < allDesktops.length; i++) {
    var d = allDesktops[i];
    d.wallpaperPlugin = 'org.kde.image';
    d.currentConfigGroup = Array('Wallpaper', 'org.kde.image', 'General');
    d.writeConfig('Image', 'file://${OUT_FILE}');
}"

# Sprzątanie i wyjście bez błędu
rm "$TMP_EN" "$TMP_PL" "$TMP_AU" 2>/dev/null
exit 0
