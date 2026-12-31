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
- [ ] **FUSIÓN** (`fusion`, PUZZLE, effort S) — Slide and merge equal tiles on a 4×4 board; the cheapest option and a second puzzle, but it is less retro, has no time pressure and needs a new cover. _Suggested 2026-12-31._
- [ ] **PERÍMETRO** (`perimetro`, ARCADE, effort M) — Draw lines from the border to capture areas while an erratic creature tries to touch the open line; the captured-area calculation and enemies on a changing border are the hard part. Inspired by Qix; color `cyan`, needs a new cover. _Suggested 2026-12-31._
- [ ] **CIMA NEÓN** (`cima-neon`, ARCADE, effort S) — Climb an endless tower as the screen pushes up, using momentum for multi-floor jumps; it depends entirely on physics tuning and has a single life. Inspired by Icy Tower; color `green`, needs a new cover. _Suggested 2026-12-31._
- [ ] **PRISMA** (`prisma`, ARCADE, effort M) — Hop diagonally on a cube pyramid to recolor it all while avoiding chasers; diagonal hops are confusing with arrow keys. Inspired by Q\*bert; color `magenta`, needs a new cover. _Suggested 2026-12-31._
- [ ] **VETA** (`veta`, ARCADE, effort M) — Dig a cave for crystals and reach the exit in time while rocks fall; caves must be hand-designed or checked as solvable. Inspired by Boulder Dash; color `yellow`, needs a new cover. _Suggested 2026-12-31._
- [ ] **TÉMPANO** (`tempano`, ARCADE, effort M) — Push ice blocks through a maze to crush chasing creatures; it overlaps with GLOTÓN, so do not build both in a row. Inspired by Pengo; color `cyan`, needs a new cover. _Suggested 2026-12-31._
- [ ] **VÓRTICE** (`vortice`, ARCADE, effort S) — Rotate around a core and slip through gaps in closing walls; hard for beginners, and the camera spin may cause dizziness, so it needs a reduced-motion option. Inspired by Super Hexagon; color `magenta`, needs a new cover. _Suggested 2026-12-31._
- [ ] **SIFÓN** (`sifon`, ARCADE, effort M) — Switch between four bars, serve advancing customers and catch empty glasses; it takes more animation work, and the pacing must avoid impossible situations. Inspired by Tapper; color `yellow`, needs a new cover. _Suggested 2026-12-31._
- [ ] **CURVA NOCTURNA** (`curva-nocturna`, ARCADE, effort M, high end) — First-person night driving against the clock, guided by reflective posts; the pseudo-3D road is hard to build. Inspired by Night Driver; color `cyan`, needs a new cover. _Suggested 2026-12-31._
- [ ] **AZOTEAS** (`azoteas`, ARCADE, effort S) — Auto-run over random rooftops with a one-key jump; the genre is very common, and every gap must be jumpable. Inspired by Canabalt; color `green`, needs a new cover. _Suggested 2026-12-31._
- [ ] **ALUNIZAJE** (`alunizaje`, ARCADE, effort M) — Control rotation and thrust with limited fuel to land on narrow pads; it shares its rotate-and-thrust feel with Asteroids and has the slowest pace of the driving and reflex games. Inspired by Lunar Lander; color `cyan`, needs a new cover. _Suggested 2026-12-31._
- [ ] **MAREA** (`marea`, PUZZLE, effort M) — Swap neighboring blocks with a two-cell cursor to match 3 or more while the stack rises; chains are hard to understand at first. Inspired by Panel de Pon; color `magenta`, needs a new cover. _Suggested 2026-12-31._
- [ ] **FUGA** (`fuga`, PUZZLE, effort M) — Place pipes from a visible queue before the plasma catches up; the random queue can be unfair, which piece replacement would mitigate. Inspired by Pipe Mania; color `green`, needs a new cover. _Suggested 2026-12-31._
- [ ] **RACIMO** (`racimo`, PUZZLE, effort M) — Aim and launch orbs to match 3 or more and drop loose clusters while the ceiling lowers; keyboard aiming needs a guide line, and the drop bonus needs a cap. Inspired by Puzzle Bobble; color `cyan`, needs a new cover. _Suggested 2026-12-31._
- [ ] **ECO** (`eco`, PUZZLE, effort S) — Memorize and repeat a growing sequence of lights and tones with the arrow keys; it is shallow, and players can cheat by writing the sequence down. Inspired by Simon; color `yellow`, needs a new cover. _Suggested 2026-12-31._
- [ ] **CAMPO CIEGO** (`campo-ciego`, PUZZLE, effort S, or M with a no-guess solver) — Reveal cells and flag mines on chained, timed boards that get denser; without a solver, some boards force guessing. Inspired by Minesweeper; color `green`, needs a new cover. _Suggested 2026-12-31._
- [ ] **ABISMO** (`abismo`, SHOOTER, effort M) — Move along the rim of a perspective tunnel and shoot enemies climbing its lanes; the original design assumes a spinner, so keyboard lane speed needs tuning. Inspired by Tempest; color `magenta`, needs a new cover. _Suggested 2026-12-31._
- [ ] **CERCO** (`cerco`, SHOOTER, effort M) — Move with WASD, shoot in 8 directions with the arrows and rescue civilians between waves; it is a single-screen arena like Asteroids, and some keyboards drop simultaneous key presses. Inspired by Robotron: 2084; color `yellow`, needs a new cover. _Suggested 2026-12-31._
- [ ] **CÚPULA** (`cupula`, SHOOTER, effort S) — Move a crosshair and launch interceptors to protect cities; keyboard aiming is less precise, and optional mouse support may be unfair on the leaderboard. Inspired by Missile Command; color `green`, needs a new cover. _Suggested 2026-12-31._
- [ ] **SIN RESERVA** (`sin-reserva`, SHOOTER, effort M) — Fly up a scrolling river, shoot obstacles and refuel over depots; the generated river must stay passable and offer enough fuel. Inspired by River Raid; color `cyan`, needs a new cover. _Suggested 2026-12-31._
- [ ] **MIRIÁPODO** (`miriapodo`, SHOOTER, effort M) — Shoot a descending centipede that splits where it is hit; it resembles INVASORES, so do not build both together. Inspired by Centipede; color `green`, needs a new cover. _Suggested 2026-12-31._

## Accepted

_None yet._

## Implemented

_None yet._

## Rejected

_None yet._
