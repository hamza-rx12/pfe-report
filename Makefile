IMAGE := pfe-report-build
UID := $(shell id -u)
GID := $(shell id -g)
DOCKER_RUN := docker run --rm --user $(UID):$(GID) -v "$(CURDIR)":/work -w /work $(IMAGE)

.PHONY: help image pdf watch clean todos wc shell

help:
	@echo "Targets:"
	@echo "  make image  - build the docker image (one-time, ~5 min download)"
	@echo "  make pdf    - compile build/main.pdf"
	@echo "  make watch  - rebuild on file changes (Ctrl-C to stop)"
	@echo "  make clean  - remove build artifacts"
	@echo "  make todos  - count TODO markers per chapter"
	@echo "  make wc     - word count per chapter (approx pages: words/300)"
	@echo "  make shell  - open a shell inside the build container"

image:
	docker build -t $(IMAGE) .

pdf:
	@mkdir -p build
	$(DOCKER_RUN) latexmk main.tex

watch:
	@mkdir -p build
	$(DOCKER_RUN) latexmk -pvc -view=none main.tex

clean:
	rm -rf build

todos:
	@printf "%-44s %s\n" "FILE" "TODOS"
	@printf "%-44s %s\n" "----" "-----"
	@for f in chapters/*.tex back/*.tex front/*.tex; do \
		[ -f "$$f" ] || continue; \
		c=$$(grep -cE '\\(twrite|tfig|tref|tdata|trev|todo)' "$$f" 2>/dev/null); \
		printf "%-44s %s\n" "$$f" "$${c:-0}"; \
	done

wc:
	@$(DOCKER_RUN) sh -c 'for f in chapters/*.tex; do printf "%-40s %s words\n" "$$f" "$$(texcount -inc -sum -1 "$$f" 2>/dev/null || echo ?)"; done'

shell:
	$(DOCKER_RUN) bash
