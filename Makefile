.PHONY: default check test report treport lines md all kover diktat

check:
	./gradlew spotlessApply spotlessCheck spotlessKotlin detekt ktlintCheck diktatCheck --profile --daemon

default:
	 make check && make md

md:
	truncate -s0 README.md && cat config/main.md >> README.md && cat build/reports/detekt/detekt.md >> README.md && cat config/license.md >> README.md

all:
	make check && ./gradlew build && md

test:
	./gradlew test

report:
	./gradlew jacocoTestReport

treport:
	make test & make report

lines:
	find . -name '*.kt' | xargs wc -l

kover:
	./gradlew koverHtmlReport

diktat:
	./gradlew diktatCheck

detekt:
	./gradlew detekt

bump-gradle:
	chmod +x gradlew && ./gradlew wrapper --gradle-version 9.0

.DEFAULT_GOAL := default

# CI runner on this PC (.github/runner/README.md)
.PHONY: ci-runner-up ci-runner-down ci-runner-logs ci-runner-status ci-runner-remove
ci-runner-up:
	bash scripts/ci-runner.sh up

ci-runner-down:
	bash scripts/ci-runner.sh down

ci-runner-logs:
	bash scripts/ci-runner.sh logs

ci-runner-status:
	bash scripts/ci-runner.sh status

ci-runner-remove:
	bash scripts/ci-runner.sh remove
