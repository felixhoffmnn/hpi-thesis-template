# HPI Thesis Template

This template is for HPI students writing their Bachelor's or Master's thesis.

## Disclaimer

- This template is not official.
- Official university guidelines may differ from the ones used in this template.

## Getting Started

```bash
typst init @preview/cleanified-hpi-thesis
```

## Configuration

An example configuration is located in [`example/`](./example/main.typ).

```typst
#import "@preview/cleanified-hpi-thesis:0.3.0": project, abstract, abstract-de, acknowledgements, acronyms, ai-declaration, appendix

#show: project.with(
  title: "My Very Long, Informative, Expressive, and Definitely Fancy Title",
  translation: "Eine adäquate Übersetzung meines Titels",
  name: "Max Mustermann",
  date: "17. Juli, 2025",
  study-program: "IT-Systems Engineering",
  chair: "Data-Intensive Internet Computing",
  professors: ("Prof. Dr. Rosseforp Renttalp", "Prof. Dr. Erika Mustermann"),
  advisors: ("Dr. Karla Musterfrau",),
  type: "Master",
  // lang: "de",
  // typography: (font: "STIX Two Text", body-text-size: 12pt),
  // layout: (for-print: true, toc-depth: 2),
  // appearance: (accent-color: rgb("#B1063A")),
  // labels: (declaration-city: "Berlin"),
)

#abstract[Some abstract]
#abstract-de[Der deutsche Abstract...]
#acknowledgements[Thanks to ...]
#acronyms[API -- Application Programming Interface]
#ai-declaration[Describe any use of generative AI tools here.]

= Introduction
... your content ...

#bibliography("references.bib")

#appendix[
  == Additional Results
  ... appendix content ...
]
```

`professors` and `advisors` are ordered tuples. Their entries appear in the
given order, one name per line, on the title page. A tuple containing one person
requires a trailing comma, for example `("Dr. Karla Musterfrau",)`.

Keep thesis metadata and settings in `project.with`. Add optional document
sections with the imported marker functions. Missing markers omit their section
entirely. Abstracts, acknowledgements, and acronyms are always rendered in that
order, regardless of where their markers appear; repeated markers of one kind
are combined in source order.

Use Typst's native `bibliography` function. The template localizes its heading
and starts it on a new page. Content passed to `appendix` is rendered after the
bibliography under a localized appendix heading. Start each appendix with `==`;
the template resets its numbering to A, B, and so on.

Use `ai-declaration` to disclose generative AI tools in the final signed
declaration. Repeated markers are combined after the authorship statement and
before the place, date, and signature. Without one, the regular declaration is
rendered unchanged.

Keep the declaration concise. If detailed documentation of tools, prompts, or
affected passages is required, place it in an appendix and refer to it from the
declaration.

## Migrating from 0.2

- Move `abstract`, `abstract-de`, `acknowledgements`, `acronyms`, and
  `ai-declaration` out of `project.with` and call their marker functions instead.
- Replace the `bibliography` project argument with Typst's native
  `#bibliography(...)` call.
- Chapters now start on new pages by default. Set
  `layout: (chapter-pagebreak: false)` to retain continuous chapters.
- Table text and all figure captions default to 9pt. Override them with
  `typography: (table-text-size: ..., caption-text-size: ...)`.

## Logo Usage

Please note the logo usage guidelines of University of Potsdam ([UP Logo Usage Guidelines](https://www.uni-potsdam.de/fileadmin/projects/zim/files/MMP/PDF_Dateien_MMP/250509-Leitfaden_DigitalPrint-web.pdf)) and Hasso Plattner Institute ([HPI Logo Usage Guidelines](https://hpi.de/en/imprint/)). The logos are subject to copyright of the respective institutions.
