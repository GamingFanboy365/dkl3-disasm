# make            build every version whose base ROM is present in baseroms/
# make us         build one version (us, reva, proto, jpproto, jp)
# make compare    build and check against roms.sha1
# make assets     extract levels, sprites, screens and text to assets/, for viewing
RGBDS ?=
RGBASM  := $(RGBDS)rgbasm
RGBLINK := $(RGBDS)rgblink

VERSIONS := us reva proto jpproto jp
AVAILABLE := $(foreach v,$(VERSIONS),$(if $(wildcard baseroms/$(v).gb),$(v)))
SRC := $(wildcard src/*.asm include/*.inc)
TOOLS := $(wildcard tools/pack.py tools/dkl3/*.py tools/dkl3/build_assets.json)

FLAG_us      := BUILD_US
FLAG_reva    := BUILD_REVA
FLAG_proto   := BUILD_PROTO
FLAG_jpproto := BUILD_JPPROTO
FLAG_jp      := BUILD_JP

.PHONY: all compare assets progress wiki clean $(VERSIONS)
.SECONDARY:

all: $(AVAILABLE)
	@test -n "$(AVAILABLE)" || (echo "No base ROMs found. See INSTALL.md."; exit 1)

$(VERSIONS): %: build/dkl3-%.gb

# Editable graphics and maps: missing files are unpacked from the ROM, existing ones are never overwritten.
# They are packed into build/VERSION/ whenever one changes.
data/%/.unpacked: baseroms/%.gb tools/dkl3/build_assets.json
	python3 tools/unpack.py $*

.SECONDEXPANSION:
build/%/.packed: data/%/.unpacked $$(wildcard data/$$*/*/*) $(TOOLS)
	python3 tools/pack.py $*

build/dkl3-%.o: $(SRC) baseroms/%.gb build/%/.packed
	$(RGBASM) -D $(FLAG_$*) -D 'BASEROM="baseroms/$*.gb"' -D 'ASSETS="build/$*/"' -o $@ src/main.asm

build/dkl3-%.gb: build/dkl3-%.o
	$(RGBLINK) -p 0 -n build/dkl3-$*.sym -m build/dkl3-$*.map -o $@ $<

compare: all
	@for v in $(AVAILABLE); do grep " build/dkl3-$$v.gb$$" roms.sha1 | sha1sum -c - || exit 1; done

assets:
	python3 tools/extract_assets.py

progress:
	RGBDS=$(RGBDS) python3 tools/progress.py

# check the articles in wiki/ and write their MediaWiki versions (needs pandoc)
wiki:
	python3 tools/build_wiki.py

clean:
	rm -rf build
