# 🖼️ KDE Quote Wallpaper System

System automatycznego losowania cytatów na tapetę KDE Plasma (Steam Deck / Linux).

## 🚀 Jak zainstalować?

Wystarczy wejść do folderu i uruchomić skrypt instalacyjny:

```bash
chmod +x install.sh
./install.sh
```

## 📂 Struktura Plików

- **`bin/cytaty_tapeta.sh`**: Główny skrypt generujący tapetę z tekstem za pomocą `ffmpeg`.
- **`bin/cytaty.sh`**: Skrypt pomocniczy do wyświetlania cytatów w terminalu.
- **`bin/cytaty.txt`**: Baza cytatów w formacie `English|Polski|Autor`.
- **`systemd/cytaty.timer`**: Timer co 1 godzinę.
- **`systemd/cytaty.service`**: Usługa wyzwalająca skrypt.

## 🛠️ Personalizacja

- Edytuj `bin/cytaty.txt`, aby dodać własne cytaty.
- Edytuj `bin/cytaty_tapeta.sh`, aby zmienić ścieżkę do bazowego obrazu tapety (`BG_IMAGE`) lub czcionkę (`FONT`).

## 📊 Zarządzanie

Sprawdzenie kiedy nastąpi kolejna zmiana:
```bash
systemctl --user list-timers | grep cytaty
```

Ręczna zmiana tapety teraz:
```bash
systemctl --user start cytaty.service
```

Logi (w razie problemów):
```bash
journalctl --user -u cytaty.service -f
```
