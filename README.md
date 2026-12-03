# portfolio

Personal resume / portfolio website. Plain HTML, no build step.

## CV

Built with [Typst](https://typst.app). The one-page CV comes from `cv.typ` and the two-page CV from `cv-2page.typ`. `cv.pdf` is the copy the site links to.

```sh
typst compile cv.typ cv-1page.pdf
typst compile cv-2page.typ cv-2page.pdf
cp cv-2page.pdf cv.pdf
```
