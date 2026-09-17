TYPST ?= typst
PDF_FLAGS ?= --pdf-standard a-2b

.PHONY: all master bachelor watch check

all: master bachelor

master:
	mkdir -p build
	$(TYPST) compile main.typ build/master.pdf --input kind=master $(PDF_FLAGS)

bachelor:
	mkdir -p build
	$(TYPST) compile main.typ build/bachelor.pdf --input kind=bachelor $(PDF_FLAGS)

watch:
	mkdir -p build
	$(TYPST) watch main.typ build/thesis.pdf $(PDF_FLAGS)

check:
	python3 tests/verify.py
