---
name: decision-log
description: Dated log of planning sessions with the reasoning behind each choice and what would change it
metadata:
  type: project
---

Statuses live in `references/game-suggestions-todo.md`. This file only keeps the reasoning.

## 2026-12-31: first session, chose RANARIA

- Request: open question, "what should we add now?". No user preferences known yet.
- Compared RANARIA, INVASORES and GLOTÓN. All three have an unused cover class and draft copy in `references/templates/data.jsx`.
- **Why:** RANARIA adds lane timing, which no game had, at the likely cost of an existing game. INVASORES repeats shooting. GLOTÓN is as fresh as RANARIA, but needs pursuer AI and maze movement.
- **Known drawback:** it makes ARCADE 3 of 5 games, while PUZZLE and SHOOTER stay at one each.
- **Hardest part:** carrying the frog on logs (continuous x) while hops stay grid-like, with fair collisions.
- **How to apply:** if the user puts category balance first, INVASORES wins. After RANARIA, favor PUZZLE or SHOOTER next.
- `duelo-pixel` (paddle duel, unused `cover-duelo`) was not compared in depth: it overlaps with Arkanoid, and its draft category `VERSUS` is not allowed by the database. Not rejected by the user.

Related: [[demand-evidence]], [[crossing-game-research]]
