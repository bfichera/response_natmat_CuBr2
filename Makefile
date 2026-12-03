.PHONY: main clean FORCE

SRC_DIR := src
OUTDIR := ..
AUXDIR := .build
LATEXMK := latexmk
PDFLATEX := lualatex -interaction nonstopmode
DETAILED_TRSHG_FIGURE := ../../analysis/referee_report/referee1/comment1/trshg/detailed_trshg.pdf
STATIC_FIGURE := ../../analysis/referee_report/referee1/comment1/trshg/plots_C_1/with_legend_both_result.pdf
PURESTATIC_FIGURE := ../../analysis/referee_report/referee1/comment1/trshg/plots_C_1/with_legend_pure_result.pdf
CRYSTALSTRUCTURE_FIGURE := ../../main/src/supgfx/pdf/crystal_structure.pdf

BIB_FILES := $(wildcard src/bib/*)

main: natmat-response.pdf

natmat-response.pdf: FORCE main.bib $(DETAILED_TRSHG_FIGURE) $(STATIC_FIGURE) $(PURESTATIC_FIGURE) $(CRYSTALSTRUCTUREFIGURE)
	cp "$(DETAILED_TRSHG_FIGURE)" src/fig/detailed_trshg.pdf && \
	cp "$(STATIC_FIGURE)" src/fig/static.pdf && \
	cp "$(PURESTATIC_FIGURE)" src/fig/purestatic.pdf && \
	cp "$(CRYSTALSTRUCTURE_FIGURE)" src/fig/crystal_structure.pdf && \
	cd "$(SRC_DIR)" && \
	$(LATEXMK) -lualatex="$(PDFLATEX)" -output-directory="$(OUTDIR)" -aux-directory="$(AUXDIR)" -pdf main.tex && \
	mv ../main.pdf ../natmat-response.pdf

clean:
	cd "$(SRC_DIR)" && \
	$(LATEXMK) -output-directory="$(OUTDIR)" -aux-directory="$(AUXDIR)" -c -pdf main.tex

main.bib: $(BIB_FILES)
	cat "$(SRC_DIR)"/bib/* > src/main.bib
