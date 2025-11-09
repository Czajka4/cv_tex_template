#!/bin/bash
# Script to compile English version of CV
# Run from root directory: ./compile_cv_eng.sh

# Paths
TEX_FILE="cv_eng/cv_eng.tex"
TEX_DIR="cv_eng"
OUTPUT_DIR="compiled_pdf"
TEX_BASENAME=$(basename "$TEX_FILE" .tex)

# Check if file exists
if [[ ! -f "$TEX_FILE" ]]; then
    echo "ERROR: File \"$TEX_FILE\" not found"
    exit 1
fi

# Create folder for compiled PDFs if it doesn't exist
mkdir -p "$OUTPUT_DIR"

echo "Compiling file: $TEX_FILE ..."

# Compile with auxiliary files in subfolder with .tex file
cd "$TEX_DIR" || exit 1
pdflatex -halt-on-error -interaction=nonstopmode -output-directory=. "$TEX_BASENAME.tex"
COMPILE_STATUS=$?
cd ..

if [ $COMPILE_STATUS -eq 0 ]; then
    # Move PDF to compiled_pdf folder
    if [[ -f "$TEX_DIR/$TEX_BASENAME.pdf" ]]; then
        mv "$TEX_DIR/$TEX_BASENAME.pdf" "$OUTPUT_DIR/${TEX_BASENAME}.pdf"
        echo -e "\n--------------------------------"
        echo "Compilation successful!"
        echo "PDF saved to: $OUTPUT_DIR/${TEX_BASENAME}.pdf"
        echo "--------------------------------"
    else
        echo "ERROR: PDF file was not generated"
        exit 1
    fi
else
    echo "ERROR: Compilation failed"
    exit 1
fi

