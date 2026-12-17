# Promotion

One image, built once, promoted from integration to prod.

**Digest:** `ghcr.io/vmikhailishyna/catshop-labs@sha256:c352fa8d9f68ccf0e0cc79904057ac7eab52f13d03d7f99ffd90bdea9edef6e4`

**Run that deployed it:** https://github.com/vmikhailishyna/catshop-labs/actions/runs/50143205367

**Deployments** (https://github.com/vmikhailishyna/catshop-labs/deployments):

| environment | URL | `/ready` config hash |
|---|---|---|
| integration | https://grizik.tech/vmikhailishyna/integration/ | `946d1879420713b1` |
| prod | https://grizik.tech/vmikhailishyna/prod/ | `4afcd198864f63f2` |

Both deploy jobs got the digest above from the `resolve` job; neither built or pulled by tag.
