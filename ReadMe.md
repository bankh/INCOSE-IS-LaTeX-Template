# INCOSE IS LaTeX Template with BibTeX References (Non-Official)

[![Open in Overleaf](<https://img.shields.io/badge/Open%20in-Overleaf-47A141?style=for-the-badge&logo=overleaf&logoColor=white>)](https://www.overleaf.com/docs?snip_uri=https%3A%2F%2Fcodeload.github.com%2Fbankh%2FINCOSE-IS-LaTeX-Template%2Fzip%2Frefs%2Fheads%2Fmain&engine=xelatex&main_document=main.tex)

- **Open in Overleaf** copies this template into a new project in your own Overleaf account, ready to edit. It compiles with XeLaTeX and biber and shows the PDF preview right away.

The Georgia and Aptos fonts are not part of this repository, so Overleaf uses Latin Modern and TeX Gyre Heros until you upload the font files to `fonts/` (see Build).

<p align="center">
  <img src="preview/page-1.png" width="30%" alt="Page 2: headings, body text and lists">
   
  <img src="preview/page-2.png" width="30%" alt="Page 6: figures with and without border, table">
   
  <img src="preview/page-3.png" width="30%" alt="Page 9: APA 7 reference list generated from references.bib">
</p>

Modified version of the INCOSE International Symposium (IS) LaTeX/Overleaf template, `INCOSE-IS_Overleaf_US-Letter_2027.zip`, from the INCOSE [Templates and Permissions](https://www.incose.org/templates-and-permissions/) page.

The main change: the reference list and the in-text citations are generated from a BibTeX file in APA 7th edition, so no reference has to be formatted by hand. Page layout, fonts, colors, headings, captions, equations, the footer and the biography layout stay as in the INCOSE template.

> **Remark:** This repository is **not** an official INCOSE template and is not maintained by INCOSE. Always check your PDF against the current official template and the author instructions before you submit.

## Differences from the INCOSE LaTeX Template

| Element             | INCOSE LaTeX Template                                                     | This Template                                                                                                                         |
| ------------------- | ------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------- |
| References          | Typed by hand in the `incosereferences` environment with `\refitem`       | Generated from `references.bib` by biblatex-apa and biber with `\printincosereferences`: only cited works, sorted per APA, same layout |
| In-text citations   | Typed by hand, e.g. "(Amos and Sarchet, 1980)"                            | `\parencite{key}` and `\textcite{key}`; two authors in parentheses get "&" per APA 7, e.g. "(Amos & Sarchet, 1980)"                     |
| Same-year works     | Letters "a" and "b" added by hand                                         | Added automatically, in the text and in the list                                                                                      |
| Proceedings papers  | Typed as "In *Proceedings title* (pp. x–y)."                              | `@inproceedings` entries print in that form, also without editors                                                                     |
| Citation links      | No citation links                                                         | Each citation links to its entry; the link is black, so the text looks the same                                                       |
| Headings            | `\needspace` before each heading                                          | `\Needspace`, which keeps a heading together with the lines after it more reliably                                                   |
| Table columns       | `C` column, cell text at the top                                          | `C` column centered vertically with single line spacing in the cell; new `L` column, left aligned                                    |
| Fonts               | Georgia and Aptos files included in `fonts/`                              | Not included (Microsoft fonts); copy them from the INCOSE download, see Build                                                         |
| Build               | XeLaTeX                                                                   | XeLaTeX and biber; `latexmkrc` runs both                                                                                              |

The manual `incosereferences` environment is still available.

## Files

| File                         | Purpose                                                                                        |
| ---------------------------- | ---------------------------------------------------------------------------------------------- |
| `incoseis.cls`               | Document class: layout, fonts, headings, footer, captions, tables, equations, APA references  |
| `main.tex`                   | Example paper with the content and instructions of the INCOSE template                        |
| `references.bib`             | The six example references of the INCOSE template as BibTeX entries                           |
| `figure1.png`, `figure2.png` | Example figures from the INCOSE template                                                       |
| `fonts/`                     | Place for the Georgia and Aptos font files (not included)                                      |
| `latexmkrc`                  | Builds with XeLaTeX and biber                                                                  |
| `main.pdf`                   | Compiled example                                                                               |
| `preview/`                   | Page images shown in this ReadMe                                                               |

## Build

```bash
latexmk            # XeLaTeX + biber -> main.pdf
latexmk -c         # remove auxiliary files
```

- **XeLaTeX or LuaLaTeX:** required, because the class loads its fonts with `fontspec`. pdfLaTeX is not supported.
- **Overleaf:** upload the files and choose *Menu → Compiler → XeLaTeX*. Overleaf runs biber by itself.
- **Fonts:** copy the `.ttf` files from the `fonts/` folder of the INCOSE download into `fonts/` here. The class looks for `Georgia.ttf`, `Georgia-Bold.ttf`, `Georgia-Italic.ttf`, `Georgia-BoldItalic.ttf`, `Aptos.ttf`, `Aptos-Bold.ttf`, `Aptos-Italic.ttf`, `Aptos-BoldItalic.ttf`, `Aptos-SemiBold.ttf` and `Aptos-ExtraBold.ttf`. Without them, it uses Latin Modern for the body text and TeX Gyre Heros for headings, captions and the footer, and line and page breaks change.

## Usage

- Title page: the first page holds the title, subtitle, author list placeholder, paper number and copyright statement. Author names and affiliations go only on the separate cover page, not in the paper.
- Headings: `\section`, `\subsection` and `\subsubsection`, unnumbered. Use no more than three levels.
- Citations: put the entries in `references.bib`, cite with `\textcite{key}` for Smith (2022) or `\parencite{key}` for (Smith, 2022), and end the paper with `\printincosereferences`. Several keys in one `\parencite{a,b}` give one citation, sorted per APA.
- Titles in `references.bib`: biblatex-apa converts article and chapter titles to sentence case and capitalizes the first word after a colon. Put braces around proper nouns and acronyms, for example `{INCOSE}` or `{SysML}`.
- Software: an `@software` entry with `entrysubtype = {Computer software}` prints "[Computer software]".
- Blind review: cite your own earlier work as, for example, `@misc{authors2026, author = {{Authors}}, year = {2026}, addendum = {Details omitted for blind review}}`, which prints "Authors. (2026). Details omitted for blind review."
- Biography: final submission only.

> **Remark:** The INCOSE template limits the paper to 2,000 to 7,000 words, without references and appendices, and asks for a file name of the form `abbreviatedtitle-V1.pdf` with no author name in the file or its name.

## Disclaimer

This template is **NOT** an official INCOSE template. The original template, its text, its instructions and its example references belong to INCOSE. Always check your PDF against the current official template and the author instructions before you submit.
