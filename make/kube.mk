.PHONY: kshow.info
kshow.info:
	@echo "======================SHOW DEPLOYMENT ROLLOUT ========================"
		kubectl rollout status
		echo "=================SHOW DEPLOYMENTS==========================="
		kubectl get deployments
		echo "=================SHOW PODS WITH LABELS========================"
		kubectl get pods --show-labels
		echo "=======================SHOW REPLICASETS ========================"
		kubectl get rs
		echo "=======================SHOW CONFIGMAP ========================"
		kubectl logs pod/configmap
