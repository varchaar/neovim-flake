.PHONY: test test-update shot report test-file

NIXVIM ?= $(shell nix build .#default --no-link --print-out-paths)/bin/nvim
LAZYVIM ?= ./result/bin/nvim
export NIXVIM LAZYVIM

# Capture screenshots for both configs
shot:
	@bash tests/run.sh shot

# Human-readable side-by-side report
report:
	@bash tests/run.sh report > tests/screenshots/REPORT.md

# Compare against committed references
test:
	@bash tests/run.sh test

# Force-regenerate all references
test-update:
	@rm -f tests/screenshots/*.txt
	@bash tests/run.sh shot

# Single case: make test-file CASE=whichkey
test-file:
	@bash tests/run.sh test --only $(CASE)
