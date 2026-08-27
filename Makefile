PREFIX ?= $(HOME)/bin
LOG    ?= $(HOME)/focus.log

.PHONY: help build install run stop clean

help: ## Show this help
	@grep -E '^[a-z-]+:.*?## ' $(MAKEFILE_LIST) | awk -F':.*?## ' '{printf "  %-10s %s\n", $$1, $$2}'

build: focuswatch ## Compile the binary

focuswatch: focuswatch.swift
	swiftc -O -o focuswatch focuswatch.swift

install: build ## Copy the binary to PREFIX (default ~/bin)
	mkdir -p $(PREFIX)
	cp focuswatch $(PREFIX)/focuswatch

run: build ## Start in the background, log to LOG (default ~/focus.log)
	nohup ./focuswatch > $(LOG) 2>&1 &
	@echo "logging to $(LOG)"

stop: ## Stop the running watcher
	pkill focuswatch || true

clean: ## Delete the binary
	rm -f focuswatch
