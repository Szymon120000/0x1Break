# Top-level orchestration for the D84AP SPTM static-research project.
# Everything here is host-side static analysis, evidence checking, or
# host-compiled tests.  Nothing talks to a live device.

PYTHON ?= python3

.PHONY: all validate evidence verify test test-host test-host-san test-device \
	clean

all: validate

# Regenerate deterministic evidence/trace files and verify them independently.
validate:
	$(MAKE) evidence
	$(MAKE) verify
	$(MAKE) -C host clean
	$(MAKE) -C host test
	$(MAKE) -C host test-san
	$(MAKE) -C device clean
	$(MAKE) -C device test

evidence:
	$(PYTHON) tools/gen_evidence.py

verify:
	$(PYTHON) tools/verify_evidence.py

test: test-host test-host-san test-device

test-host:
	$(MAKE) -C host test

test-host-san:
	$(MAKE) -C host test-san

test-device:
	$(MAKE) -C device test

clean:
	$(MAKE) -C host clean
	$(MAKE) -C device clean
	rm -rf tools/__pycache__
