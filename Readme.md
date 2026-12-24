Instruction guides

## Install 

For Ubuntu/Debian based systems

```
sudo apt update
sudo apt install pandoc weasyprint python3-pip texlive-extra-utils poppler-utils ocrmypdf
```

Optional: Install a live previewer like VS Code or Typora
`sudo snap install code --classic`

## The Project Structure

```
user-guide/
├── guide.md          # Your actual content
├── style.css         # Styling, page size, margins, and fonts
└── build.sh          # A simple script to compile it all
```

## Build

Run `./build.sh` to generate PDF and HTML (or `./build.sh --book` to also generate a printable booklet PDF).

## Automated Builds & Downloads

Pushing edits under `emonpi/` or `hybrid/` to `main` triggers the [Build User Guides](.github/workflows/build-guides.yml) GitHub Actions workflow, which builds compressed standard and booklet PDFs for both guides and publishes them to:

- **GitHub Pages:** https://openenergymonitor.github.io/userguide/
  - emonPi3 Standard PDF: https://openenergymonitor.github.io/userguide/emonpi/emonpi3-quickstart.pdf
  - emonPi3 Booklet PDF: https://openenergymonitor.github.io/userguide/emonpi/emonpi3-quickstart-book.pdf
  - Hybrid Standard PDF: https://openenergymonitor.github.io/userguide/hybrid/hybrid.pdf
  - Hybrid Booklet PDF: https://openenergymonitor.github.io/userguide/hybrid/hybrid-book.pdf
- **Rolling `latest` GitHub Release:** https://github.com/openenergymonitor/userguide/releases/latest
- **Workflow Artifacts:** attached to every push and pull request build run in the Actions tab.

