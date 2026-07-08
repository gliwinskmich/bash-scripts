#!/bin/bash

if [ "$#" -ne 2 ]; then
    echo "Użycie: $0 <katalog_referencyjny> <katalog_porownywany>"
    exit 1
fi

REF_DIR="$1"
COMP_DIR="$2"

if [ ! -d "$REF_DIR" ] || [ ! -d "$COMP_DIR" ]; then
    echo "Błąd: Jeden lub oba podane katalogi nie istnieją."
    exit 1
fi

echo "Rozpoczynam szczegółowe porównywanie..."
echo "Katalog referencyjny: $REF_DIR"
echo "Katalog do porównania:  $COMP_DIR"
echo "----------------------------------------"

# Przejście do katalogu referencyjnego
cd "$REF_DIR" || exit 1

# Analiza plików z katalogu referencyjnego
find . -type f | while read -r FILE_PATH; do
    REL_PATH="${FILE_PATH#./}"

    echo "Plik: $REL_PATH"

    if [ ! -f "$COMP_DIR/$REL_PATH" ]; then
        echo "  -> Status: [USUNIĘTY / BRAK W KATALOGU PORÓWNYWANYM]"
        echo "----------------------------------------"
        continue
    fi

    HASH_REF=$(sha256sum "$REL_PATH" | awk '{print $1}')
    HASH_COMP=$(sha256sum "$COMP_DIR/$REL_PATH" | awk '{print $1}')

    echo "  Hash REF:  $HASH_REF"
    echo "  Hash COMP: $HASH_COMP"

    if [ "$HASH_REF" == "$HASH_COMP" ]; then
        echo "  -> Wynik:  ZGODNY"
    else
        echo "  -> Wynik:  MODYFIKOWANY"
    fi
    echo "----------------------------------------"
done


cd "$COMP_DIR" || exit 1
find . -type f | while read -r FILE_PATH; do
    REL_PATH="${FILE_PATH#./}"
    if [ ! -f "$REF_DIR/$REL_PATH" ]; then
        echo "Plik: $REL_PATH"
        echo "  -> Status: [NOWY PLIK / BRAK W REFERENCYJNYM]"
        echo "----------------------------------------"
    fi
done

echo "Porównywanie zakończone."
