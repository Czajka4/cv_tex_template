# CV LaTeX Template
> **Note:** Polish version below / *Uwaga: Wersja polska poniżej*

A professional LaTeX CV template available in two language versions: **Polish** and **English**. 
This template provides a clean, modern design suitable for job applications.

## Features
- Two language versions: Polish (`cv_pl/`) and English (`cv_eng/`)
- Clean, professional layout with navy blue section headers
- Compact design optimized for A4 paper
- Easy to customize and extend

## Installation (Linux)
### Fedora / RHEL / CentOS
**Option 1: Full TeX Live installation (recommended)**
```bash
sudo dnf install texlive-scheme-full
```
**Option 2: Minimal installation (only required packages)**
```bash
sudo dnf install \
  texlive-scheme-basic \
  texlive-collection-latex \
  texlive-collection-latexrecommended \
  texlive-collection-fontsrecommended \
  texlive-titlesec \
  texlive-enumitem \
  texlive-helvetic
```
### Ubuntu / Debian
**Option 1: Full TeX Live installation (recommended)**
```bash
sudo apt-get update
sudo apt-get install texlive-full
```
**Option 2: Minimal installation**
```bash
sudo apt-get update
sudo apt-get install \
  texlive-base \
  texlive-latex-base \
  texlive-latex-recommended \
  texlive-latex-extra \
  texlive-fonts-recommended \
  texlive-fonts-extra
```
### Verify Installation

Check if `pdflatex` is available:
```bash
pdflatex --version
```

## How to Run

### Using Compilation Scripts

The project includes compilation scripts that save PDFs to the `compiled_pdf/` folder, providing a backup of your compiled CVs. This is useful because VS Code/Cursor automatically updates PDFs in the source folder when you press `Ctrl+S`.

**Compile Polish version:**
```bash
./compile_cv_pl.sh
```

**Compile English version:**
```bash
./compile_cv_eng.sh
```

The scripts will:
- Compile the `.tex` file using `pdflatex`
- Save auxiliary files (`.aux`, `.log`, `.out`) in the same folder as the source file
- Move the compiled PDF to the `compiled_pdf/` folder

**Note:** The `compiled_pdf/` folder serves as a backup location. VS Code/Cursor with LaTeX Workshop extension automatically compiles PDFs in the source folder when you save (`Ctrl+S`), which allows for live preview.

## Cursor / VS Code Configuration

This project is pre-configured for use with **LaTeX Workshop** extension in VS Code or Cursor.

### Installation

1. Install the **LaTeX Workshop** extension:
   - In VS Code/Cursor: `Ctrl+Shift+X` → Search for "LaTeX Workshop" → Install

### Features

The `.vscode/settings.json` file is configured to enable **live compilation**:

- **Auto-build on save:** Press `Ctrl+S` to automatically compile your CV
- **Live preview:** PDF is generated in the same folder as your `.tex` file for instant preview
- **SyncTeX support:** Click in PDF to jump to corresponding line in source (and vice versa)

### How It Works

1. Open any `.tex` file (e.g., `cv_pl/cv_pl.tex` or `cv_eng/cv_eng.tex`)
2. Press `Ctrl+S` to save - the PDF will be automatically compiled
3. The PDF opens in a tab next to your source file
4. Any changes you make are instantly reflected after saving

**Important:** 
- PDFs compiled by VS Code/Cursor are saved in the same folder as the source `.tex` file
- Use the compilation scripts (`compile_cv_pl.sh` / `compile_cv_eng.sh`) to create backup copies in `compiled_pdf/` folder


---

# Szablon CV LaTeX

Profesjonalny szablon CV w LaTeX dostępny w dwóch wersjach językowych: **polskiej** i **angielskiej**. Szablon oferuje czysty, nowoczesny wygląd odpowiedni do aplikacji o pracę.

## Funkcje

- Dwie wersje językowe: polska (`cv_pl/`) i angielska (`cv_eng/`)
- Czysty, profesjonalny układ z granatowymi nagłówkami sekcji
- Kompaktowy design zoptymalizowany dla papieru A4
- Łatwy do dostosowania i rozszerzenia

## Instalacja (Linux)

### Fedora / RHEL / CentOS

**Opcja 1: Pełna instalacja TeX Live (zalecana)**
```bash
sudo dnf install texlive-scheme-full
```

**Opcja 2: Minimalna instalacja (tylko wymagane pakiety)**
```bash
sudo dnf install \
  texlive-scheme-basic \
  texlive-collection-latex \
  texlive-collection-latexrecommended \
  texlive-collection-fontsrecommended \
  texlive-titlesec \
  texlive-enumitem \
  texlive-helvetic
```

### Ubuntu / Debian

**Opcja 1: Pełna instalacja TeX Live (zalecana)**
```bash
sudo apt-get update
sudo apt-get install texlive-full
```

**Opcja 2: Minimalna instalacja**
```bash
sudo apt-get update
sudo apt-get install \
  texlive-base \
  texlive-latex-base \
  texlive-latex-recommended \
  texlive-latex-extra \
  texlive-fonts-recommended \
  texlive-fonts-extra
```

### Weryfikacja instalacji

Sprawdź, czy `pdflatex` jest dostępny:
```bash
pdflatex --version
```

## Jak uruchomić

### Używanie skryptów kompilacji

Projekt zawiera skrypty kompilacji, które zapisują PDF-y do folderu `compiled_pdf/`, tworząc kopię zapasową skompilowanych CV. Jest to przydatne, ponieważ VS Code/Cursor automatycznie aktualizuje PDF-y w folderze źródłowym po naciśnięciu `Ctrl+S`.

**Kompilacja wersji polskiej:**
```bash
./compile_cv_pl.sh
```

**Kompilacja wersji angielskiej:**
```bash
./compile_cv_eng.sh
```

Skrypty:
- Kompilują plik `.tex` używając `pdflatex`
- Zapisują pliki pomocnicze (`.aux`, `.log`, `.out`) w tym samym folderze co plik źródłowy
- Przenoszą skompilowany PDF do folderu `compiled_pdf/`

**Uwaga:** Folder `compiled_pdf/` służy jako lokalizacja kopii zapasowej. VS Code/Cursor z wtyczką LaTeX Workshop automatycznie kompiluje PDF-y w folderze źródłowym po zapisie (`Ctrl+S`), co umożliwia podgląd na bieżąco.

## Konfiguracja Cursor / VS Code

Projekt jest wstępnie skonfigurowany do użycia z wtyczką **LaTeX Workshop** w VS Code lub Cursor.

### Instalacja

1. Zainstaluj wtyczkę **LaTeX Workshop**:
   - W VS Code/Cursor: `Ctrl+Shift+X` → Wyszukaj "LaTeX Workshop" → Zainstaluj

### Funkcje

Plik `.vscode/settings.json` jest skonfigurowany, aby umożliwić **kompilację w locie**:

- **Automatyczna kompilacja przy zapisie:** Naciśnij `Ctrl+S`, aby automatycznie skompilować CV
- **Podgląd na bieżąco:** PDF jest generowany w tym samym folderze co plik `.tex` dla natychmiastowego podglądu
- **Wsparcie SyncTeX:** Kliknij w PDF, aby przejść do odpowiedniej linii w źródle (i odwrotnie)

### Jak to działa

1. Otwórz dowolny plik `.tex` (np. `cv_pl/cv_pl.tex` lub `cv_eng/cv_eng.tex`)
2. Naciśnij `Ctrl+S`, aby zapisać - PDF zostanie automatycznie skompilowany
3. PDF otwiera się w zakładce obok pliku źródłowego
4. Wszelkie zmiany są natychmiast odzwierciedlane po zapisie

**Ważne:**
- PDF-y kompilowane przez VS Code/Cursor są zapisywane w tym samym folderze co plik źródłowy `.tex`
- Użyj skryptów kompilacji (`compile_cv_pl.sh` / `compile_cv_eng.sh`), aby utworzyć kopie zapasowe w folderze `compiled_pdf/`

