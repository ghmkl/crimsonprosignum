SOURCES=$(shell yq e '.sources.[] | sub("^","sources/")' sources/config.yaml )
FAMILY=$(shell yq e '.familyName' sources/config.yaml )

help:
	@echo "###"
	@echo "# Build targets for $(FAMILY)"
	@echo "###"
	@echo
	@echo "  make build: Builds the fonts and places them in the fonts/ directory"
	@echo "  make test:  Tests the fonts with fontbakery"
	@echo "  make proof: Creates HTML proof documents in the proof/ directory"
	@echo

build: build.stamp sources/config.yaml $(SOURCES)

venv: venv/touchfile

build.stamp: venv
	. venv/bin/activate; gftools builder sources/config.yaml && touch build.stamp

venv/touchfile: requirements.txt Makefile
	uv venv venv --python 3.12 --clear
	uv pip install --python venv/bin/python -r requirements.txt "gftools[qa]" "fontbakery[googlefonts]" diffenator2 "shaperglot<0.6" "setuptools<81"
	touch venv/touchfile

test: venv build.stamp
	- . venv/bin/activate; fontbakery check-googlefonts --html fontbakery-report.html --ghmarkdown fontbakery-report.md $(shell find fonts -type f ! -name ".*")

proof: venv build.stamp
	mkdir -p proof
	. venv/bin/activate; \
	diffenator2 proof fonts/variable/*.ttf -o proof/variable; \
	diffenator2 proof fonts/ttf/*.ttf -o proof/ttf

clean:
	find . -name ".DS_Store" -delete
	rm -rf venv build.stamp proof fontbakery-report.html fontbakery-report.md
	rm -rf venv
	find . -iname "*.pyc" -delete
