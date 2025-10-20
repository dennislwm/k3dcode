alias k8s-dash='kubectl -n default create token admin-user | pbcopy && \
  echo "==> Token copied to clipboard" && \
  echo "==> Dashboard available at https://127.0.0.1:8443\n" && \
  kubectl -n default port-forward \
    $(kubectl get pods -n default \
      -l "app.kubernetes.io/instance=dashboard" \
      -o jsonpath="{.items[0].metadata.name}") \
    $(kubectl get pods -n default \
      -l "app.kubernetes.io/instance=dashboard" \
      -o jsonpath="{.items[0].spec.containers[0].ports[0].containerPort}"):8443'
