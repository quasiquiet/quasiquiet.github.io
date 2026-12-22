pages := $(patsubst %.md,%.html,$(wildcard *.md))

.PHONY: all
all: $(pages)

%.html: %.md template.html macros.tex
	pandoc -f markdown --math-method=mathml --shift-heading-level-by=1 --template=template.html -o $@ macros.tex $<
