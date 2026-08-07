INDEX := 0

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

kube.del:
	@ kubectl delete -f $(KUBE_DIR) --ignore-not-found

pods.wide:
	@kubectl get pods -o wide

pods.getByIndex:
	@kubectl get pods -o jsonpath='{.items[$(INDEX)].metadata.name}'
