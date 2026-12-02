HUGO_IMAGE ?= $(shell grep '^image:' statichost.yml | cut --delimiter ':' --fields 2- | xargs)
CONTAINER_ENGINE ?= docker
CACHE_VOLUME ?= website-build-cache
CONTAINER_USER := $(shell id --user):$(shell id --group)
WORKDIR := /src
HUGO_ARGS ?=

CONTAINER_RUN = $(CONTAINER_ENGINE) run --rm \
	--user $(CONTAINER_USER) \
	--env HOME=/tmp \
	--env HUGO_CACHEDIR=/go/hugo_cache \
	--volume $(CACHE_VOLUME):/go \
	--volume $(CURDIR):$(WORKDIR) \
	--workdir $(WORKDIR)

CONTAINER_RUN_INTERACTIVE = $(CONTAINER_RUN) \
	--interactive \
	--tty \
	--publish 1313:1313

.PHONY: build serve shell clean clean-all update-modules

build:
	$(CONTAINER_RUN) $(HUGO_IMAGE) sh ./scripts/build.sh $(HUGO_ARGS)

serve:
	$(CONTAINER_RUN_INTERACTIVE) $(HUGO_IMAGE) sh ./scripts/serve.sh $(HUGO_ARGS)

shell:
	$(CONTAINER_RUN_INTERACTIVE) $(HUGO_IMAGE) sh

clean:
	sh ./scripts/clean.sh

clean-all:
	sh ./scripts/clean-all.sh

update-modules:
	$(CONTAINER_RUN) $(HUGO_IMAGE) hugo mod get -u
