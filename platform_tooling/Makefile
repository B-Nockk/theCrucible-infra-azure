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

################################################################################
# Terraform Commands
################################################################################

init:
	@bash $(SCRIPT_DIR)/terraform-init.sh \
		$(TF) \
		$(ENV) \
		$(ENV_DIR) \
		$(BACKEND_CONFIG)

plan: validate
	cd $(ENV_DIR) && $(TF) plan -out=$(PLAN)

apply:
	cd $(ENV_DIR) && $(TF) apply $(PLAN)

destroy:
	cd $(ENV_DIR) && $(TF) destroy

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
