# SLO Patterns

**Availability SLI (success rate)**
```
sum(rate(http_requests_total{code=~"2..|3.."}[5m]))
/
sum(rate(http_requests_total[5m]))
```

**Error budget burn (fast / slow windows)**
```
# Replace SLO with 0.995 etc.
slo = 0.995

fast = 5m
slow = 1h

success_fast = sum(rate(http_requests_total{code=~"2..|3.."}[5m]))
               / sum(rate(http_requests_total[5m]))

success_slow = sum(rate(http_requests_total{code=~"2..|3.."}[1h]))
               / sum(rate(http_requests_total[1h]))

burn_fast = (1 - success_fast) / (1 - slo)
burn_slow = (1 - success_slow) / (1 - slo)

burn_fast > 14 or burn_slow > 6
```
