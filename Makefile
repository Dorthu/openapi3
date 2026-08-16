PYTHON ?= python3

.DEFAULT_GOAL := build

.PHONY: clean
clean:
	rm -rf dist

.PHONY: build
build: clean
	$(PYTHON) -m build

.PHONY: release
release: build
	twine upload dist/*
