pages  := $(patsubst %.md,%.html,$(wildcard *.md))
PANDOC := pandoc -f markdown --math-method=mathml --shift-heading-level-by=1

.PHONY: all index.html
all: $(pages) index.html

%.html: %.md template.html macros.tex toggle.lua
	$(PANDOC) --lua-filter=toggle.lua --template=template.html -o $@ macros.tex $<

index.html:
	python3 lists.py | $(PANDOC) --template=home.html -o $@ macros.tex -

time: all
