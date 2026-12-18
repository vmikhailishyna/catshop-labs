# Lab 6 — queries

Run in https://grizik.tech/obs/vmui/, 18 Dec 2026 ~17:07, last 30 minutes.

## 1 · Error rate by environment

```promql
sum by (env) (rate(app_errors_total{student="vmikhailishyna"}[15m]))
  / sum by (env) (rate(app_requests_total{student="vmikhailishyna"}[15m]))
```

- integration: 0.0147
- prod: 0.0069

## 2 · p95 latency

```promql
histogram_quantile(0.95,
  sum by (le, env) (rate(app_request_seconds_bucket{student="vmikhailishyna"}[15m])))
```

- integration: 0.0237 s
- prod: 0.0245 s

Both are in the same bucket (0.01–0.025), so the difference is an artefact of the bucket boundaries.

## 3 · How many 404s each environment served

```promql
sum by (env) (increase(app_requests_total{student="vmikhailishyna", status="404"}[30m]))
```

- integration: 50
- prod: no series (no 404s)