# Abu Sayaf — Resume

A clean, two-page, text-based LaTeX resume. The source uses standard LaTeX packages, Latin Modern Roman fonts, plain headings, and hyperlinkable contact/project information.

## Maintain

- `profile.tex`: name, headline and education; headline and education transcribed from the LinkedIn profile screenshot supplied on December 16, 2026.
- `resume.tex`: layout, summary, work experience, projects, skills, and contact links.
- `resume.pdf`: generated output (not hand-edited).

The work experience order is Glass, Upwork, SmartBooking, Genex Digital, and BajuTech (last by request).

## Build locally

Install [Tectonic](https://tectonic-typesetting.github.io/), then run:

```sh
tectonic resume.tex
```

Alternatively, with a complete TeX Live installation:

```sh
latexmk -xelatex resume.tex
```

## Overleaf

Upload both `resume.tex` and `profile.tex` to a blank Overleaf project. Set the main document to `resume.tex` and compiler to XeLaTeX, then recompile. Update the source and commit changes to GitHub rather than editing the generated PDF.

## Validation

Open the PDF at normal size and check the two pages for text wrapping and alignment. Use `pdftotext -layout resume.pdf -` to confirm all text is selectable and extracted in the intended order.
