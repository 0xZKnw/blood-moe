BLOOD ?= $(shell command -v blood 2>/dev/null || echo "$(HOME)/.blood/bin/blood")

.PHONY: all test test-release check lint verify clean

all: test

test:
	$(BLOOD) test

test-release:
	$(BLOOD) test --release

check:
	$(BLOOD) check

lint:
	$(BLOOD) lint

verify: check lint test test-release

clean:
	rm -rf .blood moe/.blood target
