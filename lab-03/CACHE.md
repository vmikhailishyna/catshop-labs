# Cache: cold vs warm

| run | url | duration |
|---|---|---|
| cold | https://github.com/vmikhailishyna/catshop-labs/actions/runs/46847441795 | 1m 50s (110 s) |
| warm | https://github.com/vmikhailishyna/catshop-labs/actions/runs/46850065792 | 42s (42 s) |

**Saving:** 68 s, about 62% faster.

**What got faster:** the image build went from 1m (Cached 0%) to 4s (Cached 50%), because the `pip install` layer came back from the GHA cache (`cache-from`/`cache-to: type=gha,mode=max`). The pip download cache (`actions/cache`, key `pip-Linux-py3.12-<hashFiles(lab-03/requirements*.txt)>`) was restored in the test job too.