# portfolio

Personal resume / portfolio website. Plain HTML, no build step.

## CV

Built with [Typst](https://typst.app). The one-page CV comes from `cv.typ` and the two-page CV from `cv-2page.typ`. `cv.pdf` is the copy the site links to.

```sh
typst compile cv.typ cv-1page.pdf
typst compile cv-2page.typ cv-2page.pdf
cp cv-2page.pdf cv.pdf
```

## Deploying (two repos)

The site is live at two addresses, and each is served from its own repo:

- `arman.level-22.com` is served from this repo (`armanaydemir/portfolio`).
- `armanaydemir.com` is served from `armanaydemir/armanaydemir.com`, a copy of this repo. Locally it's in `../armanaydemir.com`. `armanaydemir.org` redirects to it from Namecheap.

**Every change has to be pushed to both.** After pushing here, run:

```sh
cd ../armanaydemir.com && git pull --no-rebase --no-edit https://github.com/armanaydemir/portfolio.git main && git push
```

Keep each repo's `CNAME` file pointing at its own domain. Don't copy one repo's `CNAME` into the other.
