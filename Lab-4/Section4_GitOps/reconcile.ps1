Write-Host "Starting GitOps reconciliation..."

git checkout -- manifests/deployment.yaml

kubectl apply -f manifests/deployment.yaml

Write-Host "Current deployed configuration:"
kubectl get configmap gitops-app -o yaml

Write-Host "GitOps reconciliation completed."
