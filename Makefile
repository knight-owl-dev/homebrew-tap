LINT_TARGETS := lint-brew lint-action lint-md
SKIP ?=

.PHONY: help lint lint-brew lint-action lint-md lint-fix lint-brew-fix lint-md-fix

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  %-14s %s\n", $$1, $$2}'

lint: $(filter-out $(SKIP),$(LINT_TARGETS)) ## Run all linters

lint-brew: ## Check Ruby style (brew style)
	brew style Formula/ Manifests/ lib/ scripts/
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

lint-brew-fix: ## Fix Ruby style issues
	brew style --fix Formula/ Manifests/ lib/ scripts/
	@echo "OK"

lint-md-fix: ## Fix Markdown issues
	markdownlint-cli2 --fix "**/*.md" "!.scratch"
	@echo "OK"
