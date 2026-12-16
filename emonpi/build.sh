#!/bin/bash

set -e

# Capture optional argument passed to the script (e.g., --book)
MODE="$1"

# Convert Markdown to HTML
pandoc guide.md -o guide.html --css=style.css --standalone --toc --toc-depth=2
echo "HTML successfully generated: guide.html"

# Convert HTML to PDF using WeasyPrint
weasyprint guide.html emonpi3-quickstart.pdf 2> /dev/null
echo "PDF successfully generated: emonpi3-quickstart.pdf"

# Compress PDF if ocrmypdf is installed
if command -v ocrmypdf &> /dev/null; then
    echo "Compressing PDF using ocrmypdf..."
    ocrmypdf --skip-text --output-type pdf --optimize 2 emonpi3-quickstart.pdf emonpi3-quickstart_compressed.pdf
fi

# Only run the booklet conversion if --book is passed as an argument
if [ "$MODE" = "--book" ]; then
    pdfbook2 --short-edge emonpi3-quickstart.pdf
    echo "Booklet successfully generated! Print with double-sided printing and short edges."
    if command -v ocrmypdf &> /dev/null; then
        echo "Compressing booklet PDF using ocrmypdf..."
        ocrmypdf --skip-text --output-type pdf --optimize 2 emonpi3-quickstart-book.pdf emonpi3-quickstart-book_compressed.pdf
    fi
else
    echo "Standard PDF generated. Skipping booklet creation (run with '--book' to generate booklet)."
fi
