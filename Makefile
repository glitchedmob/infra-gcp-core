.PHONY: help tf-init tf-validate tf-format tf-lint tf-lint-fix

TF_DIR := src/tf
TOFU ?= tofu

help:
	@echo "OpenTofu commands:"
	@echo "  Initialize:   make tf-init [ARGS='-backend=false']"
	@echo "  Validate:     make tf-validate"
	@echo "  Format check: make tf-format"
	@echo "  Format fix:   make tf-lint-fix"

tf-init:
	$(TOFU) -chdir=$(TF_DIR) init $(ARGS)

tf-validate:
	$(TOFU) -chdir=$(TF_DIR) validate

tf-format:
	$(TOFU) -chdir=$(TF_DIR) fmt -check -recursive

tf-lint: tf-format

tf-lint-fix:
	$(TOFU) -chdir=$(TF_DIR) fmt -recursive
