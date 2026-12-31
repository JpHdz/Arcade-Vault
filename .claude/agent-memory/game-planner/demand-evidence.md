---
name: demand-evidence
description: How to read the saved-score data, including likely seed rows and duplicated counts, as of 2026-12-31
metadata:
  type: project
---

As of 2026-12-31, saved scores say nothing useful about demand.

- `rocas` (archive, 13 scores) looks like seed data, not play: 13 distinct scores from 1000 to 13000, average 7000, all from one day. This is an inference, not confirmed by the user.
- `asteroides` (archive, 10 scores) and `asteroids` (public, 10) are the same rows, moved by the 06 sync migration. Never add them together.
- Tetris has 4 scores, all from one day. The retired `bloque-buster` has 1.
- Arkanoid and Snake have 0, but their catalog rows only arrived with the 2026-12-31 sync, so zero does not mean lack of interest.

**Why:** the raw counts suggest shooters are the favorite, which these caveats undo.
**How to apply:** query again each session. Give demand weight only once there are scores spread over many days.
