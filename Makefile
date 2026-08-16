PYTHON ?= python3

.PHONY: clean
clean:
	mkdir -p dist
	rm dist/*

.PHONY: build
build: clean
	$(PYTHON) setup.py sdist
	$(PYTHON) setup.py bdist_wheel --universal


.PHONY: release
release: build
	twine upload dist/*
