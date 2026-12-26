CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4564-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4564 demo
grafico:
	./bin/ara4564 grafico assets/grafico.svg
serve:
	./bin/ara4564 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4564 demo
	./bin/ara4564 grafico /tmp/ara4564-grafico.svg
	diff assets/grafico.svg /tmp/ara4564-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4564-bin
clean:
	rm -f bin/ara4564-bin
