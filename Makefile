# Game Over (Dinamic, MSX, cinta de dos caras) - desensamblado
#
# Cada cara es una parte del juego: un cargador en BASIC y tres BIN. La pantalla de carga es igual en las dos. tools/modulos.py dice que
# trozo de la cinta es cada listado y donde se ejecuta.
#
# Las cintas no se distribuyen: hacen falta en la raiz, gameover_a.tsx y gameover_b.tsx.

TSX_A = gameover_a.tsx
TSX_B = gameover_b.tsx
SHA_A = a4dd9bd24be5f96300cfd64b8ac77a30c1393689c8c730dcd7de536886e14056
SHA_B = 97825b426fe70132f8b507a1d5d647a6f2fe92ebc12e156a047ec178d5ef0cc6
SRC   = src
WORK  = work
W     = $(WORK)
SYMS  = $(W)/msx.sym
PY   ?= python3
PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
MSX_BIOS ?= C:/Users/Antxiko/Documents/openMSX/share/systemroms/vg8020_basic-bios1.rom
SALIDA ?= $(W)/web
export MSX_BIOS WORK W

MODS = pantalla rotulos programa_a motor_a biblioteca_a programa_b motor_b biblioteca_b
ORG_pantalla     = 0x9E98
ORG_rotulos      = 0xDFEA
ORG_programa_a   = 0x41A0
ORG_programa_b   = 0x41A0
ORG_motor_a      = 0x906A
ORG_motor_b      = 0x906A
ORG_biblioteca_a = 0xCE20
ORG_biblioteca_b = 0xCE20
TIT_pantalla     = GAME OVER - MSX (Dinamic) - la pantalla de carga (igual en las dos caras)
TIT_rotulos      = GAME OVER - MSX (Dinamic) - los rotulos del menu (iguales en las dos caras)
TIT_programa_a   = GAME OVER - MSX (Dinamic) - el programa de la primera parte (cara A)
TIT_programa_b   = GAME OVER - MSX (Dinamic) - el programa de la segunda parte (cara B)
TIT_motor_a      = GAME OVER - MSX (Dinamic) - dibujos, tablas y motor de la primera parte (cara A)
TIT_motor_b      = GAME OVER - MSX (Dinamic) - dibujos, tablas y motor de la segunda parte (cara B)
TIT_biblioteca_a = GAME OVER - MSX (Dinamic) - la biblioteca del compilador (cara A)
TIT_biblioteca_b = GAME OVER - MSX (Dinamic) - la biblioteca del compilador (cara B)

.PHONY: all cinta trace listado verify sanity densidad test test_juego imagenes gif sonidos coteja

all: listado verify sanity

$(TSX_A) $(TSX_B):
	@echo " Falta $@, y este repositorio NO la distribuye. Es Game Over (Dinamic) para MSX, una cara por fichero."
	@echo "     sha256 cara A: $(SHA_A)"
	@echo "     sha256 cara B: $(SHA_B)"
	@false

cinta: $(W)/.cinta
$(W)/.cinta: $(TSX_A) $(TSX_B) tools/tsx_parse.py tools/monta_cintas.py tools/modulos.py
	@echo "$(SHA_A)  $(TSX_A)" | shasum -a 256 -c -
	@echo "$(SHA_B)  $(TSX_B)" | shasum -a 256 -c -
	@$(PY) tools/tsx_parse.py $(TSX_A) $(W)/cinta_a --manifest >/dev/null
	@$(PY) tools/tsx_parse.py $(TSX_B) $(W)/cinta_b --manifest >/dev/null
	@$(PY) tools/monta_cintas.py prepara
	@touch $@

# Los cuatro trozos de cada parte se llaman unos a otros: se trazan juntos.
trace: $(W)/.traza
$(W)/.traza: $(W)/.cinta $(wildcard $(SRC)/*.entries) $(wildcard $(SRC)/*.nocode) tools/z80trace.py tools/traza.py
	$(PY) tools/traza.py
	@touch $@

# Las notas de cada listado, de lo escrito a mano (src/*.mano y src/variables_*.txt).
$(W)/.notas: $(W)/.traza $(wildcard $(SRC)/*.mano) $(wildcard $(SRC)/variables_*.txt) tools/anota.py tools/basic.py
	$(PY) tools/anota.py
	@touch $@

$(SRC)/%.asm: $(W)/.notas tools/mkasm.py
	$(PY) tools/mkasm.py $(W)/$*.raw $(ORG_$*) $(W)/$*.trace.json $(SRC)/$*.notes $(SYMS) $@ "$(TIT_$*)"

listado: $(MODS:%=$(SRC)/%.asm)

# Los listados dan los ficheros, y con ellos se montan las dos cintas enteras.
verify: listado
	@mkdir -p $(W)/monta
	@for m in $(MODS); do sh tools/verify_build.sh $(SRC)/$$m.asm $(W)/$$m.raw - sin $(W)/monta || exit 1; done
	@echo "== las dos cintas, montadas con lo reensamblado =="
	@$(PY) tools/monta_cintas.py monta $(W)/monta

# Lo que el reensamblado NO puede cazar: que unos datos se esten leyendo como codigo, o que un byte no este explicado.
sanity: listado
	@for m in $(MODS); do echo "================ $$m"; \
	  $(PY) tools/check_trace.py $(W)/$$m.trace.json $(SRC)/$$m.nocode && \
	  JUEGO=$$m $(PY) tools/check_datos_como_codigo.py $(W) $(SRC) && \
	  $(PY) tools/check_entradas.py $(SRC)/$$m.entries $(SRC)/$$m.notes $(SRC)/$$m.nocode && \
	  $(PY) tools/check_notas.py $(SRC)/$$m.notes $(SRC)/$$m.asm && \
	  $(PY) tools/valida_c.py $(SRC)/$$m.asm $(SRC)/$$m.notes && \
	  $(PY) tools/presupuesto.py $(W) $(SRC) $$m || exit 1; done

densidad:
	@for m in $(MODS); do echo "== $$m"; $(PY) tools/densidad.py $(SRC)/$$m.asm; done

test:
	@$(PY) -m unittest tests.test_listado -v

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar la cinta. Necesitan PIL, numpy y lameenc (PYIMG), gcc y, menos las imagenes, la BIOS de un MSX1.
# ---------------------------------------------------------------------------
test_juego: listado
	$(PYIMG) -m unittest tests.test_juego -v

imagenes: cinta
	$(PYIMG) tools/imagenes.py $(SALIDA)/imagenes
	$(PYIMG) tools/mapas.py $(SALIDA)/imagenes

gif: cinta
	$(PYIMG) tools/escenas.py $(SALIDA)/gif

sonidos: cinta
	$(PYIMG) tools/sonidos.py $(SALIDA)/audio

coteja: cinta
	$(PYIMG) tools/coteja.py

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	rm -rf $(WORK)/_site
	$(JEKYLL) build -s docs -d $(WORK)/_site
	python3 tools/check_enlaces.py $(WORK)/_site

.PHONY: web
