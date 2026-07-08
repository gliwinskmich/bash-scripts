#!/bin/bash

# 1. Sprawdzenie czy podano katalog jako argument
if [ -z "$1" ]; then
    echo "Błąd: Nie podano ścieżki!"
    echo "Użycie: $0 \"/sciezka/do/katalogu\" [only]"
    exit 1
fi

KATALOG="$1"

# Sprawdzenie drugiego parametru (zamiana na małe litery dla elastyczności)
TRYB_ONLY=$(echo "$2" | tr '[:upper:]' '[:lower:]')

# 2. Sprawdzenie czy wskazana ścieżka istnieje i jest katalogiem
if [ ! -d "$KATALOG" ]; then
    echo "Błąd: '$KATALOG' nie istnieje lub nie jest katalogiem."
    exit 1
fi

echo "Rozpoczynam skanowanie katalogu: $KATALOG"
if [ "$TRYB_ONLY" = "only" ]; then
    echo "Tryb filtru: Wyświetlam WYŁĄCZNIE pliki podejrzane."
else
    echo "Tryb filtru: Wyświetlam WSZYSTKIE pliki."
fi
echo "--------------------------------------------------"

# Liczniki dla podsumowania
skanowane=0
podejrzane=0

# 3. Bezpieczne przeszukiwanie przy użyciu pętli while i find (odporne na spacje)
while IFS= read -r -d '' plik; do
    ((skanowane++))

    # Pobranie rozszerzenia pliku i zamiana na małe litery
    rozszerzenie="${plik##*.}"
    if [ "$rozszerzenie" = "$plik" ]; then
        rozszerzenie=""
    else
        rozszerzenie=$(echo "$rozszerzenie" | tr '[:upper:]' '[:lower:]')
    fi

    # Pobranie typu MIME pliku na podstawie magic numbers
    typ_mime=$(file --mime-type -b "$plik")

    # Weryfikacja zgodności typu MIME z rozszerzeniem
    stan="OK"

    case "$typ_mime" in
        "image/jpeg"|"image/pjpeg")
            [[ "$rozszerzenie" != "jpg" && "$rozszerzenie" != "jpeg" ]] && stan="PODEJRZANY"
            ;;
        "image/png")
            [[ "$rozszerzenie" != "png" ]] && stan="PODEJRZANY"
            ;;
        "image/gif")
            [[ "$rozszerzenie" != "gif" ]] && stan="PODEJRZANY"
            ;;
        "application/pdf")
            [[ "$rozszerzenie" != "pdf" ]] && stan="PODEJRZANY"
            ;;
        "application/vnd.openxmlformats-officedocument.wordprocessingml.document")
            [[ "$rozszerzenie" != "docx" ]] && stan="PODEJRZANY"
            ;;
        "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet")
            [[ "$rozszerzenie" != "xlsx" ]] && stan="PODEJRZANY"
            ;;
        "application/vnd.oasis.opendocument.spreadsheet")
            [[ "$rozszerzenie" != "ods" ]] && stan="PODEJRZANY"
            ;;
        "application/zip")
            [[ "$rozszerzenie" != "zip" && "$rozszerzenie" != "docx" && "$rozszerzenie" != "xlsx" && "$rozszerzenie" != "ods" ]] && stan="PODEJRZANY"
            ;;
        "application/x-tar"|"application/gzip"|"application/x-gzip")
            [[ "$rozszerzenie" != "tar" && "$rozszerzenie" != "gz" && "$rozszerzenie" != "tgz" ]] && stan="PODEJRZANY"
            ;;
        "text/html")
            [[ "$rozszerzenie" != "html" && "$rozszerzenie" != "htm" ]] && stan="PODEJRZANY"
            ;;
        "text/markdown")
            [[ "$rozszerzenie" != "md" && "$rozszerzenie" != "markdown" ]] && stan="PODEJRZANY"
            ;;
        "text/plain")
            if [[ "$rozszerzenie" == "exe" || "$rozszerzenie" == "dll" || "$rozszerzenie" == "so" || "$rozszerzenie" == "pdf" || "$rozszerzenie" == "docx" || "$rozszerzenie" == "xlsx" || "$rozszerzenie" == "ods" ]]; then
                stan="PODEJRZANY"
            fi
            ;;
        "application/x-sharedlib")
            [[ "$rozszerzenie" != "so" ]] && stan="PODEJRZANY"
            ;;
        "application/x-dosexec"|"application/x-msdownload"|"application/x-executable")
            [[ "$rozszerzenie" != "exe" && "$rozszerzenie" != "dll" && "$rozszerzenie" != "bin" && "$rozszerzenie" != "so" && -n "$rozszerzenie" ]] && stan="PODEJRZANY"
            ;;
    esac

    # Wyświetlenie wyniku i zliczanie w zależności od wybranego trybu
    if [ "$stan" = "PODEJRZANY" ]; then
        ((podejrzane++))
        echo "[PODEJRZANY] - $plik (Typ: $typ_mime, Rozszerzenie: .$rozszerzenie)"
    else
        # Jeśli NIE włączono trybu ONLY, wyświetlaj pliki zgodne
        if [ "$TRYB_ONLY" != "only" ]; then
            echo "    [OK]     - $plik"
        fi
    fi

done < <(find "$KATALOG" -type f -print0)

# 4. Podsumowanie działania skryptu
echo "--------------------------------------------------"
echo "Skanowanie zakończone."
echo "Przeanalizowano plików: $skanowane"
echo "Znaleziono podejrzanych: $podejrzane"
