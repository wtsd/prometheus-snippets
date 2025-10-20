# Basics

**Target is up**
```
up == 1
```

**Scrape failures by job in 5m**
```
sum by (job) (rate(scrape_samples_scraped{job!=""}[5m]) <= 0)
```

**CPU usage pCPU (node exporter)**
```
100 - avg by (instance) (
  rate(node_cpu_seconds_total{mode="idle"}[5m]) * 100
)
```

**Memory usage**
```
(node_memory_MemTotal_bytes - node_memory_MemAvailable_bytes) / node_memory_MemTotal_bytes * 100
```
