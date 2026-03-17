#!/bin/bash

# Plik z cytatami
CYTATY_FILE="/home/deck/bin/cytaty.txt"

# Sprawdzenie czy plik istnieje
if [ ! -f "$CYTATY_FILE" ]; then
    echo "Błąd: Nie znaleziono pliku $CYTATY_FILE"
    exit 1
fi

# Losowanie linii
RANDOM_LINE=$(shuf -n 1 "$CYTATY_FILE")

# Rozdzielenie na angielski i polski (separator '|')
EN=$(echo "$RANDOM_LINE" | cut -d'|' -f1)
PL=$(echo "$RANDOM_LINE" | cut -d'|' -f2)

# Kolory ANSI
BOLD="\e[1m"
GREEN="\e[32m"
CYAN="\e[36m"
YELLOW="\e[33m"
RESET="\e[0m"

# Wyświetlanie (ikony Nerd Font)
echo -e "${CYAN}󰭖 ${BOLD}${EN}${RESET}"
echo -e "${YELLOW}󱠄 ${PL}${RESET}"
echo -e "${GREEN}󰊕 ${RESET}"
