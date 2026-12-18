.PHONY: build test demo grafico serve assets check clean
build:
	cargo build --release
test:
	cargo test
demo: build
	./bin/ara2035 demo
grafico: build
	./bin/ara2035 grafico assets/grafico.svg
serve: build
	./bin/ara2035 serve
assets:
	python3 tools/make_assets.py
check: test
	cargo build --release
	./bin/ara2035 grafico /tmp/ara2035-grafico-check.svg
	diff assets/grafico.svg /tmp/ara2035-grafico-check.svg
	./bin/ara2035 demo > /dev/null
	./bin/ara2035 plan exemplo/items.json > /dev/null
clean:
	cargo clean
