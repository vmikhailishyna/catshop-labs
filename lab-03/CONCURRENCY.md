# Concurrency

Group - `ci-lab-03-${{ github.ref }}`
cancel-in-progress - `${{ github.ref != 'refs/heads/main' }}`

Cancelled run - https://github.com/vmikhailishyna/catshop-labs/actions/runs/46928263292
Run that replaced it: https://github.com/vmikhailishyna/catshop-labs/actions/runs/46928311344

What was cancelled - run #5 on the `lab-03` branch. I pushed a new commit a few seconds later, so run #6 started in the same group and cancelled #5.

Why it was safe: run #5 only tested and built the image, it did not publish anything. Its result was already outdated, because run #6 checked the newer commit.

Why not a bare `true` - on `main` it is `false`, so a publishing run is never cut off halfway.

