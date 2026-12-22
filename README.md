# Personal academic website (Quarto)

- Preview: `quarto preview`
- Publish: `quarto publish gh-pages`
- Placeholders to replace: name, photo (`images/profile.svg`), links in `_quarto.yml`, CV at `files/cv.pdf`.

## CV
- Source: `cv/cv.typ` (Typst, bundled with Quarto).
- Public PDF (no date of birth / private mail), linked from the site: `quarto typst compile cv/cv.typ files/cv.pdf --root .`
- Full PDF (with date of birth and private mail, not linked, not committed): run `cv/build-full.sh` (git-ignored script that passes the private values).

## Personal photos
- Drop originals (JPG/HEIC) into `images/personal/`. They are git-ignored and never published.
- Browsers cannot show HEIC and phone photos carry GPS data, so convert each photo to a resized JPG without metadata into `images/personal/web/`, then list it in `personal.qmd` (`![Caption](images/personal/web/yourfile.jpg)`).
