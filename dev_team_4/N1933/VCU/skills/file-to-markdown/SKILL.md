---
name: file-to-markdown
description: Convert source files into Markdown with a tool-selection workflow based on Marker and MarkItDown. Use when Codex needs to turn PDF, EPUB, DOCX, PPTX, XLSX, HTML, images, audio, archives, URLs, or structured files into Markdown output, especially when deciding between high-quality document conversion and broad-format lightweight conversion.
---

# File To Markdown

Convert files to Markdown by choosing the correct converter first, then running the matching command, then checking the generated Markdown for completeness.

## Choose the converter

Use `Marker` for document-focused, higher-quality conversion when the input is one of:

- `PDF`
- `EPUB`
- `DOCX`
- `PPTX`
- `XLSX`
- `HTML`

Prefer `Marker` when layout fidelity and Markdown quality matter more than broad format coverage.

Use `MarkItDown` for broader format support or lightweight conversion when the input is one of:

- `PDF`
- `DOCX`
- `PPTX`
- `xlsx`
- `xls`
- `html`
- `URL`
- `csv`
- `json`
- `xml`
- `jpg`
- `png`
- `wav`
- `mp3`
- `epub`
- `zip`

Prefer `MarkItDown` when the input is not supported by `Marker`, when the task is a quick one-off conversion, or when the source is an image, audio file, archive, URL, or structured text file.

## Run the conversion

For a single file with `Marker`, run:

```python
from marker.scripts.convert_single import convert_single_cli

convert_single_cli(["input-file", "--output_dir", "output"])
```

Invoke it from the shell as:

```powershell
python -c "from marker.scripts.convert_single import convert_single_cli; convert_single_cli(['input-file', '--output_dir', 'output'])"
```

For a folder batch conversion with `Marker`, run:

```python
from marker.scripts.convert import convert_cli

convert_cli(["input-folder", "--output_dir", "output"])
```

Invoke it from the shell as:

```powershell
python -c "from marker.scripts.convert import convert_cli; convert_cli(['input-folder', '--output_dir', 'output'])"
```

For `MarkItDown`, run one of:

```powershell
python -m markitdown input-file > output.md
```

```powershell
python -m markitdown input-file -o output.md
```

## Verify the result

After conversion:

1. Confirm the expected Markdown file was created.
2. Open the generated Markdown and check whether headings, lists, tables, and links survived the conversion.
3. If the result is incomplete and the source format is supported by both tools, retry with the other converter.
4. If the user asked for a destination path or filename, move or rename the Markdown output to match that request.

## Output rules

- Keep the original file untouched.
- Place generated Markdown in a predictable output path.
- State which converter was chosen and why when the choice is non-obvious.
- Flag unsupported formats or missing Python packages immediately instead of guessing.
