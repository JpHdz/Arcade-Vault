# Game Suggestions

Games suggested for Arcade Vault and their status. The `game-planner` agent keeps this list up to date, and you can edit it by hand. Only the user accepts or rejects a game.

`[x]` means the game is implemented. The full list of playable games is in `implemented-games.md`.

## Proposed

- [ ] **RANARIA** (`ranaria`, ARCADE, effort M) — Lane crossing built on timing and dodging, a mechanic no current game covers. _Suggested 2026-12-31._
  - **Mechanics:** Guide a neon frog from the bottom row to five lily pads at the top. 800×600 canvas: a 50 px internal HUD strip plus an 11-row grid of 50 px cells (start, 4 road lanes, safe median, 4 river lanes, lily pads). Cars kill on contact; in the river the frog must ride drifting logs. Each frog has 30 seconds. Filling all five pads starts the next level with faster lanes and fewer logs, up to a speed cap that stays playable. A fly sometimes appears on an empty pad.
  - **Controls:** Arrow keys or WASD, one hop per key press (ignore key repeat). Do not capture keys while the player types in the name field.
  - **Scoring:** 10 per new row reached (only the furthest row of each frog counts, so hopping back and forth earns nothing), 50 per pad filled plus 10 per whole second left, 200 per fly, 1000 for filling all five pads.
  - **Game over:** After losing 3 lives. A life is lost by being hit, falling in the water, drifting off screen, landing on an occupied pad or between pads, or running out of time. No extra lives, to keep runs short.
  - **HUD:** score, lives (starts at 3) and level through the standard callbacks; the 30-second timer is a bar inside the canvas
  - **Catalog:** cover `cover-rana` (already in `globals.css`, unused), color `green`, short "Cruza la autopista de neón sin acabar aplastado.", long "Salta entre carriles de coches a toda velocidad y cruza el río sobre troncos a la deriva. Llena los cinco nenúfares antes de que se agote el tiempo. Cada nivel acelera el tráfico y deja menos sitios donde apoyarte."
  - **Next:** `/add-game RANARIA (id ranaria, ARCADE, cover-rana, green), spec in Spanish: a neon frog crosses 4 road lanes and 4 river lanes with drifting logs to fill 5 lily pads. 800x600 canvas, 50 px cells, internal HUD strip with a 30-second timer bar per frog. Arrows or WASD, one hop per press, never capturing keys typed in the name field. 3 lives, no extra lives. Scoring: 10 per new furthest row, 50 per pad plus 10 per whole second left, 200 per fly, 1000 for filling all 5 pads. Each level speeds up the lanes and removes logs, up to a playable cap. All shapes drawn on canvas, no image assets.`
- [ ] **INVASORES** (`invasores`, SHOOTER, effort M) — Fixed shooter against a descending formation; strengthens a thin category, but its shooting overlaps with Asteroids. _Suggested 2026-12-31._
- [ ] **GLOTÓN** (`gloton`, ARCADE, effort L) — Maze chase that turns the tables on its hunters; a new mechanic, but pursuer AI and maze movement make it the most expensive option. _Suggested 2026-12-31._

## Accepted

_None yet._

## Implemented

_None yet._

## Rejected

_None yet._
