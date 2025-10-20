# Prometheus Snippets

A compact toolkit to set up Prometheus fast, learn or update knowledge of PromQL, and ship useful alerts and dashboards.

## What's inside

- `docs/` - short guides and best practices
- `promql/` - useful queries, SLO patterns
- `alerts/` - alerting and recording rules
- `docker/` - a local Prometheus + Alertmanager + Grafana stack
- `exporters/` - exporter tips and configs, including Blackbox
- `k8s/` - plain Kubernetes manifests to run Prometheus and Alertmanager
- `grafana/` - provisioning examples and a small sample dashboard

## Docker Quick start

```bash

cd docker
docker compose up -d

# Prometheus: http://localhost:9090
# Alertmanager: http://localhost:9093
# Grafana: http://localhost:3000 (user: admin, pass: admin)
```

## Kubernetes Quick start

```bash
kubectl apply -f k8s/manifests/namespace.yaml
kubectl apply -f k8s/manifests/node-exporter-daemonset.yaml
kubectl apply -f k8s/manifests/prometheus-configmap.yaml
kubectl apply -f k8s/manifests/prometheus-deployment.yaml
kubectl apply -f k8s/manifests/prometheus-service.yaml
kubectl apply -f k8s/manifests/alertmanager-configmap.yaml
kubectl apply -f k8s/manifests/alertmanager-deployment.yaml
kubectl apply -f k8s/manifests/alertmanager-service.yaml
```

## Learning path

1. Read `docs/overview.md` and `docs/best-practices.md`
2. Try the Docker stack and explore Prometheus UI
3. Work through `promql/queries/basics.md` then the SLO queries
4. Enable alerts from `alerts/*.yaml` and test with amtool or real signals
5. Import the sample Grafana dashboard from `grafana/dashboards/sample.json`
