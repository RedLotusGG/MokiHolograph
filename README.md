# MokiHolograph

**A configurable, multilingual LaTeX book class for scientific writing.**

[中文说明](README_CN.md) · [User Manual (PDF)](docs/MokiHolograph-manual.pdf)

MokiHolograph extends the standard LaTeX `book` class with a consistent visual identity and concise configuration interfaces. It is intended for textbooks, lecture notes, scientific books, and research documentation.

The central idea is to separate content from presentation: authors select the language, typography, layout, and visual style through class options, while retaining familiar LaTeX commands and document structures.

This is an initial exploration of LaTeX document class development. More refined features and visually sophisticated designs are planned for future releases.

**Version:** 0.1 (release candidate). Some compiler and optional-package combinations are still being evaluated.

## Features

- **Multilingual typesetting:** English, Simplified Chinese, French, German, and Japanese, with localized mathematical environments and document labels.
- **Consistent visual design:** four built-in color themes, custom theme registration, three cover styles, and three chapter-heading styles.
- **Flexible typography and layout:** independent text and mathematics font choices, custom font size, line spacing, page geometry, and header/footer settings.
- **Scientific writing:** traditional or boxed theorem environments, user-defined mathematical environments, equations, and intelligent cross-references.
- **Bibliography:** numerical, compressed numerical, superscript, author–year, and alphabetic citations; optional GB/T 7714 bibliography styles.
- **Book organization:** front matter, main matter, appendices, index, glossary, abbreviations, and nomenclature.

## Quick start

Place `MokiHolograph.cls` and all `MokiHolograph-*.sty` module files in the project root. Create a document using the following example:

```latex
\documentclass[
    lang=en,
    theme=blue,
    oneside,
    chapteropen=any
]{MokiHolograph}

\mokibooksetup{
    title={Numerical Methods},
    author={Your Name},
    date={\today}
}

\begin{document}

\maketitle
\frontmatter
\tableofcontents

\mainmatter
\chapter{Introduction}

\begin{definition}\label{def:scalar}
A scalar quantity has magnitude but no direction.
\end{definition}

See \cref{def:scalar}.

\end{document}
```

Use XeLaTeX for the first compilation. Additional passes may be needed to populate the table of contents and cross-references.

## Installation

### Overleaf

1. Download the repository as a ZIP archive and upload the project to Overleaf, or upload the class file and all internal style files to an existing project.
2. Create a source file with the quick-start example and select it as the **Main document**.
3. Select **XeLaTeX** as the compiler and recompile.

There is no need to load the internal `MokiHolograph-*.sty` modules manually.

### Local TeX installation

Use a recent TeX Live or MiKTeX distribution. Run the following command from the project root, replacing `main.tex` with the name of your main document if necessary:

```bash
latexmk -xelatex main.tex
```

If using the optional bibliography or index, ensure that Biber or MakeIndex, respectively, is installed. The GB/T 7714 formats require the corresponding BibLaTeX style files. Selected OpenType fonts and language packages must also be available.

### Language and compiler requirements

| Language | Option | Compiler requirements |
| --- | --- | --- |
| English | `en` | pdfLaTeX, XeLaTeX, or LuaLaTeX |
| Simplified Chinese | `cn` | XeLaTeX or LuaLaTeX; CTeX and Fandol |
| French | `fr` | pdfLaTeX, XeLaTeX, or LuaLaTeX |
| German | `de` | pdfLaTeX, XeLaTeX, or LuaLaTeX |
| Japanese | `ja` | XeLaTeX or LuaLaTeX; Japanese typesetting support and Harano Aji fonts |

The table identifies intended engine choices, not a guarantee that every combination has passed regression testing. XeLaTeX is the recommended starting point. The `stix` and `pagella` mathematics font options require a Unicode engine.

## Configuration

Change the appearance of a document through class options, for example:

```latex
\documentclass[
    lang=en,
    theme=forest,
    font=palatino,
    chapterstyle=geometric,
    theoremstyle=boxed,
    coverstyle=prism,
    layout=compact,
    footerstyle=center
]{MokiHolograph}
```

Choose only the options you need; unspecified options use their defaults. The full list of options, defaults, and public commands is documented in the manual.

For numerical references with superscript citations, a Chinese-language document might use:

```latex
\documentclass[
    lang=cn,
    bibstyle=numeric-super,
    bibformat=gb7714-2015
]{MokiHolograph}
\addbibresource{references.bib}
```

The document language, numerical citation appearance, and bibliography format are independent choices. Add `\cite{key}` in the text and `\mokiprintbibliography` where the reference list should appear.

## Documentation and examples

- [English user manual (PDF)](docs/MokiHolograph-manual.pdf)
- [Manual LaTeX source](docs/MokiHolograph-manual.tex)
- [Example document](main.tex)
- [Minimal example](examples/minimal.tex)
- [Full example](examples/full-example.tex)
- [Sample bibliography database](references.bib)

The class file and internal modules are kept in the repository root so that the sources can be used directly in an Overleaf project.

## Development and feedback

MokiHolograph is under active development. If you encounter a problem, please open an issue with the compiler, TeX distribution version, class options, first error message, and a minimal example that reproduces the problem.

**Author and maintainer:** Moki

## License

Copyright © 2026 Moki.

MokiHolograph is distributed under the
[LaTeX Project Public License, version 1.3c](LICENSE).
