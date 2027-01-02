# Checks of the plugin, run in a checkout of the application (its ADR 057).
# APP is the folder of the application; with the plugin in plugins/ed-visit of the application it is ../..
APP ?= ../..
PHP ?= php
# The folder of the plugin inside the application. The JavaScript tools need it, because their rules depend on the path.
PLUGIN = plugins/ed-visit
JS_FILES = "$(PLUGIN)/{assets,data-prep,tests/JavaScript}/**/*.js"
JSON_FILES = "$(PLUGIN)/{data-prep,tests/JavaScript,src/Application/Catalog}/**/*.json"

.DEFAULT_GOAL := help
.PHONY: help install test coverage test-js phpstan psalm security rector cs cs-fix twig js js-fix translations check

help: ## Show the targets
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*## "}; {printf "  %-13s %s\n", $$1, $$2}'

# Composer links the folder of the plugin, and Symfony Flex adds the bundle to config/bundles.php. The plugin needs
# application 0.6.0-beta: remove the version line when the application has this version.
install: ## Add the plugin to the application (changes its composer.json, composer.lock and bundles: use a separate checkout)
	@cd $(APP) && composer config version 0.6.0-beta
	@cd $(APP) && composer config repositories.ed-visit \
		'{"type": "path", "url": "$(PLUGIN)", "options": {"versions": {"nplhse/cois-ed-visit": "dev-main"}}}'
	@cd $(APP) && composer require nplhse/cois-ed-visit:dev-main --no-scripts --no-interaction --no-progress

test: ## Run the plugin tests in the kernel of the application (PATH_ARG limits them)
	@APP=$(abspath $(APP)) $(PHP) -d memory_limit=-1 $(APP)/vendor/bin/phpunit -c phpunit.dist.xml $(PATH_ARG)

coverage: ## Run the plugin tests with code coverage of src/ (needs PCOV or Xdebug), reports in var/coverage
	@APP=$(abspath $(APP)) XDEBUG_MODE=coverage $(PHP) -d memory_limit=-1 $(APP)/vendor/bin/phpunit -c phpunit.dist.xml \
		--coverage-clover var/coverage/clover.xml --log-junit var/coverage/junit.xml $(PATH_ARG)

test-js: ## Run the JavaScript tests
	@cd $(APP) && node --test "$(PLUGIN)/tests/JavaScript/**/*.test.js"

phpstan: ## Analyse the plugin with PHPStan
	@APP=$(abspath $(APP)) $(PHP) -d memory_limit=-1 $(APP)/vendor/bin/phpstan analyse -c phpstan.dist.neon --no-progress

psalm: ## Analyse the plugin with Psalm
	@cd $(APP) && $(PHP) -d memory_limit=-1 vendor/bin/psalm --config=$(PLUGIN)/psalm.xml --no-progress

security: ## Run the Psalm taint analysis (SARIF=results.sarif also writes a report)
	@cd $(APP) && $(PHP) -d memory_limit=-1 vendor/bin/psalm --config=$(PLUGIN)/psalm.xml --taint-analysis --no-progress $(if $(SARIF),--report=$(SARIF))

rector: ## Check for Rector changes without applying them
	@cd $(APP) && $(PHP) -d memory_limit=-1 vendor/bin/rector process --config=$(PLUGIN)/rector.php --dry-run --no-progress-bar

cs: ## Check the code style with PHP-CS-Fixer
	@APP=$(abspath $(APP)) $(PHP) $(APP)/vendor/bin/php-cs-fixer fix --dry-run --diff

cs-fix: ## Fix the code style with PHP-CS-Fixer
	@APP=$(abspath $(APP)) $(PHP) $(APP)/vendor/bin/php-cs-fixer fix

twig: ## Lint the Twig templates (syntax and code style)
	@cd $(APP) && $(PHP) bin/console lint:twig $(PLUGIN)/templates --env=prod
	@cd $(APP) && $(PHP) vendor/bin/twig-cs-fixer lint $(PLUGIN)/templates

# The two checks of the application also read its own translation files.
translations: ## Lint the translation files: syntax, formal address in German, no key twice
	@cd $(APP) && $(PHP) bin/console lint:xliff $(PLUGIN)/translations
	@cd $(APP) && $(PHP) bin/check-german-address
	@cd $(APP) && $(PHP) bin/check-translation-keys

js: ## Check the JavaScript with Prettier and ESLint
	@cd $(APP) && npx --no-install prettier --check $(JS_FILES) $(JSON_FILES)
	@cd $(APP) && npx --no-install eslint $(PLUGIN)/assets $(PLUGIN)/data-prep/js $(PLUGIN)/tests/JavaScript

js-fix: ## Fix the JavaScript with Prettier and ESLint
	@cd $(APP) && npx --no-install prettier --write $(JS_FILES) $(JSON_FILES)
	@cd $(APP) && npx --no-install eslint --fix $(PLUGIN)/assets $(PLUGIN)/data-prep/js $(PLUGIN)/tests/JavaScript

check: phpstan psalm rector cs twig translations js ## Run all checks without the tests
