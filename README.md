# Abu Sayaf — Resume

A clean, one-page, ATS-friendly, text-based LaTeX resume. The source uses standard LaTeX packages, Latin Modern Roman fonts, plain headings, and hyperlinkable contact/project information.

## Maintain

- `profile.tex`: name, headline and education; headline and education transcribed from the LinkedIn profile screenshot supplied on December 16, 2026.
- `resume.tex`: layout, summary, work experience, projects, skills, and contact links.
- `abu-sayaf-cover-letter.tex`: editable cover letter.
- `resume.pdf` and `abu-sayaf-cover-letter.pdf`: generated PDFs.

Work experience is reverse chronological by end date: BajuTech, Glass, Upwork, then earlier roles on one line. Keep it to one page: cut words instead of shrinking the type or margins. The previous two-page version is in the Git history. Copy `resume.pdf` to the website as `public/Abu_Sayaf_CV_2026.pdf` after each change.

## Build locally

[Tectonic](https://tectonic-typesetting.github.io/) 0.17 is installed at `%LOCALAPPDATA%\Programs\Tectonic` and is on the user PATH. `fontspec` looks up Latin Modern Roman by name, so the Latin Modern OpenType files also live in `%LOCALAPPDATA%\Microsoft\Windows\Fonts`. Run the project build from this folder to generate both PDFs:

```sh
powershell -NoProfile -ExecutionPolicy Bypass -File scripts/build.ps1
```

`tectonic resume.tex` works in a terminal opened after Cursor is reloaded. A full TeX Live install can also build with `latexmk -xelatex resume.tex`.

## Preview in Cursor

The [LaTeX Workshop](https://marketplace.visualstudio.com/items?itemName=James-Yu.latex-workshop) extension is installed. This workspace builds on save and opens the PDF in a tab on the right.

- **View PDF:** `Ctrl+Alt+V`, or Command Palette → **LaTeX Workshop: View LaTeX PDF file**
- **Source to PDF:** the preview jumps to the current line after a successful build
- **PDF to source:** double-click in the preview
- Saving either document or `profile.tex` runs the project build and generates both PDFs.

Reload the window once after the compiler install so new terminals inherit `tectonic` on PATH. The workspace recipe calls `scripts/build.ps1`, so the preview still builds before that reload.

## Overleaf

Upload both `resume.tex` and `profile.tex` to a blank Overleaf project. Set the main document to `resume.tex` and compiler to XeLaTeX, then recompile. Update the source and commit changes to GitHub rather than editing the generated PDF.

## Validation

Open the PDF at normal size and check the page for text wrapping and alignment. Use `pdftotext -layout resume.pdf -` to confirm all text is selectable and extracted in the intended order.
