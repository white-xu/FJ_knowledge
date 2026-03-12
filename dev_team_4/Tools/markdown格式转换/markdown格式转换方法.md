 1. Marker (High-Quality Conversion)

  - Version: 1.10.2
  - Usage (via Python module):
  # Single file conversion
  python -c "from marker.scripts.convert_single import convert_single_cli;
  convert_single_cli(['input.pdf', '--output_dir', 'output'])"

  # Batch conversion (folder)
  python -c "from marker.scripts.convert import convert_cli;
  convert_cli(['input_folder', '--output_dir', 'output'])"

  # support file format
  PDF, EPUB, DOCX, PPTX, XLSX, HTML

2. MarkItDown (Microsoft Lightweight Tool)

  - Version: 0.1.5
  - Usage:
  # Basic conversion
  python -m markitdown input.pdf > output.md

  # With output file
  python -m markitdown input.pdf -o output.md

  # support file format
   PDF,DOCX,PPTX,xlsx,xls,html,URL,csv,json,xml,jpg,png,wav,mp3,epub,zip