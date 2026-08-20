SHELL := /usr/bin/env bash
.DEFAULT_GOAL := help

NAME ?=
TITLE ?=

.PHONY: help setup doctor update new list open validate experiments compare discover status codex clean-tools

help:
	@printf '\nIdea Validator\n\n'
	@printf '  make setup                         Install/update validation frameworks\n'
	@printf '  make doctor                        Check local requirements\n'
	@printf '  make new                           Create a new idea interactively\n'
	@printf '  make new NAME=my-idea TITLE="My Idea"\n'
	@printf '  make list                          List ideas and statuses\n'
	@printf '  make open NAME=my-idea             Open an idea folder in VS Code\n'
	@printf '  make validate NAME=my-idea         Prepare/copy the Codex desk-validation task\n'
	@printf '  make experiments NAME=my-idea      Prepare/copy the real-world validation task\n'
	@printf '  make compare                        Prepare/copy a Codex task to compare all ideas\n'
	@printf '  make discover                       Prepare/copy a Codex task to discover new ideas\n'
	@printf '  make update                         Update downloaded validation frameworks\n'
	@printf '  make status                         Show tool commits and workspace state\n'
	@printf '  make codex                          Open Codex CLI in this repo (optional)\n'
	@printf '  make clean-tools                    Remove downloaded frameworks\n\n'

setup:
	@./scripts/setup.sh

doctor:
	@./scripts/doctor.sh

update:
	@./scripts/setup.sh --update

new:
	@./scripts/new-idea.sh "$(NAME)" "$(TITLE)"

list:
	@./scripts/list-ideas.sh

open:
	@./scripts/open-idea.sh "$(NAME)"

validate:
	@./scripts/render-prompt.sh validate "$(NAME)"

experiments:
	@./scripts/render-prompt.sh experiments "$(NAME)"

compare:
	@./scripts/render-prompt.sh compare

discover:
	@./scripts/render-prompt.sh discover

status:
	@./scripts/status.sh

codex:
	@if command -v codex >/dev/null 2>&1; then codex; else echo "Codex CLI not found. Use the Codex VS Code extension, or install the CLI separately."; exit 1; fi

clean-tools:
	@rm -rf .tools
	@echo "Removed .tools/. Run 'make setup' to restore frameworks."
