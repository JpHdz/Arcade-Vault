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

## 2026-12-31: second session, kept RANARIA

- Request: another open recommendation, no constraints. Catalog, statuses and scores were unchanged since the first session.
- Compared RANARIA, INVASORES and FUSIÓN (new). The first session had no PUZZLE candidate, although that category has one game.
- **Why:** RANARIA still wins on variety plus replay: real-time pressure, short runs and a clear difficulty ramp. FUSIÓN is cheaper and helps balance, but it is turn-based, its difficulty does not rise by level, and long careful runs weaken the "one more try" loop. That run-length point is a judgment; the search found no figure.
- FUSIÓN has no unused cover class, unlike the other candidates. Rules checked at https://www.wikipedia.org/wiki/2048_(video_game): a merge adds the value of the new tile, and the game ends when no move is possible.
- **How to apply:** if the user wants the fastest win or a puzzle, pick FUSIÓN. If they want a second shooter, pick INVASORES.

## 2026-12-31: third session, batch of 20 suggestions

- Request: the user asked for 20 recommendations. Four planner agents researched one group each; one agent then recorded all 20 as proposed.
- Rank inside each group, best first. The groups were not ranked against each other:
  - ARCADE, maze/platform/territory: PERÍMETRO, CIMA NEÓN, PRISMA, VETA, TÉMPANO
  - ARCADE, reflex/driving/runner: VÓRTICE, SIFÓN, CURVA NOCTURNA, AZOTEAS, ALUNIZAJE
  - PUZZLE: MAREA, FUGA, RACIMO, ECO, CAMPO CIEGO
  - SHOOTER: ABISMO, CERCO, CÚPULA, SIN RESERVA, MIRIÁPODO
- Reserves, researched but not in the todo: ANDAMIO (BurgerTime), RASCACIELOS (Stack), PRISMAS (Columns; rename if used, too close to PRISMA), NÚCLEO (Star Castle).
- **Why the limits matter:** efforts are estimates, titles were not checked for trademarks, and demand data did not influence the ranking.
- **How to apply:** before promoting one of these, write its full brief and check its title. Avoid back-to-back pairs that overlap: TÉMPANO with GLOTÓN, MIRIÁPODO with INVASORES.

Related: [[demand-evidence]], [[crossing-game-research]]
