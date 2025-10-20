# Best Practices

Storage:
- Set a retention that matches your use case, for example 15d locally.
- Use recording rules for expensive queries to reduce CPU load.
- Use external systems for long term storage if needed.

Labels:
- Avoid high cardinality labels (large number of unique values in a field) like user ids, uuid, path or query parameters.
- Use `drop`/`keep` relabeling to control target and timeseries volume.

Scrape:
- Keep scrape intervals consistent, common values are 15s or 30s.
- Set timeouts to less than the interval, for example 10s for 15s scrape.

Alerts:
- Set severity levels and owners via labels.
- Use inhibition and silence windows for maintenance.
- Start with a small set that indicates real problems: availability, latency, errors, saturation.

Dashboards:
- Use panel titles and units.
- Avoid panels that require multiple heavy functions at query time.
