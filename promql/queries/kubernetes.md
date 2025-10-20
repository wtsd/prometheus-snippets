# Kubernetes Examples

**Pod restarts in 1h**
```
increase(kube_pod_container_status_restarts_total[1h])
```

**Pending pods**
```
count(kube_pod_status_phase{phase="Pending"})
```

**Deployment desired vs available**
```
sum by (deployment) (kube_deployment_spec_replicas)
- sum by (deployment) (kube_deployment_status_replicas_available)
```
