# Saturation

**Pod CPU throttling ratio**
```
sum by (pod) (rate(container_cpu_cfs_throttled_periods_total[5m]))
/
sum by (pod) (rate(container_cpu_cfs_periods_total[5m]))
```

**Node filesystem usage percent**
```
100 * (node_filesystem_size_bytes - node_filesystem_free_bytes)
/ node_filesystem_size_bytes
```
