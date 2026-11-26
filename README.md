# Crimson Pro Signum

Crimson Pro Signum is derived from [Crimson Pro](https://github.com/Fonthausen/CrimsonPro) (designed by Jacques Le Bailly, commit `475ca6a`), extended with the Karmazsin Szignum (MKL logomark) in standalone, squared, and circled variants via Standard Ligatures (`liga`).

## The Karmazsin Szignum

When Standard Ligatures (`liga`) are enabled, typing the following sequences produces the corresponding MKL logomark glyph:

| Variant | Sequence | Glyph |
| :--- | :--- | :---: |
| Standalone | `:MKL:` | <img alt="MKL standalone" src="assets/mkl-standalone-dark-mode.svg#gh-dark-mode-only" height="36"><img alt="MKL standalone" src="assets/mkl-standalone-light-mode.svg#gh-light-mode-only" height="36"> |
| Squared | `:MKL::` | <img alt="MKL squared" src="assets/mkl-squared-dark-mode.svg#gh-dark-mode-only" height="36"><img alt="MKL squared" src="assets/mkl-squared-light-mode.svg#gh-light-mode-only" height="36"> |
| Circled | `:MKL:::` | <img alt="MKL circled" src="assets/mkl-circled-dark-mode.svg#gh-dark-mode-only" height="36"><img alt="MKL circled" src="assets/mkl-circled-light-mode.svg#gh-light-mode-only" height="36"> |

### Anatomy

Constructed from `U+203A` (single right guillemet) in Crimson Pro Signum Regular (400), with clockwise rotations of `90°` for capital M, `180°` for capital K, and `135°` for capital L:

<img alt="MKL anatomy" src="assets/mkl-anatomy-dark-mode.svg#gh-dark-mode-only" height="360"><img alt="MKL anatomy" src="assets/mkl-anatomy-light-mode.svg#gh-light-mode-only" height="360">

The side length of the smallest square is `1`, while the side length of the largest square (and the diameter of the largest circle) is `φ`. The two inner guide circles define the optical centering boundaries for the Karmazsin Szignum within the circled variant.

### One canonical mockup

| Variant | Preview |
| :--- | :---: |
| 3:2 ratio | <img alt="One MKL canonical 3:2 mockup" src="assets/mkl-3x2-mockup.webp" height="36" /> |
| Squared | <img alt="One MKL canonical squared mockup" src="assets/mkl-squared-mockup.webp" height="36" /> |
| Circled | <img alt="One MKL canonical circled mockup" src="assets/mkl-circled-mockup.webp" height="36" /> |

This canonical visual presentation of the Karmazsin Szignum was created using the free PSD from [Rustic Wooden Sign Logo Mockup](https://pixelbuddha.net/mockups/9-rustic-wooden-sign-logo-mockup-free-download) (by Pixelbuddha Studio).

### History

Finalized on October 16, 2025, the MKL logomark remained unchanged in active use for over a year, confirming its form in practice. On November 26, 2026, it received its formal name, Karmazsin Szignum, and was also incorporated into this typeface release.

## Building

To build the fonts manually, install `uv`, `yq`, `harfbuzz`, `pkg-config`, and `cairo`. On macOS with Homebrew:

```bash
brew install uv yq harfbuzz pkg-config cairo
```

Then run:

* `make build` to produce font files.
* `make test` to run FontBakery quality assurance tests.
* `make proof` to generate HTML proof files.
* `make clean` to remove the virtual environment and temporary files.

### Continuous Integration

GitHub Actions automatically builds the fonts and runs FontBakery quality assurance checks on pushes to `master`, while keeping `make proof` available on demand via manual workflow dispatch (`workflow_dispatch`) when visual proof generation is needed.

## License

This Font Software is licensed under the SIL Open Font License, Version 1.1. See `OFL.txt` for the full license text, or visit [https://openfontlicense.org](https://openfontlicense.org) and [https://scripts.sil.org/OFL](https://scripts.sil.org/OFL) for additional information and the FAQ.