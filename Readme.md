# PDF Merger Container

A lightweight Docker-based tool that merges all PDF files in a directory into a single PDF file using `poppler-utils` (`pdfunite`).

## Overview

The container automatically scans its working directory (`/app`, mapped to the project root via Docker volume), finds all `.pdf` files, excludes any previously generated `resultado_unido.pdf` to prevent duplication, and combines them into a single file named `resultado_unido.pdf`.

## Project Structure

```text
.
├── docker-compose.yml   # Docker Compose configuration and volume mapping
├── Dockerfile           # Ubuntu-based image with poppler-utils and merge script
└── merge.sh             # Bash script that merges PDF files using pdfunite
```

## Prerequisites

- [Docker](https://docs.docker.com/get-docker/)
- [Docker Compose](https://docs.docker.com/compose/install/)

## Usage

### Using Docker Compose

1. Place the `.pdf` files you want to merge into the root directory of the project.
2. Run the container:

```bash
docker compose up --build
```

3. Once finished, the merged file will be available in the same directory as `resultado_unido.pdf`.

### Using Docker CLI

1. Build the image:

```bash
docker build -t pdf-merger .
```

2. Run the container, mounting the directory containing your PDFs to `/app`:

```bash
docker run --rm -v "$(pwd):/app" pdf-merger
```

## Notes

- Files are merged in alphabetical order as matched by `*.pdf`.
- Re-running the container safely ignores any existing `resultado_unido.pdf` and overwrites it with the newly merged result.
- If no PDF files are found in the directory, the script exits cleanly with an error message in the console.