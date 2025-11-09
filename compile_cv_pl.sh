#!/bin/bash
# Skrypt do kompilacji polskiej wersji CV
# Uruchom z folderu głównego: ./compile_cv_pl.sh

# Ścieżki
TEX_FILE="cv_pl/cv_pl.tex"
TEX_DIR="cv_pl"
OUTPUT_DIR="compiled_pdf"
TEX_BASENAME=$(basename "$TEX_FILE" .tex)

# Sprawdź czy plik istnieje
if [[ ! -f "$TEX_FILE" ]]; then
    echo "BŁĄD: Plik \"$TEX_FILE\" nie został znaleziony"
    exit 1
fi

# Utwórz folder na skompilowane PDF-y jeśli nie istnieje
mkdir -p "$OUTPUT_DIR"
echo "Kompilowanie pliku: $TEX_FILE ..."

# Kompiluj z plikami pomocniczymi w podfolderze z plikiem .tex
cd "$TEX_DIR" || exit 1
pdflatex -halt-on-error -interaction=nonstopmode -output-directory=. "$TEX_BASENAME.tex"
COMPILE_STATUS=$?
cd ..

if [ $COMPILE_STATUS -eq 0 ]; then
    # Przenieś PDF do folderu compiled_pdf
    if [[ -f "$TEX_DIR/$TEX_BASENAME.pdf" ]]; then
        mv "$TEX_DIR/$TEX_BASENAME.pdf" "$OUTPUT_DIR/${TEX_BASENAME}.pdf"
        echo -e "\n--------------------------------"
        echo "Kompilacja zakończona pomyślnie!"
        echo "PDF zapisany w: $OUTPUT_DIR/${TEX_BASENAME}.pdf"
        echo "--------------------------------"
    else
        echo "BŁĄD: Plik PDF nie został wygenerowany"
        exit 1
    fi
else
    echo "BŁĄD: Kompilacja nie powiodła się"
    exit 1
fi

