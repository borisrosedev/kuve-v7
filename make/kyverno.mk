.PHONY: kyv
kyv: ## tests k8s config agains kyv rules
	@kyverno apply policies/ --resource $(KUBE_DIR)
