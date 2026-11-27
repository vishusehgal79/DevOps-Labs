# LAB 4 - SECTION 5
# Advanced Deployment Strategies

## 1. Introduction
Advanced deployment strategies are techniques used to release new software versions while reducing downtime, deployment risks, and service disruption.

## 2. Rolling Deployment
A rolling deployment gradually replaces old application instances with new instances.

Working:
1. Start new application instances.
2. Replace old instances in small batches.
3. Monitor application health.
4. Continue until all instances run the new version.

Advantages:
- Minimal downtime.
- No need for a completely separate environment.
- Gradual resource replacement.

Limitations:
- Old and new versions run simultaneously.
- Rollback can be more complicated.
- Requires compatibility between versions.

Use case: Kubernetes rolling updates.

## 3. Blue-Green Deployment
Blue-Green deployment maintains two environments:
- Blue: Current production version.
- Green: New application version.

The new version is deployed and tested in Green. Traffic is switched from Blue to Green after validation.

Advantages:
- Fast rollback.
- Testing before production traffic is switched.
- Reduced deployment risk.

Limitations:
- Requires additional infrastructure.
- Database compatibility can complicate rollback.
- Traffic switching must be managed carefully.

Use case: Our Section 3 Blue-Green deployment practical.

## 4. Canary Deployment
A canary deployment releases a new version to a small percentage of users before gradually increasing traffic.

Working:
1. Deploy the new version.
2. Route a small percentage of traffic to it.
3. Monitor errors and performance.
4. Increase traffic if results are healthy.
5. Roll back if problems occur.

Advantages:
- Limits the impact of failures.
- Real-user testing.
- Gradual release.

Limitations:
- Requires traffic-splitting capability.
- Monitoring is essential.
- More complex release management.

Use case: Releasing a new application feature to 5% of users initially.

## 5. A/B Testing Deployment
A/B testing directs different user groups to different application versions to compare their performance or user experience.

Advantages:
- Supports data-driven decisions.
- Helps compare features and user behavior.

Limitations:
- Requires reliable analytics.
- User groups must be selected carefully.
- Results may be affected by external factors.

Use case: Comparing two versions of a website checkout page.

## 6. Recreate Deployment
A recreate deployment stops the existing application version before starting the new version.

Advantages:
- Simple deployment process.
- No simultaneous old and new versions.

Limitations:
- Causes downtime during replacement.
- Rollback requires redeployment of the previous version.

Use case: Small applications where temporary downtime is acceptable.

## 7. Comparison of Deployment Strategies

| Strategy | Downtime | Risk | Rollback |
|---|---|---|---|
| Rolling | Minimal | Medium | Moderate |
| Blue-Green | Very low during switch | Low | Fast |
| Canary | Minimal | Low | Fast |
| A/B Testing | Usually none | Controlled | Traffic can be redirected |
| Recreate | Yes | Higher | Redeployment required |

## 8. Role of Kubernetes
Kubernetes supports advanced deployment strategies through:
- Deployments and rolling updates.
- Readiness and liveness probes.
- ReplicaSets.
- Services and traffic routing.
- Rollout status and rollback commands.

Additional tools such as Argo Rollouts and service meshes can support canary and advanced traffic management.

## 9. Conclusion
Advanced deployment strategies help organizations release software safely and reliably. The choice of strategy depends on application requirements, infrastructure, monitoring capabilities, cost, and acceptable downtime.
