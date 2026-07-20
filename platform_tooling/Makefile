# platform_tooling/Makefile

################################################################################
# Terraform / OpenTofu Developer CLI
#
# All infrastructure operations should be executed through this Makefile.
# It keeps commands consistent across developers, CI pipelines and environments.
################################################################################

.PHONY: \
	help \
	init \
	plan \
	apply \
	destroy \
	unlock \
	validate \
	fmt \
	output \
	show \
	graph \
	clean

################################################################################
# Configuration
################################################################################

# Terraform implementation.
# Allows:
#
# make plan
# make plan TF=tofu
#
TF ?= terraform

# Default environment.
ENV ?= dev

# Project paths.
ROOT_DIR := $(abspath ..)
ENV_DIR := $(ROOT_DIR)/terraform/environments/$(ENV)
SCRIPT_DIR := $(ROOT_DIR)/platform_tooling/scripts
CONFIG_DIR := $(ROOT_DIR)/platform_tooling/config

# Backend configuration.
BACKEND_CONFIG := $(CONFIG_DIR)/backend-$(ENV).hcl

# Saved execution plan.
PLAN := tfplan.binary

################################################################################
# Help
################################################################################

help:
	@echo ""
	@echo "Terraform Platform CLI"
	@echo ""
	@echo "Usage:"
	@echo "  make <target> ENV=<environment>"
	@echo ""
	@echo "Targets:"
	@echo "  init"
	@echo "  plan"
	@echo "  apply"
	@echo "  destroy"
	@echo "  fmt"
	@echo "  validate"
	@echo "  output"
	@echo "  show"
	@echo "  graph"
	@echo "  clean"
	@echo ""
	@echo "  unlock"
	@echo " Force Unlock Remote State"
	@echo " Usage:"
	@echo " make unlock ENV=dev LOCK_ID=<lock-id>"
	@echo ""

################################################################################
# Terraform Commands
################################################################################

init:
	@bash $(SCRIPT_DIR)/terraform-init.sh \
		$(TF) \
		$(ENV) \
		$(ENV_DIR) \
		$(BACKEND_CONFIG)

ssh-key:
# 	@./scripts/generate-ssh-key.sh
	@bash $(SCRIPT_DIR)/generate-ssh-key.sh

plan: ssh-key
	cd $(ENV_DIR) && $(TF) plan -out=$(PLAN)

apply: ssh-key
	cd $(ENV_DIR) && $(TF) apply $(PLAN)

destroy:
	cd $(ENV_DIR) && $(TF) destroy

unlock:
	ifndef LOCK_ID
		$(error Please specify LOCK_ID=<terraform-lock-id>)
	endif

		cd $(ENV_DIR) && $(TF) force-unlock $(LOCK_ID)

validate:
	cd $(ENV_DIR) && $(TF) validate

fmt:
	$(TF) fmt -recursive $(ROOT_DIR)

output:
	cd $(ENV_DIR) && $(TF) output

show:
	cd $(ENV_DIR) && $(TF) show

graph:
	cd $(ENV_DIR) && $(TF) graph

clean:
	find $(ROOT_DIR) \
		-type d \
		-name ".terraform" \
		-prune \
		-exec rm -rf {} +

	find $(ROOT_DIR) \
		-name ".terraform.lock.hcl" \
		-delete

	find $(ROOT_DIR) \
		-name "$(PLAN)" \
		-delete
