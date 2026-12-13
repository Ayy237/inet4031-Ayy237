#!/usr/bin/env bash
set -euo pipefail

BASE="$(cd "$(dirname "$0")/.." && pwd)"
OUT="$BASE/evidence"
mkdir -p "$OUT"

{
echo "=== Evidence Collection Date ==="
date

echo "=== Kubernetes Nodes ==="
kubectl get nodes -o wide

echo "=== Application Pods ==="
kubectl get pods -n default

echo "=== Network Policies ==="
kubectl get networkpolicy -n default

echo "=== Namespace Security ==="
kubectl get namespace default --show-labels

echo "=== Container Security ==="
kubectl get deployment db web -n default -o custom-columns='NAME:.metadata.name,SECURITY:.spec.template.spec.containers[0].securityContext'

echo "=== Resource Limits ==="
kubectl get deployment db web -n default -o custom-columns='NAME:.metadata.name,RESOURCES:.spec.template.spec.containers[0].resources'

echo "=== RBAC Permissions ==="
for action in "get secrets" "delete pods" "create deployments"; do
  echo "$action:"
  kubectl auth can-i $action --as=system:serviceaccount:default:default -n default || true
done

echo "=== Database Health ==="
kubectl exec deployment/db -n default -- pg_isready

echo "=== Application Health ==="
kubectl exec deployment/web -n default -- python -c "import urllib.request; print(urllib.request.urlopen('http://localhost:5000').status)"

echo "=== Evidence Collection Complete ==="
} 2>&1 | tee "$OUT/automated-evidence.txt"
