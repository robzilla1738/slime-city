SLIME ?= slime
NAGA ?= naga
all: index.html
build/city.slime: $(wildcard src/*.slime)
	@mkdir -p build
	cat $^ > $@
build/city.wasm: build/city.slime
	$(SLIME) build $< --lib --target web --release --host-allocator --out build > build/compile.log
	$(NAGA) --keep-coordinate-space --profile es300 --entry-point lens build/city.wgsl build/main.vert
	$(NAGA) --keep-coordinate-space --profile es300 --entry-point expose build/city.wgsl build/main.frag
	$(NAGA) --keep-coordinate-space --profile es300 --entry-point solar build/city.wgsl build/depth.vert
	$(NAGA) --keep-coordinate-space --profile es300 --entry-point occlude build/city.wgsl build/depth.frag
build/pack/pack: host/pack.slime
	@mkdir -p build
	$(SLIME) build $< --target native --release -o build/pack > build/pack.log
index.html: build/city.wasm build/pack/pack host/page.html $(wildcard assets/*)
	build/pack/pack < host/page.html > build/index.html
	mv build/index.html $@
build/spec.slime: build/city.slime tests/game.slime
	cat $^ > $@
test: build/spec.slime
	$(SLIME) test $<
.PHONY: all test
.DELETE_ON_ERROR:
