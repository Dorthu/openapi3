PYTHON ?= python3

.PHONY: clean
clean:
	rm -rf dist

.PHONY: build
build: clean
	$(PYTHON) -m build

.PHONY: release
release: build
	twine upload dist/*
