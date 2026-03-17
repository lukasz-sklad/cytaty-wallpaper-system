#!/bin/bash

# --- Skrypt Instalacyjny Systemu Cytatów ---

# 1. Tworzenie folderów jeśli nie istnieją
mkdir -p "$HOME/bin"
mkdir -p "$HOME/.config/systemd/user"

# 2. Kopiowanie plików binarnych i danych
echo "Kopiowanie skryptów do $HOME/bin/..."
cp bin/cytaty_tapeta.sh "$HOME/bin/"
cp bin/cytaty.sh "$HOME/bin/"
cp bin/cytaty.txt "$HOME/bin/"
chmod +x "$HOME/bin/cytaty_tapeta.sh" "$HOME/bin/cytaty.sh"

# 3. Kopiowanie plików systemd
echo "Kopiowanie usług systemd do $HOME/.config/systemd/user/..."
cp systemd/cytaty.service "$HOME/.config/systemd/user/"
cp systemd/cytaty.timer "$HOME/.config/systemd/user/"

# 4. Aktywacja usług
echo "Przeładowanie daemonów systemd..."
systemctl --user daemon-reload

echo "Włączanie i uruchamianie timera..."
systemctl --user enable --now cytaty.timer

echo -e "\nInstalacja zakończona sukcesem! \nCytaty będą się teraz zmieniać co godzinę."
echo "Możesz wymusić zmianę teraz wpisując: systemctl --user start cytaty.service"
