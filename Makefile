all:
	pdflatex -output-directory=examples examples/first.tex

clean:
	rm -f examples/*.aux examples/*.log examples/*.toc examples/*.pdf