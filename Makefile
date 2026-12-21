CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3720-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3720 demo
grafico:
	./bin/ara3720 grafico assets/grafico.svg
serve:
	./bin/ara3720 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3720 demo
	./bin/ara3720 grafico /tmp/ara3720-grafico.svg
	diff assets/grafico.svg /tmp/ara3720-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3720-bin
clean:
	rm -f bin/ara3720-bin
