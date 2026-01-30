# Typst VS Code Remote Container Sample

Minimal sample project that demonstrates a Typst workflow inside a VS Code Dev Container. It includes a basic Typst document and a helper script for installing fonts within the container.

## Project layout

- [doc.typ](doc.typ): Sample Typst source document.
- [scripts/install-fonts.sh](scripts/install-fonts.sh): Installs common fonts used by the document.

## GitHub automation

This repository includes a GitHub Actions workflow that builds the PDF on every pull request and on pushes to the main branch. It installs fonts, installs the Typst CLI, compiles doc.typ into doc.pdf, and uploads the PDF as a build artifact. On pushes to main, it also creates a timestamped release and attaches the generated PDF.
