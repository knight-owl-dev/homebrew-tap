LINT_TARGETS := lint-brew lint-action lint-md
SKIP ?=

# brew style runs on Linux brew with the checkout mounted at its tap path, as in
# CI: host brew also indexes its installed clone of this tap and reports every
# constant as defined twice.
LINT_IMAGE := homebrew-tap-lint
TAP_PATH := /home/linuxbrew/.linuxbrew/Homebrew/Library/Taps/knight-owl-dev/homebrew-tap
DOCKER_TTY ?= $(shell test -t 0 && echo -t)
LINT_RUN = docker run --rm --init $(DOCKER_TTY)

.PHONY: help lint lint-image lint-brew lint-action lint-md lint-fix lint-brew-fix lint-md-fix

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-14s %s\n", $$1, $$2}'

lint: $(filter-out $(SKIP),$(LINT_TARGETS)) ## Run all linters

lint-image:
	@docker build -q -t $(LINT_IMAGE) docker/lint >/dev/null

lint-brew: lint-image ## Check Ruby and shell style (brew style, in Docker)
	$(LINT_RUN) -v "$(CURDIR):$(TAP_PATH):ro" $(LINT_IMAGE) brew style knight-owl-dev/tap
	@echo "OK"

lint-action: ## Check GitHub Actions (actionlint, validate-action-pins)
	actionlint .github/workflows/*.yml
	@echo "OK"
	validate-action-pins .github/workflows/*.yml
	@echo "OK"

lint-md: ## Check Markdown (markdownlint)
	markdownlint-cli2 "**/*.md" "!.scratch"
	@echo "OK"

lint-fix: lint-brew-fix lint-md-fix ## Fix all auto-fixable issues

lint-brew-fix: lint-image ## Fix Ruby and shell style issues
	$(LINT_RUN) -v "$(CURDIR):$(TAP_PATH)" $(LINT_IMAGE) brew style --fix knight-owl-dev/tap
	@echo "OK"

lint-md-fix: ## Fix Markdown issues
	markdownlint-cli2 --fix "**/*.md" "!.scratch"
	@echo "OK"
