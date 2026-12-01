SCRIPT := ./scripts/scaffold.sh

MAKEFLAGS += --no-builtin-rules --no-print-directory

.PHONY: help
help:
	@$(SCRIPT) --help

# Semua goal seperti `mod:blog`, `file:x`, `app:y` ditangkap di sini.
# Script hanya dijalankan sekali, oleh goal pertama, dengan seluruh argumen.
.DEFAULT:
	@if [ "$@" = "$(firstword $(MAKECMDGOALS))" ]; then $(SCRIPT) $(MAKECMDGOALS); fi
