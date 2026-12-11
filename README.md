# cv

My CV, for master's applications (see `graduate`) and internship/job applications. Written in
Typst: `cv.typ` is the content, `template.typ` the layout, `fonts/` IBM Plex Sans and Mono (OFL,
see `fonts/OFL.txt`). Published at https://a-alperen-sen.github.io/cv/ (the full CV) and
https://a-alperen-sen.github.io/cv/cv-short.pdf (one page).

## Build

Two versions from one source: the full CV (two pages) and a one-page version that leaves out
whatever `cv.typ` wraps in `full-only[...]`.

```sh
make          # both PDFs; make full / make short for one
make watch    # rebuild both on every save
```

The `Makefile` holds the `typst` commands. Pushing to GitHub publishes: the workflow in
`.github/workflows/pages.yml` builds both PDFs with the same commands and serves them with
GitHub Pages, a minute or two later.

## Design

Each section opens with its name between two hairlines; under it, every entry has its date in a
narrow left column and everything else in the right one. Grouping comes from three sizes of gap
(between sections, between entries, inside an entry). Three levels of emphasis (semibold titles,
regular text, grey details in Plex Mono) and one accent, `accent` in `template.typ`, for section
names and bullets. The header (name, then contacts with drawn icons) is centred. The side margins
are the widest at which the short version still fits on one page.

An `entry` takes one kind of fact per slot: `tech`, `place` (only ever a place), `who` (people,
with their relation: "supervised by …") and `note` (a grade, how selective it was). Surnames go through `surname("…")`, which fakes small capitals, since Plex has none.
