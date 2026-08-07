TRIVY_SEVERITY ?= HIGH,CRITICAL

.PHONY: checkov trivy
checkov:
	checkov -d $(INFRA_DIR) --compact --quiet
trivy:
	trivy config $(INFRA_DIR) --severity $(TRIVY_SEVERITY)
tflint.check:
	tflint --chdir=$(INFRA_DIR) --check --config=$(path.cwd)
tf.lint.ci: tflint.check
