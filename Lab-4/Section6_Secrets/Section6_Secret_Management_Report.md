# LAB 4 - SECTION 6
# Secret Management Using Kubernetes

## 1. Introduction
Secret management protects sensitive information such as usernames, passwords, API keys and authentication tokens. Kubernetes Secrets provide a way to store and supply sensitive configuration data to applications.

## 2. Creating a Kubernetes Secret
Created a Secret named app-secret using a YAML manifest.

The Secret contains:
- Username
- Password

Command:
kubectl apply -f secret.yaml

## 3. Verifying the Secret
Used the following commands:
- kubectl get secrets
- kubectl describe secret app-secret

Kubernetes confirmed that the Secret was created with two data entries. The actual values were not displayed.

## 4. Injecting Secrets into a Pod
Created a BusyBox Pod named secret-demo-pod and configured it to load environment variables from app-secret using envFrom and secretRef.

Command:
kubectl apply -f secret-pod.yaml

## 5. Verification
Verified the Pod status using:
kubectl get pods

Verified the environment variable names inside the Pod using:
kubectl exec secret-demo-pod -- sh -c "env | cut -d= -f1 | grep -E '^(username|password)$'"

Output confirmed:
- username
- password

Both variables were available inside the running container without displaying their sensitive values.

## 6. Security Considerations
- Restrict Secret access using Kubernetes RBAC.
- Enable encryption at rest for Kubernetes Secrets.
- Avoid committing real credentials to Git repositories.
- Use external secret managers for production environments.
- Avoid displaying sensitive values in logs or terminal screenshots.

Note: Kubernetes Secret values are base64-encoded by default, not automatically encrypted at rest.

## 7. Conclusion
This practical demonstrated how to create Kubernetes Secrets and inject them into a Pod as environment variables. It showed how applications can access sensitive configuration without storing credentials directly in application code.
