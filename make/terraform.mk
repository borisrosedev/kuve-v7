.PHONY: tf.plan json.plan checkov.plan tf.fmt.ci tf.fmt
tf.plan: ## makes the tf plan
	@terraform -chdir=$(TF_DIR) plan -out tf.plan
json.plan:
	@terraform -chdir=$(TF_DIR) show -json tf.plan  > tf.json
checkov.plan:
	@checkov -f $(TF_DIR)/tf.json
tf.fmt.ci: ## checks if terraform code is fmt (ci)
	@terraform -chdir=$(INFRA_DIR) fmt -recursive -check
tf.fmt: ## format terraform code
	@terraform -chdir=$(INFRA_DIR) fmt -recursive
