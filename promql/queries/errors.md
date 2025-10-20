# Errors

**Error rate by service**
```
sum by (service) (rate(http_requests_total{code=~"5.."}[5m]))
/
sum by (service) (rate(http_requests_total[5m]))
```

**Non 2xx rate**
```
sum by (job) (rate(http_requests_total{code!~"2.."}[5m]))
```
