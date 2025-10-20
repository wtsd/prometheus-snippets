# Latency with histograms

**HTTP p95**
```
histogram_quantile(
  0.95,
  sum by (le) (rate(http_request_duration_seconds_bucket[5m]))
)
```

**Database query p99 by service**
```
histogram_quantile(
  0.99,
  sum by (service, le) (rate(db_query_duration_seconds_bucket[5m]))
)
```
