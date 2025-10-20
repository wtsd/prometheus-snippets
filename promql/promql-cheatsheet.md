# PromQL Cheat Sheet

- `rate(http_requests_total[5m])` - per second rate
- `increase(http_requests_total[1h])` - total increase in window
- `irate(node_cpu_seconds_total{mode!="idle"}[5m])` - fast moving rate
- `sum by (job) (rate(...))` - group aggregation

- `label_replace(metric, "dst", "$1", "src", "(.*)")` - rewrite labels
- `histogram_quantile(0.95, sum by (le) (rate(http_request_duration_seconds_bucket[5m])))` - latency p95
- `count_over_time(up[5m]) / 20` - simple availability model for 15s scrapes
- `clamp_max(clamp_min(value, 0), 1)` - keep values in a range
