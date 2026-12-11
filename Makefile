# Build both versions of the CV. See README.md.
#   make         both PDFs (only what changed since the last build)
#   make full    cv.pdf
#   make short   cv-short.pdf
#   make watch   rebuild both on every save (Ctrl-C to stop)
#   make clean   delete the PDFs

TYPST   := typst compile --font-path fonts --ignore-system-fonts
SOURCES := cv.typ template.typ $(wildcard fonts/*)

all: cv.pdf cv-short.pdf

full: cv.pdf
short: cv-short.pdf

cv.pdf: $(SOURCES)
	$(TYPST) cv.typ $@

cv-short.pdf: $(SOURCES)
	$(TYPST) --input short=true cv.typ $@

# typst watch follows one output, so run two in parallel; Ctrl-C stops both.
watch:
	$(MAKE) -j2 watch-full watch-short

watch-full:
	typst watch --font-path fonts --ignore-system-fonts cv.typ cv.pdf

watch-short:
	typst watch --font-path fonts --ignore-system-fonts --input short=true cv.typ cv-short.pdf

clean:
	rm -f cv.pdf cv-short.pdf

.PHONY: all full short watch watch-full watch-short clean
