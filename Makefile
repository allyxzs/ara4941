CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4941-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4941 demo
grafico:
	./bin/ara4941 grafico assets/grafico.svg
serve:
	./bin/ara4941 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4941 demo
	./bin/ara4941 grafico /tmp/ara4941-grafico.svg
	diff assets/grafico.svg /tmp/ara4941-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4941-bin
clean:
	rm -f bin/ara4941-bin
