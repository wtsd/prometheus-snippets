# Node Exporter

Run on every host. Avoid host network firewall blocks.
In Kubernetes, prefer a DaemonSet.

Useful flags:
- `--collector.systemd` for service level metrics
- `--collector.tcpstat` for TCP metrics
