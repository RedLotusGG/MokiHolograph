# Changelog

Notable changes to MokiHolograph are recorded in this file.

The project uses versioned releases. The version below is the planned first public release candidate; the release date will be added when it is published.

## [0.1.0-rc.1] — Unreleased

Initial release candidate of MokiHolograph, a multilingual LaTeX book class for scientific and academic writing.

### Added

- Modular class architecture based on the standard LaTeX `book` class, with 17 internal style modules.
- Five document language options: English, Simplified Chinese, French, German, and Japanese.
- Localized mathematical environment names, proof labels, bibliography and glossary titles, and intelligent cross-reference labels.
- Four built-in color themes (`blue`, `forest`, `mono`, and `wine`) and an interface for registering custom themes.
- Independent text and mathematics font selection, custom base font sizes, line spacing, and three page-layout presets.
- Classic, fancy, and geometric chapter headings; classic, geometric, and prism covers.
- Configurable running headers, footer placement, chapter-opening page styles, table of contents, and hyperlink appearance.
- Classic and boxed theorem environments, together with a public custom-theorem generator.
- Numeric, compressed numeric, bracketed superscript, author–year, and alphabetic citations.
- Independent standard and GB/T 7714-2005, 2015, and 2025 bibliography-format options, subject to availability of the corresponding BibLaTeX styles.
- Optional index, glossary, abbreviation list, and nomenclature systems.
- Localized appendix labels, front- and main-matter numbering, chapter-opening controls, and blank-page styling.
- Public configuration, book metadata, translation, theme, and diagnostics interfaces.
- English user manual, bilingual README files, a regression-test source, and release documentation.

### Fixed and refined

- Refined validation of class and custom-theme options.
- Improved localized reference names, including those for assumptions and numerical schemes.
- Adjusted header/footer and pagination behavior to support centered page numbers and avoid unwanted right-page openings when requested.
- Extended superscript citation commands to accept optional citation notes.
- Refined symbol-list registration to avoid inserting a paragraph immediately before the nomenclature heading.
- Corrected language diagnostics for unsupported engine combinations.
- Improved the order of appendices, back matter, and indexes in the test documents.
- Expanded the user manual with practical examples, configuration guidance, and troubleshooting.

### Known limitations

- Full regression testing across all languages, compilers, fonts, and optional systems is still in progress.
- Chinese and Japanese document modes require XeLaTeX or LuaLaTeX; the selected CJK language packages and fonts must be installed.
- The STIX and Pagella mathematics font options require a Unicode engine and the corresponding OpenType font.
- GB/T bibliography formats require the installed matching BibLaTeX styles, and bibliography processing requires Biber.
- Some layout configurations may require additional compilation passes for the contents, references, and optional lists.

### Distribution

- Distributed under the LaTeX Project Public License, version 1.3c.
- The distribution manifest identifies the files comprising the work.
- Author and current maintainer: Moki.

## Future releases

Subsequent releases will document new features, changes, fixes, and compatibility improvements here, with the release version and publication date.
