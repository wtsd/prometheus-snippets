# Overview

Prometheus is a pull-based metrics system with a time series database and PromQL for querying.
This repo focuses on a pragmatic setup and ready to use PromQL patterns.

Key ideas:
- Use a single Prometheus server for small setups; shard or use Thanos/Cortex/Mimir for scale.
- Prefer pushgateway only for short lived batch jobs.
- Use recording rules to pre compute heavy PromQL.
- Keep labels stable and low cardinality; avoid unbounded label values.
- Set up alert routing and silences early; keep noise low and signal high.

---

**Monitoring**: Spotting issues as they happen

**Observability**: Understanding system internal behavior


- Created by SoundCloud in 2012 and joined CNCF in 2016


# Troubleshooting

- No targets: check service discovery and relabel rules, then `/-/healthy` and `/-/ready` endpoints.
- High series churn: look for labels with many distinct values; use `topk` over `count by()` on labels.
- Slow queries: check the Prometheus UI graph diagnostics, create recording rules or simplify range.
- Alert storms: add for durations, increase thresholds, and ensure alertmanager routing and inhibition.