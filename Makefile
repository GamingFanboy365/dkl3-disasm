# make            build every version whose base ROM is present in baseroms/
# make us         build one version (us, reva, proto, jpproto, jp)
# make compare    build and check against roms.sha1
# make assets     extract levels, sprites, screens and text to assets/
RGBDS ?=
RGBASM  := $(RGBDS)rgbasm
RGBLINK := $(RGBDS)rgblink

VERSIONS := us reva proto jpproto jp
AVAILABLE := $(foreach v,$(VERSIONS),$(if $(wildcard baseroms/$(v).gb),$(v)))
SRC := $(wildcard src/*.asm include/*.inc)

FLAG_us      := BUILD_US
FLAG_reva    := BUILD_REVA
FLAG_proto   := BUILD_PROTO
FLAG_jpproto := BUILD_JPPROTO
FLAG_jp      := BUILD_JP

.PHONY: all compare assets progress clean $(VERSIONS)
.SECONDARY:

all: $(AVAILABLE)
	@test -n "$(AVAILABLE)" || (echo "No base ROMs found. See INSTALL.md."; exit 1)

$(VERSIONS): %: build/dkl3-%.gb

build/dkl3-%.o: $(SRC) baseroms/%.gb
	@mkdir -p build
	$(RGBASM) -D $(FLAG_$*) -D 'BASEROM="baseroms/$*.gb"' -o $@ src/main.asm

build/dkl3-%.gb: build/dkl3-%.o
	$(RGBLINK) -p 0 -n build/dkl3-$*.sym -m build/dkl3-$*.map -o $@ $<

compare: all
	@for v in $(AVAILABLE); do grep " build/dkl3-$$v.gb$$" roms.sha1 | sha1sum -c - || exit 1; done

assets:
	python3 tools/extract_assets.py

progress:
	RGBDS=$(RGBDS) python3 tools/progress.py

clean:
	rm -rf build
