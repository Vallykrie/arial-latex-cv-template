SOURCE := example.tex
export SOURCE_DATE_EPOCH := 1789405200

.PHONY: all clean

all:
	latexmk -xelatex -interaction=nonstopmode -halt-on-error $(SOURCE)

clean:
	latexmk -c $(SOURCE)
