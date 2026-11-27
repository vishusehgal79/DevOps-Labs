# Section 7: Canary Deployment

## 1. Objective
To implement a Canary Deployment strategy using Kubernetes and Minikube. The objective was to introduce a new application version gradually, test it with a small portion of traffic, and then promote it to all users.

## 2. Environment
- Platform: Kubernetes
- Cluster: Minikube
- Container Image: nginx:alpine
- Stable Version: v1
- Canary Version: v2

## 3. Stable Deployment
Created a Kubernetes Deployment named `stable-app` with 9 replicas.

The stable application displayed:
`STABLE VERSION v1`

All 9 stable pods reached the Running state.

## 4. Canary Deployment
Created another Deployment named `canary-app` with 1 replica.

The canary application displayed:
`CANARY VERSION v2`

The canary pod successfully reached the Running state.

## 5. Service Configuration
Created a Kubernetes NodePort Service named `canary-service`.

The Service selected pods using the common label `app: canary-demo`, allowing it to route requests to both stable and canary versions.

Kubernetes automatically assigned NodePort 31933.

## 6. Initial Traffic Testing
The initial replica configuration was:
- Stable v1: 9 replicas
- Canary v2: 1 replica

This provided an approximate 90:10 endpoint distribution, not a guaranteed traffic percentage.

Thirty requests were sent through the Kubernetes Service from inside the cluster.

Observed results:
- Stable v1: 27 responses
- Canary v2: 3 responses

This demonstrated that both application versions received traffic.

## 7. Canary Promotion
After verifying the canary version, the deployment was promoted.

The stable deployment was scaled down to 0 replicas, and the canary deployment was scaled up to 10 replicas.

The rollout completed successfully.

Final deployment status:
- Stable v1: 0 replicas
- Canary v2: 10/10 replicas available

## 8. Final Verification
Ten requests were sent through the Kubernetes Service after promotion.

All ten responses displayed:

`CANARY VERSION v2`

This confirmed that the new version was serving all application traffic at the time of verification.

## 9. Benefits of Canary Deployment
- Reduces the risk of introducing a new application version.
- Allows testing with limited traffic before full promotion.
- Supports gradual rollout and easier rollback.
- Helps identify issues before exposing the new version to all users.

## 10. Conclusion
The Canary Deployment was successfully implemented using Kubernetes and Minikube. Both stable and canary versions were deployed and connected through a shared Service. Initial traffic testing confirmed that both versions received requests. The canary version was then promoted to 10 replicas, and final testing confirmed that all requests reached version v2.
