# portfolio

Personal resume / portfolio website. Plain HTML, no build step.

## CV

The CV is built from `cv.typ` with [Typst](https://typst.app). `cv.pdf` is the copy the site links to.

```sh
typst compile cv.typ cv-1page.pdf
typst compile --input long=1 cv.typ cv-2page.pdf
cp cv-2page.pdf cv.pdf
```
