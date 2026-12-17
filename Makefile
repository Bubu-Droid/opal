.DEFAULT_GOAL := help

help:
	@echo "usage: make -C step-<N> <target>"
	@echo "       make -C step-<N> help   (lists that step's targets)"

clean:
	rm -rf build
	find . -name '*.o' -delete

.PHONY: help clean
