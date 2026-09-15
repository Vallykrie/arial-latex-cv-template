SOURCE := example.tex

.PHONY: all clean

all:
	latexmk -xelatex -interaction=nonstopmode -halt-on-error $(SOURCE)

clean:
	latexmk -c $(SOURCE)
