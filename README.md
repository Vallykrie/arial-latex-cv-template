# Arial LaTeX CV Template

A compact, one-column, A4 CV template designed manually for readable PDF output and straightforward ATS text extraction. It does not derive from another CV template.

## Preview

![Example CV generated from the LaTeX template](assets/example-preview.png)

## Requirements

- XeLaTeX and `latexmk`
- LaTeX packages: `fontspec`, `geometry`, `enumitem`, `tabularx`, `titlesec`, `xcolor`, `hyperref`, and `microtype`
- A legally installed copy of Arial

Arial is proprietary and is not included in this repository. The class intentionally stops compilation when Arial is unavailable instead of silently changing the document's appearance.

## Build

```sh
make
```

The command compiles `example.tex` with XeLaTeX and creates `example.pdf`. Run `make clean` to remove LaTeX build files while retaining the PDF.

## Use

1. Copy `arialcv.cls` and `example.tex` into a new directory.
2. Rename `example.tex` and replace the generic content.
3. Keep the document class declaration as `\documentclass{arialcv}`.
4. Compile with `latexmk -xelatex your-file.tex`.

Reusable commands include `\cvheader`, `\cvsummary`, `\cventry`, the `cvitems` and `cvskills` environments, `\cvskill`, `\cveducation`, and `\cvachievement`.

The last argument of `\cventry` is the Technologies line. Leave it empty (`{}`) for a role without one, and the bullets start right under the title with no blank gap.

## License

The LaTeX source is available under the MIT License. Arial remains subject to its owner's license.
