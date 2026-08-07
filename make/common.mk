.ONESHELL:
SHELL := /bin/bash
.SHELLFLAGS := -eu -o pipefail -c
MAKEFLAGS += --warn-undefined-variables
# ===========================================
ENV ?= dev
KUBE_DIR := k8s
INFRA_DIR := infra
TF_DIR := $(INFRA_DIR)/envs/$(ENV)
# ============================================

.PHONY: ws.ci
ws.ci: ## fails if any file has trailing whitespace
	@out=$$(grep -rIn --exclude-dir=.git --exclude-dir=.terraform -E '[[:space:]]+$$' . || true)
	if [ -n "$$out" ]; then
	  echo "trailing whitespace detected:"
	  echo "$$out"
	  exit 1
	fi
